/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - LED_STAT (IO48) and LAN_LED (IO47), dimmed with LEDC
 *
 * LAN_LED supplies the anodes of both LEDs of the RJ45 socket; the W5500 switches the cathodes.
 * When IO47 is low and a W5500 output is high, the LED sees a reverse voltage. IO47 therefore
 * runs as PWM with at least 5 percent duty and is never driven low permanently.
 *
 * Status LED patterns (all at the set brightness):
 *   short flash once per second   no backbone connection (no IP address on Ethernet or Wi-Fi)
 *   on 0.5 s / off 0.5 s          backbone up, Thread not attached (disabled or detached)
 *   steady on                     Thread attached (child, router or leader)
 *   fast flashing (5 Hz)          network update running
 *   two short flashes per second  service mode after repeated crashes (tbr_guard.c), Thread is off
 */
#include <stdbool.h>

#include "sdkconfig.h"
#include "driver/ledc.h"
#include "esp_check.h"
#include "esp_event.h"
#include "esp_log.h"
#include "esp_netif.h"
#include "esp_openthread_types.h"
#include "esp_timer.h"
#include "openthread/thread.h"
#if CONFIG_EXAMPLE_CONNECT_ETHERNET
#include "esp_eth.h"
#endif
#if CONFIG_EXAMPLE_CONNECT_WIFI
#include "esp_wifi.h"
#endif

#include "tbr_board.h"

#define TAG "tbr_led"

#define LED_SPEED_MODE LEDC_LOW_SPEED_MODE
#define LED_TIMER LEDC_TIMER_0
#define LED_RESOLUTION LEDC_TIMER_10_BIT
#define LED_DUTY_MAX ((1u << 10) - 1u)
#define LED_CH_STAT LEDC_CHANNEL_0
#define LED_CH_LAN LEDC_CHANNEL_1
#define LAN_MIN_PERCENT 5
#define TICK_US (100 * 1000)

static volatile uint8_t s_stat_percent = CONFIG_TBR_LED_STAT_BRIGHTNESS;
static volatile uint8_t s_lan_percent = CONFIG_TBR_LAN_LED_BRIGHTNESS;
static volatile bool s_backbone_up = false;
static volatile bool s_thread_attached = false;
static volatile bool s_ota_active = false;
static uint8_t s_lan_applied = 0xff;
static uint32_t s_tick = 0;
static bool s_initialized = false;

static uint32_t percent_to_duty(uint8_t percent)
{
    if (percent > 100) {
        percent = 100;
    }
    return (LED_DUTY_MAX * (uint32_t)percent + 50u) / 100u;
}

static void apply_duty(ledc_channel_t ch, uint32_t duty)
{
    ledc_set_duty(LED_SPEED_MODE, ch, duty);
    ledc_update_duty(LED_SPEED_MODE, ch);
}

static void led_tick(void *arg)
{
    (void)arg;
    s_tick++;

    uint8_t lan = s_lan_percent;
    if (lan < LAN_MIN_PERCENT) {
        lan = LAN_MIN_PERCENT;
    }
    if (lan != s_lan_applied) {
        apply_duty(LED_CH_LAN, percent_to_duty(lan));
        s_lan_applied = lan;
    }

    bool on;
    if (s_ota_active) {
        on = (s_tick % 2u) == 0u;
    } else if (tbr_guard_service_mode()) {
        on = (s_tick % 10u) == 0u || (s_tick % 10u) == 2u;
    } else if (!s_backbone_up) {
        on = (s_tick % 10u) == 0u;
    } else if (!s_thread_attached) {
        on = (s_tick % 10u) < 5u;
    } else {
        on = true;
    }
    apply_duty(LED_CH_STAT, on ? percent_to_duty(s_stat_percent) : 0);
}

static void on_ip_event(void *arg, esp_event_base_t base, int32_t id, void *data)
{
    (void)arg;
    (void)base;
    (void)data;
    switch (id) {
#if CONFIG_EXAMPLE_CONNECT_ETHERNET
    case IP_EVENT_ETH_GOT_IP:
        s_backbone_up = true;
        break;
    case IP_EVENT_ETH_LOST_IP:
        s_backbone_up = false;
        break;
#endif
#if CONFIG_EXAMPLE_CONNECT_WIFI
    case IP_EVENT_STA_GOT_IP:
        s_backbone_up = true;
        break;
    case IP_EVENT_STA_LOST_IP:
        s_backbone_up = false;
        break;
#endif
    default:
        break;
    }
}

#if CONFIG_EXAMPLE_CONNECT_ETHERNET
static void on_eth_event(void *arg, esp_event_base_t base, int32_t id, void *data)
{
    (void)arg;
    (void)base;
    (void)data;
    if (id == ETHERNET_EVENT_DISCONNECTED) {
        s_backbone_up = false;
    }
}
#endif

#if CONFIG_EXAMPLE_CONNECT_WIFI
static void on_wifi_event(void *arg, esp_event_base_t base, int32_t id, void *data)
{
    (void)arg;
    (void)base;
    (void)data;
    if (id == WIFI_EVENT_STA_DISCONNECTED) {
        s_backbone_up = false;
    }
}
#endif

static void on_ot_event(void *arg, esp_event_base_t base, int32_t id, void *data)
{
    (void)arg;
    (void)base;
    if (id == OPENTHREAD_EVENT_ROLE_CHANGED && data != NULL) {
        const esp_openthread_role_changed_event_t *ev = (const esp_openthread_role_changed_event_t *)data;
        s_thread_attached = ev->current_role == OT_DEVICE_ROLE_CHILD || ev->current_role == OT_DEVICE_ROLE_ROUTER ||
                            ev->current_role == OT_DEVICE_ROLE_LEADER;
    } else if (id == OPENTHREAD_EVENT_STOP || id == OPENTHREAD_EVENT_DETACHED || id == OPENTHREAD_EVENT_IF_DOWN) {
        s_thread_attached = false;
    }
}

esp_err_t tbr_led_init(void)
{
    s_stat_percent = tbr_settings_led_stat();
    s_lan_percent = tbr_settings_led_lan();

    ledc_timer_config_t timer = {
        .speed_mode = LED_SPEED_MODE,
        .duty_resolution = LED_RESOLUTION,
        .timer_num = LED_TIMER,
        .freq_hz = CONFIG_TBR_LEDC_FREQUENCY_HZ,
        .clk_cfg = LEDC_AUTO_CLK,
    };
    ESP_RETURN_ON_ERROR(ledc_timer_config(&timer), TAG, "LEDC timer");

    /* LAN_LED first: from here on IO47 carries PWM with at least 5 percent duty. */
    uint8_t lan = s_lan_percent < LAN_MIN_PERCENT ? LAN_MIN_PERCENT : s_lan_percent;
    ledc_channel_config_t ch_lan = {
        .gpio_num = CONFIG_TBR_LAN_LED_GPIO,
        .speed_mode = LED_SPEED_MODE,
        .channel = LED_CH_LAN,
        .timer_sel = LED_TIMER,
        .duty = percent_to_duty(lan),
        .hpoint = 0,
    };
    ESP_RETURN_ON_ERROR(ledc_channel_config(&ch_lan), TAG, "LEDC LAN_LED");
    s_lan_applied = lan;

    ledc_channel_config_t ch_stat = {
        .gpio_num = CONFIG_TBR_LED_STAT_GPIO,
        .speed_mode = LED_SPEED_MODE,
        .channel = LED_CH_STAT,
        .timer_sel = LED_TIMER,
        .duty = 0,
        .hpoint = 0,
    };
    ESP_RETURN_ON_ERROR(ledc_channel_config(&ch_stat), TAG, "LEDC LED_STAT");

    ESP_ERROR_CHECK(esp_event_handler_register(IP_EVENT, ESP_EVENT_ANY_ID, on_ip_event, NULL));
#if CONFIG_EXAMPLE_CONNECT_ETHERNET
    ESP_ERROR_CHECK(esp_event_handler_register(ETH_EVENT, ESP_EVENT_ANY_ID, on_eth_event, NULL));
#endif
#if CONFIG_EXAMPLE_CONNECT_WIFI
    ESP_ERROR_CHECK(esp_event_handler_register(WIFI_EVENT, ESP_EVENT_ANY_ID, on_wifi_event, NULL));
#endif
    ESP_ERROR_CHECK(esp_event_handler_register(OPENTHREAD_EVENT, ESP_EVENT_ANY_ID, on_ot_event, NULL));

    const esp_timer_create_args_t args = {
        .callback = led_tick,
        .name = "tbr_led",
    };
    esp_timer_handle_t timer_handle;
    ESP_RETURN_ON_ERROR(esp_timer_create(&args, &timer_handle), TAG, "LED timer");
    ESP_RETURN_ON_ERROR(esp_timer_start_periodic(timer_handle, TICK_US), TAG, "LED timer start");
    s_initialized = true;
    ESP_LOGI(TAG, "LED_STAT GPIO%d %u %%, LAN_LED GPIO%d %u %%", CONFIG_TBR_LED_STAT_GPIO, s_stat_percent,
             CONFIG_TBR_LAN_LED_GPIO, lan);
    return ESP_OK;
}

void tbr_led_set_stat_brightness(uint8_t percent)
{
    s_stat_percent = percent > 100 ? 100 : percent;
}

void tbr_led_set_lan_brightness(uint8_t percent)
{
    if (percent < LAN_MIN_PERCENT) {
        percent = LAN_MIN_PERCENT;
    }
    s_lan_percent = percent > 100 ? 100 : percent;
}

void tbr_led_set_ota_active(bool active)
{
    s_ota_active = active;
}
