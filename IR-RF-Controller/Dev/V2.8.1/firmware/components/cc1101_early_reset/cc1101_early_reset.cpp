#include "cc1101_early_reset.h"

#include <driver/gpio.h>
#include <esp_rom_sys.h>

namespace esphome::cc1101_early_reset {

static constexpr uint8_t STROBE_SRES = 0x30;       // reset, CC1101 datasheet table 42
static constexpr uint32_t READY_TIMEOUT_US = 5000;  // crystal start: typically 150 us (datasheet table 13)

static gpio_num_t num(uint8_t pin) { return static_cast<gpio_num_t>(pin); }

static void output(uint8_t pin, uint32_t level) {
  gpio_set_level(num(pin), level);  // before the driver is switched on: no wrong level at the pin
  gpio_config_t config{};
  config.pin_bit_mask = 1ULL << pin;
  config.mode = GPIO_MODE_OUTPUT;
  gpio_config(&config);
  gpio_set_level(num(pin), level);
}

static void input(uint8_t pin, bool pull_up) {
  gpio_config_t config{};
  config.pin_bit_mask = 1ULL << pin;
  config.mode = GPIO_MODE_INPUT;
  config.pull_up_en = pull_up ? GPIO_PULLUP_ENABLE : GPIO_PULLUP_DISABLE;
  config.pull_down_en = pull_up ? GPIO_PULLDOWN_DISABLE : GPIO_PULLDOWN_ENABLE;
  gpio_config(&config);
}

// The module pulls SO low as soon as its crystal runs. The pull-up resistor keeps the line high without a module.
static bool wait_ready(uint8_t miso) {
  for (uint32_t us = 0; us < READY_TIMEOUT_US; us += 10) {
    if (gpio_get_level(num(miso)) == 0)
      return true;
    esp_rom_delay_us(10);
  }
  return false;
}

void reset_modules(uint8_t clk, uint8_t miso, uint8_t mosi, std::initializer_list<Module> modules) {
  // Data input low first: in ASK/OOK this switches the carrier off, even before the reset. A pull-down resistor and
  // no driven level, because GDO0 is a clock output of the module after its reset.
  for (const Module &module : modules)
    input(module.gdo0, false);
  for (const Module &module : modules)
    output(module.cs, 1);
  output(clk, 1);
  output(mosi, 0);
  input(miso, true);

  for (const Module &module : modules) {
    // Manual reset sequence, CC1101 datasheet section 19.1.2
    gpio_set_level(num(clk), 1);
    gpio_set_level(num(mosi), 0);
    gpio_set_level(num(module.cs), 0);
    esp_rom_delay_us(2);
    gpio_set_level(num(module.cs), 1);
    esp_rom_delay_us(45);
    gpio_set_level(num(clk), 0);  // SPI mode 0
    gpio_set_level(num(module.cs), 0);
    esp_rom_delay_us(1);
    wait_ready(miso);  // the strobe is sent in any case: it does no harm without an answer
    for (uint8_t bit = 0x80; bit != 0; bit >>= 1) {
      gpio_set_level(num(mosi), (STROBE_SRES & bit) != 0);
      esp_rom_delay_us(1);
      gpio_set_level(num(clk), 1);
      esp_rom_delay_us(1);
      gpio_set_level(num(clk), 0);
    }
    gpio_set_level(num(mosi), 0);
    esp_rom_delay_us(1);
    wait_ready(miso);  // low again: the reset is complete, the module is in IDLE
    gpio_set_level(num(module.cs), 1);
    esp_rom_delay_us(1);
  }
}

}  // namespace esphome::cc1101_early_reset
