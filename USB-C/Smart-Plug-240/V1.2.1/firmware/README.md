<a name="firmware-for-usb-c-smart-plug-240-v12" id="firmware-for-usb-c-smart-plug-240-v12"></a>

# Firmware for USB-C Smart Plug 240 V1.2.1

The firmware also suits V1.2.0; it reports 1.2 as the revision of the board.

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for the USB-C Smart Plug 240, revision V1.2.1. **Firmware 1.1.1:** as delivered the output switches on only at 5 V, and it switches off above 22.5 V. **Firmware 1.1.0:** the board finds its fan by itself, a lower current limit applies without a turning fan, and the output no longer switches on and off without end when a connector becomes too warm. The limits for short circuit and temperature are unchanged. The firmware switches the USB-C connection from Home Assistant, measures voltage, current and power, and switches off on overcurrent, short circuit, overvoltage and overtemperature.

**Fan:** the full current needs a fan with **three wires (5 V, GND, speed signal)**. With a two-wire fan or without a fan the board switches off above 2.4 A.

**Status:** this revision has the status design. The configuration passes the check `esphome config`, and the ready-made image was compiled with ESPHome 2026.12.2. The protection logic was simulated on a computer. **The firmware has not been tested on real hardware.** All limits are calculated and have to be checked on the first board (section "Notes for the first board").

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the board (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `usb-c-smart-plug-240_board.yaml` | Values of this board: shunt, limits, temperature model. Each limit has its reason as a comment. |
| `usb-c-smart-plug_common.yaml` | Common part of all USB-C Smart Plug boards: pins, network, operation, display |
| `components/usbc_smart_plug/` | Own ESPHome component: protection logic, INA237, driver pin |
| `usb-c-smart-plug-240.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `usb-c-smart-plug-240_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through the programming pads |
| `USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |

## Protection

All functions run on the board and do not need Wi-Fi or Home Assistant.

| Function | Value | Reaction |
|---|---|---|
| Overcurrent | above 5.15 A for longer than 1 s while the fan turns; above 2.4 A for longer than 1 s without a turning fan | off, fault is stored |
| Short circuit, in hardware | above 8 A in both directions | off, fault is stored |
| Overvoltage, in hardware | as delivered above 22.5 V, with "Allow more than 20 V" above 52 V at the receptacle (INA237); 52.4 to 56.0 V at both sides (comparator) | off, fault is stored |
| Overvoltage, by the ADC | as delivered above 24 V, with "Allow more than 20 V" above 53 V at one side for 300 ms | off, fault is stored |
| Plug temperature (estimate from sensor and current) | warning from 66 °C, off at 70 °C | off, returns by itself after cooling down; after the third switch-off of this kind, each less than 2 hours after the one before, the fault is stored |
| Measuring chip, in hardware | limit falls with the current: 75 °C without load, 40 °C at 5.15 A | off, fault is stored |
| Sensors at the connectors, in hardware | limit falls with the current: 72 °C without load, 45 °C at 5.15 A | off, fault is stored |
| Temperature sensor defective | open or short | off until the sensor delivers valid values for 10 s |
| Switch-on check | short circuit while switching on (fast measurement for 0.2 s); no voltage at the output afterwards | off, fault is stored, no second attempt |
| Measuring chip or sensor missing or settings lost | checked every second | off until it is set up again |
| Main loop stands still while the output is on | about 3 s | reset by a watchdog in hardware, the output is off |
| Crash of the program | about half a second (estimate) | the restarted program switches the output off at its very beginning; until then the limits in hardware apply |

The output is off after every start, in safe mode and without the 3.3 V supply. It is switched on only if exactly one side carries voltage, the other side is without voltage, the source voltage is at most 22 V, and the limits in the measuring chip and in both temperature sensors were read back.

- **Stored fault:** the output stays off until it is switched on again in Home Assistant or the board is unplugged and plugged in again. A restart without unplugging does not release the fault. Exception: the fault "more than 20 V" is released only by the button "Confirm voltage fault".
- **Loop protection:** after more than three restarts or protection events with less than 60 seconds between them the output stays off for 10 minutes. The button "Release loop protection" ends this earlier.
- **Switching on above 5 V:** a short circuit, an overload or large capacitors at the output can overload the switching transistor. It can then conduct permanently, and the Smart Plug no longer switches off (calculated, not measured). As delivered, the output therefore switches on only at 5 V (firmware 1.1.1). The setting "Switch on only at 5 V" can be turned off; the risk described here then applies.
- **Voltage change to 28 V or 48 V while the output is on:** under load or with large capacitors at the output it can overload the switching transistor in the same way (calculated, not measured). As delivered, the output therefore switches off above 22.5 V, and the board works up to 20 V and 5 A. More than 20 V only with the setting "Allow more than 20 V" and at own risk. The first change of the voltage is not fully covered; a power supply with at most 20 V avoids it.
- **Short circuit protection has limits:** the source has to limit its current itself, as USB PD sources do. At a source with very large capacitors or without current limit, the switch can be damaged and may then no longer disconnect. If the supply breaks down within 0.5 s after switching on, this counts as a failed attempt for the loop protection.
- **After a power failure** the output returns to the last requested state as soon as all conditions are met. At the first start it is off.

## Operation

- **Switching on** is possible up to a source voltage of 22 V. After switching on, the devices may negotiate up to 20 V as delivered, and up to 48 V (EPR) with "Allow more than 20 V".
- **Setting "Switch on only at 5 V":** on as delivered. After an update from firmware 1.1.0 it stays off if it was off; it then has to be turned on once. "Switch-on protection" shows its state in plain words.
  - Off: the output can be switched on again at any time. A power supply that has kept a higher voltage after switching off passes it on at once, and a short circuit, an overload or large capacitors at the output meet this higher voltage. **Risk:** the switching transistor can be destroyed and then no longer disconnect (calculated).
  - On: the output switches on only while the source supplies 5 V, so an existing short circuit meets 5 V. If the power supply has kept a higher voltage, the board has to be unplugged and plugged in again before switching on; Home Assistant alone cannot switch it on then.
- **Setting "Allow more than 20 V":** off as delivered. Above 22.5 V the measuring device INA237 then switches off without the program flow of the firmware, at the latest about 5 ms after it sees this voltage. The INA237 measures at the receptacle; if the power supply is at the plug, it measures the output, which rises more slowly, and the switch-off follows later. The fault stays stored, also after a restart or a power failure. It is released only by the button "Confirm voltage fault"; afterwards the output has to be switched on again. A power supply and a device that both support more than 20 V (EPR) negotiate it on their own; as delivered the output then switches off and stays off. At a power supply that already supplies more than 22 V the output stays off in every case. Power supplies for 20 V supply at most 21.0 V (+5 %), with PPS at most 22.05 V; the switch-off lies between 22.35 and 22.65 V with the errors of the INA237 (calculated from the datasheet).
- **What the limit does not cover:** the first change of the voltage is faster than the switch-off. Calculated for the most unfavourable gate driver, a warm board and the fastest rise that USB Power Delivery permits, not measured:

  | Voltage change | Load | Switching transistor |
  |---|---|---|
  | 5 V to 28 V | 0.5 A | within its limits |
  | 5 V to 28 V | 3 A | can be overloaded |
  | 5 V to 48 V | 0.5 A | can be overloaded |
  | 20 V to 48 V | 0.5 A and 100 µF | within its limits |
  | 20 V to 48 V | 3 A | can be overloaded |

- **Continuous current:** until both connectors have been measured on a built board, the limits are strict: they assume that the connected device takes no heat from the contacts. According to the calculation at least 4.5 A are possible at 25 °C and 3.9 A at 35 °C ambient temperature with the fan running, and roughly 2.4 A at 25 °C if the fan stands still (estimate). More is possible under better conditions, at most 5 A. The section [After the measurement](#after-the-measurement) describes how the limit is raised.
- **The Smart Plug switches off, it does not reduce the current.** The connected device decides how much current it draws. If it draws more than the limit, the connection is interrupted and the fault is stored. A device that fits the limit has to be chosen:

  | Fan | Limit | Fits, for example | Does not fit, for example |
  |---|---|---|---|
  | turns | 5.15 A; in continuous operation the temperature decides, see "Continuous current" | up to 65 W at 20 V (3.25 A) | more than the current given under "Continuous current" |
  | none, or stands still | 2.4 A | up to 45 W at 20 V (2.25 A) | 60 W or 65 W at 20 V (3 A and 3.25 A), all operation with 5 A |

- **The fan is found by the board itself.** At the very first start the board measures the speed of the fan at two voltages. **The output waits for this search, only this one time:** about 32 seconds with a fan, about 8 seconds without one, at most about one minute. Meanwhile "Message" shows "looking for a fan". The result is stored permanently, so later starts do not wait. If no fan was found, the board looks again in the background at every start; a fan that is fitted later is found this way. As long as the lower limit applies, "Message" shows "on, lower current limit: no running fan". The entity "Fan state" shows "searching", "running", "resting", "none detected" or "fault", and "Current limit" shows the limit in force. **After assembly "Fan state" has to show "running"** (or "resting", if the output has been off for about a minute) before a device with a higher current is connected.
- **The fan rests while the output is off.** It runs on for one minute after switching off and stops when the estimated connector temperature is below 40 °C; from 45 °C it runs also with the output off. This saves about 0.7 W (calculated). Before the output is switched on again, the fan starts and its speed is checked. **The output therefore follows about 3 to 6 seconds after the command**; "Message" shows "the fan starts first" meanwhile. If the fan does not turn, the output follows after about 15 seconds with the lower limit, and "Fan fault" is reported. After plugging in there is no such wait, because the fan already runs.
- **Without a fan** no fault is reported. The supply of the fan is only switched on for the search after a start and then stays off.
- **If a known fan stops,** "Fan fault" is reported and the limit falls to 2.4 A after about 10 seconds. If the current is higher at that moment, the output switches off. If the signal is also missing at full voltage, the supply of the fan is switched off; it is tried again after 10 minutes while the output is off, and at every start.
- **Setting "Fan setting":** "Automatic" is the normal setting. "No fan" switches the supply off and forgets a stored fan; "Automatic" afterwards starts a new search. "Fan fitted" reports a fault even if a fan was never found.
- **Fan with two wires:** `fan_tachometer` is set to `"false"`. The fan runs, but its standstill cannot be noticed. The limit without a fan therefore applies.
- **Limit without a fan:** `current_limit_without_fan` in `usb-c-smart-plug-240_board.yaml`, calculated for 25 °C and not measured. It may only be raised after the measurement described below, made without a fan in the closed enclosure.
- **Speed of the fan:** a known fan runs at full speed for 10 seconds after the start, then, while the output is on, always at least at its lowest speed (about 4.8 V), faster from about 2 A or from an estimated connector temperature of 45 °C, and at full speed from 4 A or 58 °C. With all tolerances the lowest voltage is at least 4.5 V, the lower limit of many small fans. Only the search for a fan uses about 4.2 V for some seconds. The fan is therefore only slightly quieter at a small load than at full speed. The protection does not rely on the fan: the temperature rule applies in every case.
- **Temperature sensors:** one TMP112 next to each connector. If one of them does not answer, the output switches off within 0.5 s.
- **Output** switches the connection. It shows "on" only while the switch really conducts. If the output is waiting or in a fault, the button "Output off" withdraws the request. The entities "State" and "Message" give the reason.
- **Switch-off by temperature:** the output returns when the plug would stay below 64 °C with the same current. In a warm room this can take long. Switching off and on again in Home Assistant allows an earlier attempt, for example with a smaller load.
- **Updates** are only accepted while the output is off, because the protection does not run during the transfer. The output is switched off first in Home Assistant; otherwise the update ends with a timeout. An upload on the setup page switches the output off by itself. A restart interrupts the connection.
- **Status LED:** lit = on, slow pulsing = waiting, short flash every second = fault, dark = off. The brightness is adjustable from 0 to 100 %, and 0 switches the LED off.

## Wi-Fi

- Without a known network the board opens the access point "USB-C Smart Plug 240 Setup" after 90 seconds. Without stored network data the access point opens immediately.
- **If there was no connection within 5 minutes after plugging in, Wi-Fi is switched off completely, including the access point.** This lowers the heat next to the plug. Wi-Fi returns the next time the board is plugged in. Once connected, Wi-Fi stays on until the next start and searches again after a loss. The access point does not open again in this case; for another network the board is unplugged and plugged in again. All protection functions continue without Wi-Fi.
- After ten starts in a row that were shorter than 10 seconds the board starts in safe mode for 5 minutes: the output is off, and only Wi-Fi and updates run.

## First installation

The board has no USB connection to the ESP32. The first installation uses the six programming pads (GND, 3V3, EN, IO9, RX, TX) and a USB-to-serial adapter with 3.3 V signals.

1. The USB-C connections of the board are unplugged.
2. GND, 3V3, RX and TX are connected to the adapter. TX of the adapter goes to RX of the board and vice versa. The 3.3 V output of the adapter has to supply at least 500 mA.
3. IO9 is connected to GND, then EN is briefly connected to GND. The ESP32 now waits for the firmware.
4. `USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_factory.bin` is written to address 0x0, for example with `esptool --chip esp32c3 write-flash 0x0 USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_factory.bin` or on the page [web.esphome.io](https://web.esphome.io).
5. The connections are removed, and the board is plugged in.

The ready-made image contains no network data and no encryption key. It is intended only for the first setup:

1. After plugging in, the board opens the access point "USB-C Smart Plug 240 Setup" without a password. The setup page opens after connecting, and the Wi-Fi network is selected there. This has to be done within 5 minutes.
2. Home Assistant finds the board through the ESPHome integration and sets the encryption key of the API.
3. As long as this image is installed, every device in the local network can install a different firmware while the output is off. The image should therefore be replaced soon with an own configuration (next section).

## Compiling the firmware

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder, and every value in it is replaced.
2. `usb-c-smart-plug-240.yaml` is compiled with ESPHome 2026.12.2 or newer.
3. The output is switched off, and the firmware is installed as an OTA update. From then on, updates use the encryption key of the API.

ESPHome reports two warnings about GPIO18 and GPIO19 (USB-Serial-JTAG). They are expected, because these pins carry the I²C bus.

## After the measurement

The value `contact_heating` in `usb-c-smart-plug-240_board.yaml` describes how much warmer the contacts are than the sensors next to them. It is set to 1.25, so that the contacts stay below 70 °C even if the connected device or power supply takes no heat from them. A measurement on the first built board is mandatory before this value is lowered. Expected are about 0.68.

1. The board is completely assembled: heatsinks, thermal pads, fan and enclosure. One thin thermocouple is attached to a VBUS contact inside the mated connector at the receptacle J1 and one at the plug J2, for example at the contacts of an opened cable plug. **A measurement at the outer shell is not sufficient;** without access to the contacts the value stays at 1.25.
2. The contact temperature, the current and the two values "Temperature at the receptacle" and "Temperature at the plug" from Home Assistant are noted at 3 A, 4 A and 4.5 A, each time after the temperatures have changed by less than 0.5 °C in 10 minutes. The measurement is made with the fan running and with the fan disconnected, and also with a power supply and a device that are hot themselves.
3. For every measurement the following is calculated: `C = (contact temperature - higher sensor temperature + 1) / (current x current)`.
4. The new value is `contact_heating = 1.1 x highest C - 0.14`, rounded up to two decimals. **It is never set below 0.68.** If the result is above 1.25, the higher value has to be entered.
5. With the new value the board is operated at 5 A until the temperatures are stable. The contacts must stay below 70 °C and must not be more than 30 °C above the ambient temperature; this is the limit of the USB Type-C specification, release 2.5. Otherwise the value 1.25 is restored.

The following limits do not change, whatever the measurement shows: switch-off at an estimated connector temperature of 70 °C, switch-off above 5.15 A, and the limits in hardware (measuring chip and both temperature sensors). The configuration does not accept higher values for the first two. The limits in hardware are always calculated with 1.25; a lower `contact_heating` does not raise them.

## Notes for the first board

The first run should use a laboratory power supply with current limit. The following points have to be measured:

- time from the trip line to the driver pin,
- behaviour of the output when the program stands still (about 3 s) and after a crash,
- switch-off at 5.15 A after 1 s and at 8 A in hardware, and the overvoltage switch-off,
- 3.3 V at the programming pad while the fan supply is switched on and Wi-Fi transmits: at least 3.0 V,
- switch-off by the temperature sensors in hardware, for example with warm air,
- start of the fan at the lowest voltage of about 4.8 V,
- temperature of both plug connections against the estimate at several currents,
- accuracy of the voltage measurement near 0 V (limit "without voltage": 0.52 V),
- behaviour below 0 °C; operation is intended down to about -10 °C,
- free memory and the duration of an update at 80 MHz.

<a id="deutsch"></a>
<details>
<summary><b>Deutsche Fassung</b></summary>

<a name="firmware-für-usb-c-smart-plug-240-v12" id="firmware-für-usb-c-smart-plug-240-v12"></a>

# Firmware für USB-C Smart Plug 240 V1.2.1

Die Firmware passt auch zur V1.2.0; als Fassung der Platine meldet sie 1.2.

Dieser Ordner enthält die ESPHome-Konfiguration für den USB-C Smart Plug 240, Fassung V1.2.1. **Firmware 1.1.1:** Im Lieferzustand schaltet der Ausgang nur bei 5 V ein, und er schaltet über 22,5 V ab. **Firmware 1.1.0:** Die Platine findet ihren Lüfter selbst, ohne drehenden Lüfter gilt eine niedrigere Stromgrenze, und der Ausgang schaltet nicht mehr endlos aus und ein, wenn eine Steckstelle zu warm wird. Die Grenzwerte für Kurzschluss und Temperatur sind unverändert. Die Firmware schaltet die USB-C-Verbindung aus Home Assistant, misst Spannung, Strom und Leistung und schaltet bei Überstrom, Kurzschluss, Überspannung und Übertemperatur ab.

**Lüfter:** Für den vollen Strom ist ein Lüfter mit **drei Drähten (5 V, GND, Drehzahlsignal)** nötig. Mit einem zweiadrigen Lüfter oder ohne Lüfter schaltet die Platine über 2,4 A ab.

**Status:** Diese Fassung hat den Status Design. Die Konfiguration besteht die Prüfung `esphome config`, und das fertige Abbild wurde mit ESPHome 2026.12.2 gebaut. Die Schutzlogik wurde am Rechner simuliert. **Die Firmware wurde nicht auf echter Hardware getestet.** Alle Grenzwerte sind gerechnet und müssen an der ersten Platine geprüft werden (Abschnitt „Hinweise für die erste Platine“).

**Lizenz:** Eine aus diesen Dateien gebaute Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platine (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Zweck |
|---|---|
| `usb-c-smart-plug-240_board.yaml` | Werte dieser Platine: Shunt, Grenzwerte, Temperaturmodell. Zu jedem Grenzwert steht die Begründung als Kommentar. |
| `usb-c-smart-plug_common.yaml` | Gemeinsamer Teil aller USB-C-Smart-Plug-Platinen: Pins, Netzwerk, Bedienung, Anzeige |
| `components/usbc_smart_plug/` | Eigene ESPHome-Komponente: Schutzlogik, INA237, Treiber-Pin |
| `usb-c-smart-plug-240.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und Schlüssel aus `secrets.yaml` |
| `usb-c-smart-plug-240_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml` mit Platzhaltern |
| `USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für das erste Aufspielen über die Programmierflächen |
| `USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbilder |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Abbildern enthalten ist |

## Schutz

Alle Funktionen laufen auf der Platine und brauchen weder WLAN noch Home Assistant.

| Funktion | Wert | Reaktion |
|---|---|---|
| Überstrom | über 5,15 A länger als 1 s, solange der Lüfter dreht; über 2,4 A länger als 1 s ohne drehenden Lüfter | aus, Störung wird gespeichert |
| Kurzschluss, in Hardware | über 8 A in beiden Richtungen | aus, Störung wird gespeichert |
| Überspannung, in Hardware | im Lieferzustand über 22,5 V, mit „Allow more than 20 V“ über 52 V an der Buchse (INA237); 52,4 bis 56,0 V an beiden Seiten (Komparator) | aus, Störung wird gespeichert |
| Überspannung, über den ADC | im Lieferzustand über 24 V, mit „Allow more than 20 V“ über 53 V an einer Seite für 300 ms | aus, Störung wird gespeichert |
| Temperatur der Steckstelle (Schätzung aus Fühler und Strom) | Warnung ab 66 °C, aus bei 70 °C | aus, kehrt nach dem Abkühlen von selbst zurück; nach der dritten Abschaltung dieser Art, jeweils weniger als 2 Stunden nach der vorigen, wird die Störung gespeichert |
| Messchip, in Hardware | Grenze sinkt mit dem Strom: 75 °C ohne Last, 40 °C bei 5,15 A | aus, Störung wird gespeichert |
| Fühler an den Steckverbindern, in Hardware | Grenze sinkt mit dem Strom: 72 °C ohne Last, 45 °C bei 5,15 A | aus, Störung wird gespeichert |
| Temperaturfühler defekt | Unterbrechung oder Kurzschluss | aus, bis der Fühler 10 s lang gültige Werte liefert |
| Einschaltprüfung | Kurzschluss beim Einschalten (schnelle Messung für 0,2 s); danach keine Spannung am Ausgang | aus, Störung wird gespeichert, kein zweiter Versuch |
| Messchip oder Fühler fehlt oder hat seine Einstellungen verloren | Prüfung jede Sekunde | aus, bis er wieder eingerichtet ist |
| Hauptschleife steht bei eingeschaltetem Ausgang still | etwa 3 s | Neustart durch einen Watchdog in Hardware, der Ausgang ist aus |
| Absturz des Programms | etwa eine halbe Sekunde (geschätzt) | das neu gestartete Programm schaltet den Ausgang ganz am Anfang aus; bis dahin gelten die Grenzen in Hardware |

Der Ausgang ist nach jedem Start, im Safe Mode und ohne 3,3-V-Versorgung aus. Er wird nur eingeschaltet, wenn genau eine Seite Spannung hat, die andere Seite stromlos ist, die Quelle höchstens 22 V liefert und die Grenzwerte im Messchip und in beiden Temperaturfühlern zurückgelesen wurden.

- **Gespeicherte Störung:** Der Ausgang bleibt aus, bis er in Home Assistant neu eingeschaltet oder die Platine neu eingesteckt wird. Ein Neustart ohne Ausstecken gibt die Störung nicht frei. Ausnahme: Die Störung „more than 20 V“ gibt nur die Taste „Confirm voltage fault“ frei.
- **Schleifenschutz:** Nach mehr als drei Neustarts oder Schutzauslösungen mit jeweils weniger als 60 Sekunden Abstand bleibt der Ausgang 10 Minuten aus. Die Taste „Release loop protection“ beendet das früher.
- **Einschalten über 5 V:** Ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang können den Schalttransistor überlasten. Er kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb nur bei 5 V ein (Firmware 1.1.1). Die Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten) lässt sich ausschalten, dann gilt das hier beschriebene Risiko.
- **Spannungssprung auf 28 V oder 48 V bei eingeschaltetem Ausgang:** Unter Last oder mit großen Kondensatoren am Ausgang kann er den Schalttransistor ebenso überlasten (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb über 22,5 V ab, und die Platine arbeitet bis 20 V und 5 A. Mehr als 20 V nur mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben) und auf eigenes Risiko. Der erste Spannungssprung ist nicht vollständig abgedeckt; ein Netzteil mit höchstens 20 V vermeidet ihn.
- **Der Kurzschlussschutz hat Grenzen:** Die Quelle muss ihren Strom selbst begrenzen, wie es USB-PD-Quellen tun. An einer Quelle mit sehr großen Kondensatoren oder ohne Strombegrenzung kann der Schalter beschädigt werden und trennt dann möglicherweise nicht mehr. Bricht die Versorgung innerhalb von 0,5 s nach dem Einschalten zusammen, zählt das als Fehlversuch für den Schleifenschutz.
- **Nach einem Stromausfall** kehrt der Ausgang in den zuletzt gewünschten Zustand zurück, sobald alle Bedingungen erfüllt sind. Beim ersten Start ist er aus.

## Bedienung

- **Einschalten** ist bis zu einer Quellspannung von 22 V möglich. Nach dem Einschalten dürfen die Geräte im Lieferzustand bis 20 V aushandeln, mit „Allow more than 20 V“ bis 48 V (EPR).
- **Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten):** im Lieferzustand an. Nach einem Update von Firmware 1.1.0 bleibt sie aus, wenn sie aus war; sie ist dann einmal einzuschalten. „Switch-on protection“ zeigt ihren Zustand im Klartext.
  - Aus: Der Ausgang lässt sich jederzeit wieder einschalten. Ein Netzteil, das nach dem Ausschalten auf einer höheren Spannung geblieben ist, gibt diese sofort weiter, und ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang treffen auf diese höhere Spannung. **Risiko:** Der Schalttransistor kann zerstört werden und trennt dann nicht mehr (gerechnet).
  - An: Der Ausgang schaltet nur ein, solange die Quelle 5 V liefert; ein bestehender Kurzschluss trifft dann auf 5 V. Ist das Netzteil auf einer höheren Spannung geblieben, muss die Platine vor dem Einschalten aus- und wieder eingesteckt werden; aus Home Assistant allein lässt sie sich dann nicht einschalten.
- **Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben):** im Lieferzustand aus. Über 22,5 V schaltet dann der Messbaustein INA237 ohne den Programmablauf der Firmware ab, spätestens etwa 5 ms, nachdem er diese Spannung sieht. Der INA237 misst an der Buchse; hängt das Netzteil am Stecker, misst er den Ausgang, der langsamer steigt, und die Abschaltung folgt später. Die Störung bleibt gespeichert, auch nach einem Neustart oder Stromausfall. Nur die Taste „Confirm voltage fault“ (Spannungsstörung quittieren) gibt sie frei; danach ist der Ausgang neu einzuschalten. Netzteil und Gerät, die beide mehr als 20 V beherrschen (EPR), handeln das von selbst aus; im Lieferzustand schaltet der Ausgang dann ab und bleibt aus. An einem Netzteil, das schon mehr als 22 V liefert, bleibt der Ausgang in jedem Fall aus. Netzteile für 20 V liefern höchstens 21,0 V (+5 %), mit PPS höchstens 22,05 V; die Abschaltung liegt mit den Fehlern des INA237 zwischen 22,35 und 22,65 V (aus dem Datenblatt gerechnet).
- **Was die Grenze nicht abdeckt:** Der erste Spannungssprung ist schneller als die Abschaltung. Gerechnet für den ungünstigsten Gate-Treiber, eine warme Platine und den schnellsten Anstieg, den USB Power Delivery erlaubt, nicht gemessen:

  | Spannungssprung | Last | Schalttransistor |
  |---|---|---|
  | 5 V auf 28 V | 0,5 A | innerhalb seiner Grenzen |
  | 5 V auf 28 V | 3 A | kann überlastet werden |
  | 5 V auf 48 V | 0,5 A | kann überlastet werden |
  | 20 V auf 48 V | 0,5 A und 100 µF | innerhalb seiner Grenzen |
  | 20 V auf 48 V | 3 A | kann überlastet werden |

- **Dauerstrom:** Bis beide Steckverbinder an einer gebauten Platine gemessen sind, sind die Grenzen streng: Sie setzen voraus, dass das angeschlossene Gerät den Kontakten keine Wärme abnimmt. Nach der Rechnung sind mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A und bei 35 °C mindestens 3,9 A möglich, bei stehendem Lüfter und 25 °C grob geschätzt 2,4 A. Unter besseren Bedingungen ist mehr möglich, höchstens 5 A. Der Abschnitt [Nach der Messung](#nach-der-messung) beschreibt, wie die Grenze angehoben wird.
- **Der Smart Plug schaltet ab, er verringert den Strom nicht.** Wie viel Strom fließt, bestimmt das angeschlossene Gerät. Zieht es mehr als die Grenze, wird die Verbindung getrennt und die Störung gespeichert. Es ist ein Gerät zu wählen, das zur Grenze passt:

  | Lüfter | Grenze | Passt, zum Beispiel | Passt nicht, zum Beispiel |
  |---|---|---|---|
  | dreht | 5,15 A; im Dauerbetrieb entscheidet die Temperatur, siehe „Dauerstrom“ | bis 65 W bei 20 V (3,25 A) | mehr als der unter „Dauerstrom“ genannte Strom |
  | keiner oder steht | 2,4 A | bis 45 W bei 20 V (2,25 A) | 60 W oder 65 W bei 20 V (3 A und 3,25 A), jeder Betrieb mit 5 A |

- **Die Platine findet den Lüfter selbst.** Beim allerersten Start misst sie die Drehzahl des Lüfters bei zwei Spannungen. **Der Ausgang wartet auf diese Suche, nur dieses eine Mal:** etwa 32 Sekunden mit Lüfter, etwa 8 Sekunden ohne, höchstens etwa eine Minute. „Message“ zeigt währenddessen „looking for a fan“. Das Ergebnis wird dauerhaft gespeichert, spätere Starts warten deshalb nicht. Wurde kein Lüfter gefunden, sucht die Platine bei jedem Start im Hintergrund erneut; ein später eingebauter Lüfter wird so gefunden. Solange die niedrigere Grenze gilt, zeigt „Message“ „on, lower current limit: no running fan“. Die Entität „Fan state“ zeigt „searching“ (sucht), „running“ (läuft), „resting“ (ruht), „none detected“ (keiner erkannt) oder „fault“ (Störung), „Current limit“ zeigt die geltende Grenze. **Nach dem Zusammenbau muss „Fan state“ den Wert „running“ zeigen** (oder „resting“, wenn der Ausgang seit etwa einer Minute aus ist), bevor ein Gerät mit höherem Strom angeschlossen wird.
- **Der Lüfter ruht, solange der Ausgang aus ist.** Nach dem Ausschalten läuft er eine Minute nach und hält an, wenn die geschätzte Temperatur der Steckverbinder unter 40 °C liegt; ab 45 °C läuft er auch bei ausgeschaltetem Ausgang. Das spart etwa 0,7 W (gerechnet). Vor dem nächsten Einschalten läuft der Lüfter an, und seine Drehzahl wird geprüft. **Der Ausgang folgt deshalb etwa 3 bis 6 Sekunden nach dem Befehl**; „Message“ zeigt währenddessen „the fan starts first“. Dreht der Lüfter nicht, folgt der Ausgang nach etwa 15 Sekunden mit der niedrigeren Grenze, und „Fan fault“ wird gemeldet. Nach dem Einstecken gibt es diese Wartezeit nicht, weil der Lüfter dann schon läuft.
- **Ohne Lüfter** wird keine Störung gemeldet. Die Versorgung des Lüfters ist nur während der Suche nach einem Start eingeschaltet und bleibt danach aus.
- **Bleibt ein bekannter Lüfter stehen,** erscheint „Fan fault“, und die Grenze sinkt nach etwa 10 Sekunden auf 2,4 A. Ist der Strom in diesem Moment höher, schaltet der Ausgang ab. Fehlt das Signal auch bei voller Spannung, wird die Versorgung des Lüfters abgeschaltet; ein neuer Versuch folgt nach 10 Minuten bei ausgeschaltetem Ausgang und bei jedem Start.
- **Einstellung „Fan setting“:** „Automatic“ ist die normale Einstellung. „No fan“ schaltet die Versorgung ab und vergisst einen gespeicherten Lüfter; „Automatic“ startet danach eine neue Suche. „Fan fitted“ meldet auch dann eine Störung, wenn nie ein Lüfter gefunden wurde.
- **Lüfter mit zwei Drähten:** `fan_tachometer` wird auf `"false"` gesetzt. Der Lüfter läuft, sein Stillstand kann aber nicht bemerkt werden. Deshalb gilt die Grenze ohne Lüfter.
- **Grenze ohne Lüfter:** `current_limit_without_fan` in `usb-c-smart-plug-240_board.yaml`, für 25 °C berechnet und nicht gemessen. Sie darf erst nach der unten beschriebenen Messung angehoben werden, und zwar ohne Lüfter im geschlossenen Gehäuse.
- **Drehzahl des Lüfters:** Ein bekannter Lüfter läuft nach dem Start 10 Sekunden mit voller Drehzahl, danach bei eingeschaltetem Ausgang immer mindestens mit der kleinsten Drehzahl (etwa 4,8 V), schneller ab etwa 2 A oder ab einer geschätzten Temperatur der Steckverbinder von 45 °C und mit voller Drehzahl ab 4 A oder 58 °C. Mit allen Toleranzen liegt die kleinste Spannung bei mindestens 4,5 V, der unteren Grenze vieler kleiner Lüfter. Nur die Suche nach einem Lüfter nutzt für einige Sekunden etwa 4,2 V. Der Lüfter ist deshalb bei kleiner Last nur wenig leiser als bei voller Drehzahl. Der Schutz verlässt sich nicht auf den Lüfter: Die Temperaturregel gilt in jedem Fall.
- **Temperaturfühler:** je ein TMP112 neben beiden Steckverbindern. Antwortet einer davon nicht, schaltet der Ausgang innerhalb von 0,5 s ab.
- **Output** schaltet die Verbindung. Der Schalter zeigt nur dann „ein“, wenn die Verbindung wirklich besteht. Wartet der Ausgang oder liegt eine Störung an, nimmt die Taste „Output off“ den Wunsch zurück. Die Entitäten „State“ und „Message“ nennen den Grund.
- **Abschaltung wegen Temperatur:** Der Ausgang kehrt zurück, wenn die Steckstelle mit demselben Strom unter 64 °C bliebe. In einem warmen Raum kann das lange dauern. Aus- und Einschalten in Home Assistant erlaubt einen früheren Versuch, zum Beispiel mit kleinerer Last.
- **Updates** werden nur bei ausgeschaltetem Ausgang angenommen, weil der Schutz während der Übertragung nicht läuft. Der Ausgang wird vorher in Home Assistant ausgeschaltet; sonst endet das Update mit einer Zeitüberschreitung. Beim Hochladen über die Einrichtungsseite schaltet der Ausgang von selbst aus. Ein Neustart unterbricht die Verbindung.
- **Status-LED:** leuchtet = ein, langsames Pulsieren = wartet, kurzer Blitz jede Sekunde = Störung, dunkel = aus. Die Helligkeit ist von 0 bis 100 % einstellbar, 0 schaltet die LED ab.

## WLAN

- Ohne bekanntes Netz öffnet die Platine nach 90 Sekunden den Zugangspunkt „USB-C Smart Plug 240 Setup“. Ohne gespeicherte Netzwerkdaten öffnet er sich sofort.
- **Besteht 5 Minuten nach dem Einstecken keine Verbindung, wird das WLAN ganz abgeschaltet, auch der Zugangspunkt.** Das verringert die Wärme neben dem Stecker. Beim nächsten Einstecken ist das WLAN wieder da. Nach einer erfolgreichen Verbindung bleibt es bis zum nächsten Start an und sucht nach einem Abriss weiter. Der Zugangspunkt öffnet sich dann nicht wieder; für ein anderes Netz wird die Platine aus- und wieder eingesteckt. Alle Schutzfunktionen laufen ohne WLAN weiter.
- Nach zehn Starts in Folge unter 10 Sekunden startet die Platine für 5 Minuten im Safe Mode: Der Ausgang ist aus, nur WLAN und Updates laufen.

## Erstes Aufspielen

Die Platine hat keine USB-Verbindung zum ESP32. Das erste Aufspielen läuft über die sechs Programmierflächen (GND, 3V3, EN, IO9, RX, TX) und einen USB-Seriell-Adapter mit 3,3-V-Signalen.

1. Die USB-C-Verbindungen der Platine werden getrennt.
2. GND, 3V3, RX und TX werden mit dem Adapter verbunden. TX des Adapters geht an RX der Platine und umgekehrt. Der 3,3-V-Ausgang des Adapters muss mindestens 500 mA liefern.
3. IO9 wird mit GND verbunden, danach EN kurz mit GND. Der ESP32 wartet jetzt auf die Firmware.
4. `USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_factory.bin` wird an die Adresse 0x0 geschrieben, zum Beispiel mit `esptool --chip esp32c3 write-flash 0x0 USB-C-Smart-Plug-240_V1.2.1_ESPHome-2026.12.2_factory.bin` oder auf der Seite [web.esphome.io](https://web.esphome.io).
5. Die Verbindungen werden entfernt, und die Platine wird eingesteckt.

Das fertige Abbild enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht:

1. Nach dem Einstecken öffnet die Platine den Zugangspunkt „USB-C Smart Plug 240 Setup“ ohne Passwort. Nach dem Verbinden öffnet sich die Einrichtungsseite, dort wird das WLAN ausgewählt. Das muss innerhalb von 5 Minuten geschehen.
2. Home Assistant findet die Platine über die ESPHome-Integration und setzt den Schlüssel der API.
3. Solange dieses Abbild installiert ist, kann jedes Gerät im lokalen Netz bei ausgeschaltetem Ausgang eine andere Firmware aufspielen. Das Abbild sollte deshalb bald durch eine eigene Konfiguration ersetzt werden (nächster Abschnitt).

## Firmware bauen

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert, und jeder Wert darin wird ersetzt.
2. `usb-c-smart-plug-240.yaml` wird mit ESPHome 2026.12.2 oder neuer gebaut.
3. Der Ausgang wird ausgeschaltet und die Firmware als OTA-Update aufgespielt. Ab dann verwenden Updates den Schlüssel der API.

ESPHome meldet zwei Warnungen zu GPIO18 und GPIO19 (USB-Serial-JTAG). Sie sind erwartet, weil diese Pins den I²C-Bus tragen.

## Nach der Messung

Der Wert `contact_heating` in `usb-c-smart-plug-240_board.yaml` beschreibt, wie viel wärmer die Kontakte sind als die Fühler daneben. Er steht auf 1.25, damit die Kontakte auch dann unter 70 °C bleiben, wenn das angeschlossene Gerät oder Netzteil ihnen keine Wärme abnimmt. Eine Messung am ersten Aufbau ist Pflicht, bevor dieser Wert gesenkt wird. Erwartet werden etwa 0.68.

1. Die Platine ist vollständig aufgebaut: Kühlkörper, Wärmeleitpads, Lüfter und Gehäuse. Je ein dünnes Thermoelement wird an einem VBUS-Kontakt in der gesteckten Verbindung an der Buchse J1 und am Stecker J2 befestigt, zum Beispiel an den Kontakten eines geöffneten Kabelsteckers. **Eine Messung am äußeren Schirm genügt nicht;** ohne Zugang zu den Kontakten bleibt der Wert bei 1.25.
2. Die Kontakttemperatur, der Strom und die beiden Werte „Temperature at the receptacle“ und „Temperature at the plug“ aus Home Assistant werden bei 3 A, 4 A und 4,5 A notiert, jeweils nachdem sich die Temperaturen in 10 Minuten um weniger als 0,5 °C geändert haben. Gemessen wird mit laufendem und mit abgeklemmtem Lüfter und auch mit einem Netzteil und einem Gerät, die selbst heiß sind.
3. Für jede Messung wird gerechnet: `C = (Kontakttemperatur - höhere Fühlertemperatur + 1) / (Strom x Strom)`.
4. Der neue Wert ist `contact_heating = 1.1 x größtes C - 0.14`, aufgerundet auf zwei Nachkommastellen. **Er wird nie unter 0.68 gesetzt.** Liegt das Ergebnis über 1.25, muss der höhere Wert eingetragen werden.
5. Mit dem neuen Wert wird die Platine bei 5 A betrieben, bis die Temperaturen stabil sind. Die Kontakte müssen unter 70 °C bleiben und dürfen höchstens 30 °C wärmer als die Umgebung sein; das ist die Grenze der USB-Type-C-Spezifikation, Release 2.5. Andernfalls wird wieder 1.25 eingetragen.

Die folgenden Grenzen ändern sich nicht, unabhängig vom Ergebnis der Messung: die Abschaltung bei einer geschätzten Temperatur der Steckverbinder von 70 °C, die Abschaltung über 5,15 A und die Grenzen in Hardware (Messchip und beide Temperaturfühler). Für die ersten beiden nimmt die Konfiguration keine höheren Werte an. Die Grenzen in Hardware werden immer mit 1.25 gerechnet; ein kleinerer Wert von `contact_heating` hebt sie nicht an.

## Hinweise für die erste Platine

Der erste Lauf sollte an einem Labornetzteil mit Strombegrenzung stattfinden. Zu messen sind:

- die Zeit von der Abschaltleitung bis zum Treiber-Pin,
- das Verhalten des Ausgangs bei stehendem Programm (etwa 3 s) und nach einem Absturz,
- die Abschaltung bei 5,15 A nach 1 s und bei 8 A in Hardware, und die Abschaltung bei Überspannung,
- die 3,3 V an der Programmierfläche, während die Lüfterversorgung einschaltet und das WLAN sendet: mindestens 3,0 V,
- die Abschaltung durch die Temperaturfühler in Hardware, zum Beispiel mit Warmluft,
- der Anlauf des Lüfters bei der kleinsten Spannung von etwa 4,8 V,
- die Temperatur beider Steckstellen gegen die Schätzung bei mehreren Strömen,
- die Genauigkeit der Spannungsmessung nahe 0 V (Grenze „stromlos“: 0,52 V),
- das Verhalten unter 0 °C; vorgesehen ist der Betrieb bis etwa -10 °C,
- der freie Speicher und die Dauer eines Updates bei 80 MHz.

</details>
