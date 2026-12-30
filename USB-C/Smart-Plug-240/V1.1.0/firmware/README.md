<a name="firmware-for-usb-c-guard-240-v11" id="firmware-for-usb-c-guard-240-v11"></a>

# Firmware for USB-C Guard 240 V1.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for the USB-C Guard 240, revision V1.1.0. The firmware switches the USB-C connection from Home Assistant, measures voltage, current and power, and switches off on overcurrent, short circuit, overvoltage and overtemperature.

**Status:** this revision has the status design. The configuration passes the check `esphome config`, and the ready-made image was compiled with ESPHome 2026.12.2. The protection logic was simulated on a computer. **The firmware has not been tested on real hardware.** All limits are calculated and have to be checked on the first board (section "Notes for the first board").

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the board (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `usb-c-guard-240_board.yaml` | Values of this board: shunt, limits, temperature model. Each limit has its reason as a comment. |
| `usb-c-guard_common.yaml` | Common part of all USB-C Guard boards: pins, network, operation, display |
| `components/usbc_guard/` | Own ESPHome component: protection logic, INA237, driver pin |
| `usb-c-guard-240.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `usb-c-guard-240_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through the programming pads |
| `USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |

## Protection

All functions run on the board and do not need Wi-Fi or Home Assistant.

| Function | Value | Reaction |
|---|---|---|
| Overcurrent | above 5.15 A for longer than 1 s | off, fault is stored |
| Short circuit, in hardware | above 8 A in both directions | off, fault is stored |
| Overvoltage, in hardware | above 52 V at the receptacle (INA237); 52.4 to 56.0 V at both sides (comparator) | off, fault is stored |
| Overvoltage, by the ADC | above 53 V at one side for 300 ms | off, fault is stored |
| Plug temperature (estimate from sensor and current) | warning from 66 °C, off at 70 °C | off, returns by itself after cooling down |
| Measuring chip, in hardware | limit falls with the current: 75 °C without load, 40 °C at 5.15 A | off, fault is stored |
| Sensors at the connectors, in hardware | limit falls with the current: 72 °C without load, 45 °C at 5.15 A | off, fault is stored |
| Temperature sensor defective | open or short | off until the sensor delivers valid values for 10 s |
| Switch-on check | short circuit while switching on (fast measurement for 0.2 s); no voltage at the output afterwards | off, fault is stored, no second attempt |
| Measuring chip or sensor missing or settings lost | checked every second | off until it is set up again |
| Main loop stands still while the output is on | about 3 s | reset by a watchdog in hardware, the output is off |
| Crash of the program | about half a second (estimate) | the restarted program switches the output off at its very beginning; until then the limits in hardware apply |

The output is off after every start, in safe mode and without the 3.3 V supply. It is switched on only if exactly one side carries voltage, the other side is without voltage, the source voltage is at most 22 V, and the limits in the measuring chip and in both temperature sensors were read back.

- **Stored fault:** the output stays off until it is switched on again in Home Assistant or the board is unplugged and plugged in again. A restart without unplugging does not release the fault.
- **Loop protection:** after more than three restarts or protection events with less than 60 seconds between them the output stays off for 10 minutes. The button "Release loop protection" ends this earlier.
- **Switching on above 5 V:** a short circuit, an overload or large capacitors at the output can overload the switching transistor. It can then conduct permanently, and the Guard no longer switches off (calculated, not measured). Recommendation: switch on only at 5 V; for this, set `v_on_max: 6.0` in the board file of the firmware, then build and install the firmware again.
- **Voltage change to 28 V or 48 V while the output is on:** under load or with large capacitors at the output it can overload the switching transistor in the same way (calculated, not measured). The recommendation above does not prevent this; a power supply with at most 20 V does.
- **Short circuit protection has limits:** the source has to limit its current itself, as USB PD sources do. At a source with very large capacitors or without current limit, the switch can be damaged and may then no longer disconnect. If the supply breaks down within 0.5 s after switching on, this counts as a failed attempt for the loop protection.
- **After a power failure** the output returns to the last requested state as soon as all conditions are met. At the first start it is off.

## Operation

- **Switching on** is possible up to a source voltage of 22 V. After switching on, the devices may negotiate up to 48 V (EPR).
- **Continuous current:** until both connectors have been measured on a built board, the limits are strict: they assume that the connected device takes no heat from the contacts. According to the calculation at least 4.5 A are possible at 25 °C and 3.9 A at 35 °C ambient temperature with the fan running, and roughly 2.4 A at 25 °C if the fan stands still (estimate). More is possible under better conditions, at most 5 A. The section [After the measurement](#after-the-measurement) describes how the limit is raised.
- **Fan:** it runs at full speed for 10 seconds after the start, then always at least at its lowest speed (about 4.2 V), faster from about 2 A or from an estimated connector temperature of 45 °C, and at full speed from 4 A or 58 °C. The NF-A4x10 5V is specified to start from 4 V; with all tolerances the lowest voltage is at least 4.0 V. The fan is therefore only slightly quieter at a small load than at full speed. If the speed signal is missing while the fan is switched on, "Fan fault" is reported in Home Assistant. If the signal is also missing at full voltage, the supply of the fan is switched off; it is tried again after 10 minutes while the output is off, and at every start. This finds a standing fan, a broken wire and a missing fan. The protection does not rely on the fan. For a fan with two wires `fan_tachometer` is set to `"false"`; its standstill is then only noticed by the temperature.
- **Temperature sensors:** one TMP112 next to each connector. If one of them does not answer, the output switches off within 0.5 s.
- **Output** switches the connection. It shows "on" only while the switch really conducts. If the output is waiting or in a fault, the button "Output off" withdraws the request. The entities "State" and "Message" give the reason.
- **Switch-off by temperature:** the output returns when the plug would stay below 64 °C with the same current. In a warm room this can take long. Switching off and on again in Home Assistant allows an earlier attempt, for example with a smaller load.
- **Updates** are only accepted while the output is off, because the protection does not run during the transfer. The output is switched off first in Home Assistant; otherwise the update ends with a timeout. An upload on the setup page switches the output off by itself. A restart interrupts the connection.
- **Status LED:** lit = on, slow pulsing = waiting, short flash every second = fault, dark = off. The brightness is adjustable from 0 to 100 %, and 0 switches the LED off.

## Wi-Fi

- Without a known network the board opens the access point "USB-C Guard 240 Setup" after 90 seconds. Without stored network data the access point opens immediately.
- **If there was no connection within 5 minutes after plugging in, Wi-Fi is switched off completely, including the access point.** This lowers the heat next to the plug. Wi-Fi returns the next time the board is plugged in. Once connected, Wi-Fi stays on until the next start and searches again after a loss. The access point does not open again in this case; for another network the board is unplugged and plugged in again. All protection functions continue without Wi-Fi.
- After ten starts in a row that were shorter than 10 seconds the board starts in safe mode for 5 minutes: the output is off, and only Wi-Fi and updates run.

## First installation

The board has no USB connection to the ESP32. The first installation uses the six programming pads (GND, 3V3, EN, IO9, RX, TX) and a USB-to-serial adapter with 3.3 V signals.

1. The USB-C connections of the board are unplugged.
2. GND, 3V3, RX and TX are connected to the adapter. TX of the adapter goes to RX of the board and vice versa. The 3.3 V output of the adapter has to supply at least 500 mA.
3. IO9 is connected to GND, then EN is briefly connected to GND. The ESP32 now waits for the firmware.
4. `USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_factory.bin` is written to address 0x0, for example with `esptool --chip esp32c3 write-flash 0x0 USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_factory.bin` or on the page [web.esphome.io](https://web.esphome.io).
5. The connections are removed, and the board is plugged in.

The ready-made image contains no network data and no encryption key. It is intended only for the first setup:

1. After plugging in, the board opens the access point "USB-C Guard 240 Setup" without a password. The setup page opens after connecting, and the Wi-Fi network is selected there. This has to be done within 5 minutes.
2. Home Assistant finds the board through the ESPHome integration and sets the encryption key of the API.
3. As long as this image is installed, every device in the local network can install a different firmware while the output is off. The image should therefore be replaced soon with an own configuration (next section).

## Compiling the firmware

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder, and every value in it is replaced.
2. `usb-c-guard-240.yaml` is compiled with ESPHome 2026.12.2 or newer.
3. The output is switched off, and the firmware is installed as an OTA update. From then on, updates use the encryption key of the API.

ESPHome reports two warnings about GPIO18 and GPIO19 (USB-Serial-JTAG). They are expected, because these pins carry the I²C bus.

## After the measurement

The value `contact_heating` in `usb-c-guard-240_board.yaml` describes how much warmer the contacts are than the sensors next to them. It is set to 1.25, so that the contacts stay below 70 °C even if the connected device or power supply takes no heat from them. A measurement on the first built board is mandatory before this value is lowered. Expected are about 0.68.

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
- start of the fan at the lowest voltage of about 4.2 V,
- temperature of both plug connections against the estimate at several currents,
- accuracy of the voltage measurement near 0 V (limit "without voltage": 0.52 V),
- behaviour below 0 °C; operation is intended down to about -10 °C,
- free memory and the duration of an update at 80 MHz.

<a id="deutsch"></a>
<details>
<summary><b>Deutsche Fassung</b></summary>

<a name="firmware-für-usb-c-guard-240-v11" id="firmware-für-usb-c-guard-240-v11"></a>

# Firmware für USB-C Guard 240 V1.1.0

Dieser Ordner enthält die ESPHome-Konfiguration für den USB-C Guard 240, Fassung V1.1.0. Die Firmware schaltet die USB-C-Verbindung aus Home Assistant, misst Spannung, Strom und Leistung und schaltet bei Überstrom, Kurzschluss, Überspannung und Übertemperatur ab.

**Status:** Diese Fassung hat den Status Design. Die Konfiguration besteht die Prüfung `esphome config`, und das fertige Abbild wurde mit ESPHome 2026.12.2 gebaut. Die Schutzlogik wurde am Rechner simuliert. **Die Firmware wurde nicht auf echter Hardware getestet.** Alle Grenzwerte sind gerechnet und müssen an der ersten Platine geprüft werden (Abschnitt „Hinweise für die erste Platine“).

**Lizenz:** Eine aus diesen Dateien gebaute Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platine (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Zweck |
|---|---|
| `usb-c-guard-240_board.yaml` | Werte dieser Platine: Shunt, Grenzwerte, Temperaturmodell. Zu jedem Grenzwert steht die Begründung als Kommentar. |
| `usb-c-guard_common.yaml` | Gemeinsamer Teil aller USB-C-Guard-Platinen: Pins, Netzwerk, Bedienung, Anzeige |
| `components/usbc_guard/` | Eigene ESPHome-Komponente: Schutzlogik, INA237, Treiber-Pin |
| `usb-c-guard-240.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und Schlüssel aus `secrets.yaml` |
| `usb-c-guard-240_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml` mit Platzhaltern |
| `USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für das erste Aufspielen über die Programmierflächen |
| `USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbilder |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Abbildern enthalten ist |

## Schutz

Alle Funktionen laufen auf der Platine und brauchen weder WLAN noch Home Assistant.

| Funktion | Wert | Reaktion |
|---|---|---|
| Überstrom | über 5,15 A länger als 1 s | aus, Störung wird gespeichert |
| Kurzschluss, in Hardware | über 8 A in beiden Richtungen | aus, Störung wird gespeichert |
| Überspannung, in Hardware | über 52 V an der Buchse (INA237); 52,4 bis 56,0 V an beiden Seiten (Komparator) | aus, Störung wird gespeichert |
| Überspannung, über den ADC | über 53 V an einer Seite für 300 ms | aus, Störung wird gespeichert |
| Temperatur der Steckstelle (Schätzung aus Fühler und Strom) | Warnung ab 66 °C, aus bei 70 °C | aus, kehrt nach dem Abkühlen von selbst zurück |
| Messchip, in Hardware | Grenze sinkt mit dem Strom: 75 °C ohne Last, 40 °C bei 5,15 A | aus, Störung wird gespeichert |
| Fühler an den Steckverbindern, in Hardware | Grenze sinkt mit dem Strom: 72 °C ohne Last, 45 °C bei 5,15 A | aus, Störung wird gespeichert |
| Temperaturfühler defekt | Unterbrechung oder Kurzschluss | aus, bis der Fühler 10 s lang gültige Werte liefert |
| Einschaltprüfung | Kurzschluss beim Einschalten (schnelle Messung für 0,2 s); danach keine Spannung am Ausgang | aus, Störung wird gespeichert, kein zweiter Versuch |
| Messchip oder Fühler fehlt oder hat seine Einstellungen verloren | Prüfung jede Sekunde | aus, bis er wieder eingerichtet ist |
| Hauptschleife steht bei eingeschaltetem Ausgang still | etwa 3 s | Neustart durch einen Watchdog in Hardware, der Ausgang ist aus |
| Absturz des Programms | etwa eine halbe Sekunde (geschätzt) | das neu gestartete Programm schaltet den Ausgang ganz am Anfang aus; bis dahin gelten die Grenzen in Hardware |

Der Ausgang ist nach jedem Start, im Safe Mode und ohne 3,3-V-Versorgung aus. Er wird nur eingeschaltet, wenn genau eine Seite Spannung hat, die andere Seite stromlos ist, die Quelle höchstens 22 V liefert und die Grenzwerte im Messchip und in beiden Temperaturfühlern zurückgelesen wurden.

- **Gespeicherte Störung:** Der Ausgang bleibt aus, bis er in Home Assistant neu eingeschaltet oder die Platine neu eingesteckt wird. Ein Neustart ohne Ausstecken gibt die Störung nicht frei.
- **Schleifenschutz:** Nach mehr als drei Neustarts oder Schutzauslösungen mit jeweils weniger als 60 Sekunden Abstand bleibt der Ausgang 10 Minuten aus. Die Taste „Release loop protection“ beendet das früher.
- **Einschalten über 5 V:** Ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang können den Schalttransistor überlasten. Er kann danach dauerhaft leiten, und der Guard schaltet nicht mehr ab (gerechnet, nicht gemessen). Empfehlung: nur bei 5 V einschalten; dafür in der Board-Datei der Firmware `v_on_max: 6.0` eintragen, die Firmware neu erstellen und aufspielen.
- **Spannungssprung auf 28 V oder 48 V bei eingeschaltetem Ausgang:** Unter Last oder mit großen Kondensatoren am Ausgang kann er den Schalttransistor ebenso überlasten (gerechnet, nicht gemessen). Die Empfehlung oben verhindert das nicht, ein Netzteil mit höchstens 20 V schon.
- **Der Kurzschlussschutz hat Grenzen:** Die Quelle muss ihren Strom selbst begrenzen, wie es USB-PD-Quellen tun. An einer Quelle mit sehr großen Kondensatoren oder ohne Strombegrenzung kann der Schalter beschädigt werden und trennt dann möglicherweise nicht mehr. Bricht die Versorgung innerhalb von 0,5 s nach dem Einschalten zusammen, zählt das als Fehlversuch für den Schleifenschutz.
- **Nach einem Stromausfall** kehrt der Ausgang in den zuletzt gewünschten Zustand zurück, sobald alle Bedingungen erfüllt sind. Beim ersten Start ist er aus.

## Bedienung

- **Einschalten** ist bis zu einer Quellspannung von 22 V möglich. Nach dem Einschalten dürfen die Geräte bis zu 48 V aushandeln (EPR).
- **Dauerstrom:** Bis beide Steckverbinder an einer gebauten Platine gemessen sind, sind die Grenzen streng: Sie setzen voraus, dass das angeschlossene Gerät den Kontakten keine Wärme abnimmt. Nach der Rechnung sind mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A und bei 35 °C mindestens 3,9 A möglich, bei stehendem Lüfter und 25 °C grob geschätzt 2,4 A. Unter besseren Bedingungen ist mehr möglich, höchstens 5 A. Der Abschnitt [Nach der Messung](#nach-der-messung) beschreibt, wie die Grenze angehoben wird.
- **Lüfter:** Er läuft nach dem Start 10 Sekunden mit voller Drehzahl, danach immer mindestens mit der kleinsten Drehzahl (etwa 4,2 V), schneller ab etwa 2 A oder ab einer geschätzten Temperatur der Steckverbinder von 45 °C und mit voller Drehzahl ab 4 A oder 58 °C. Der NF-A4x10 5V läuft laut Hersteller ab 4 V an; mit allen Toleranzen beträgt die kleinste Spannung mindestens 4,0 V. Der Lüfter ist deshalb bei kleiner Last nur wenig leiser als bei voller Drehzahl. Fehlt das Drehzahlsignal bei eingeschaltetem Lüfter, erscheint „Fan fault“ in Home Assistant. Fehlt es auch bei voller Spannung, wird die Versorgung des Lüfters abgeschaltet; ein neuer Versuch folgt nach 10 Minuten bei ausgeschaltetem Ausgang und bei jedem Start. Das erkennt einen stehenden Lüfter, einen gebrochenen Draht und einen fehlenden Lüfter. Der Schutz verlässt sich nicht auf den Lüfter. Für einen Lüfter mit zwei Drähten wird `fan_tachometer` auf `"false"` gesetzt; sein Stillstand fällt dann nur durch die Temperatur auf.
- **Temperaturfühler:** je ein TMP112 neben beiden Steckverbindern. Antwortet einer davon nicht, schaltet der Ausgang innerhalb von 0,5 s ab.
- **Output** schaltet die Verbindung. Der Schalter zeigt nur dann „ein“, wenn die Verbindung wirklich besteht. Wartet der Ausgang oder liegt eine Störung an, nimmt die Taste „Output off“ den Wunsch zurück. Die Entitäten „State“ und „Message“ nennen den Grund.
- **Abschaltung wegen Temperatur:** Der Ausgang kehrt zurück, wenn die Steckstelle mit demselben Strom unter 64 °C bliebe. In einem warmen Raum kann das lange dauern. Aus- und Einschalten in Home Assistant erlaubt einen früheren Versuch, zum Beispiel mit kleinerer Last.
- **Updates** werden nur bei ausgeschaltetem Ausgang angenommen, weil der Schutz während der Übertragung nicht läuft. Der Ausgang wird vorher in Home Assistant ausgeschaltet; sonst endet das Update mit einer Zeitüberschreitung. Beim Hochladen über die Einrichtungsseite schaltet der Ausgang von selbst aus. Ein Neustart unterbricht die Verbindung.
- **Status-LED:** leuchtet = ein, langsames Pulsieren = wartet, kurzer Blitz jede Sekunde = Störung, dunkel = aus. Die Helligkeit ist von 0 bis 100 % einstellbar, 0 schaltet die LED ab.

## WLAN

- Ohne bekanntes Netz öffnet die Platine nach 90 Sekunden den Zugangspunkt „USB-C Guard 240 Setup“. Ohne gespeicherte Netzwerkdaten öffnet er sich sofort.
- **Besteht 5 Minuten nach dem Einstecken keine Verbindung, wird das WLAN ganz abgeschaltet, auch der Zugangspunkt.** Das verringert die Wärme neben dem Stecker. Beim nächsten Einstecken ist das WLAN wieder da. Nach einer erfolgreichen Verbindung bleibt es bis zum nächsten Start an und sucht nach einem Abriss weiter. Der Zugangspunkt öffnet sich dann nicht wieder; für ein anderes Netz wird die Platine aus- und wieder eingesteckt. Alle Schutzfunktionen laufen ohne WLAN weiter.
- Nach zehn Starts in Folge unter 10 Sekunden startet die Platine für 5 Minuten im Safe Mode: Der Ausgang ist aus, nur WLAN und Updates laufen.

## Erstes Aufspielen

Die Platine hat keine USB-Verbindung zum ESP32. Das erste Aufspielen läuft über die sechs Programmierflächen (GND, 3V3, EN, IO9, RX, TX) und einen USB-Seriell-Adapter mit 3,3-V-Signalen.

1. Die USB-C-Verbindungen der Platine werden getrennt.
2. GND, 3V3, RX und TX werden mit dem Adapter verbunden. TX des Adapters geht an RX der Platine und umgekehrt. Der 3,3-V-Ausgang des Adapters muss mindestens 500 mA liefern.
3. IO9 wird mit GND verbunden, danach EN kurz mit GND. Der ESP32 wartet jetzt auf die Firmware.
4. `USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_factory.bin` wird an die Adresse 0x0 geschrieben, zum Beispiel mit `esptool --chip esp32c3 write-flash 0x0 USB-C-Guard-240_V1.1.0_ESPHome-2026.12.2_factory.bin` oder auf der Seite [web.esphome.io](https://web.esphome.io).
5. Die Verbindungen werden entfernt, und die Platine wird eingesteckt.

Das fertige Abbild enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht:

1. Nach dem Einstecken öffnet die Platine den Zugangspunkt „USB-C Guard 240 Setup“ ohne Passwort. Nach dem Verbinden öffnet sich die Einrichtungsseite, dort wird das WLAN ausgewählt. Das muss innerhalb von 5 Minuten geschehen.
2. Home Assistant findet die Platine über die ESPHome-Integration und setzt den Schlüssel der API.
3. Solange dieses Abbild installiert ist, kann jedes Gerät im lokalen Netz bei ausgeschaltetem Ausgang eine andere Firmware aufspielen. Das Abbild sollte deshalb bald durch eine eigene Konfiguration ersetzt werden (nächster Abschnitt).

## Firmware bauen

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert, und jeder Wert darin wird ersetzt.
2. `usb-c-guard-240.yaml` wird mit ESPHome 2026.12.2 oder neuer gebaut.
3. Der Ausgang wird ausgeschaltet und die Firmware als OTA-Update aufgespielt. Ab dann verwenden Updates den Schlüssel der API.

ESPHome meldet zwei Warnungen zu GPIO18 und GPIO19 (USB-Serial-JTAG). Sie sind erwartet, weil diese Pins den I²C-Bus tragen.

## Nach der Messung

Der Wert `contact_heating` in `usb-c-guard-240_board.yaml` beschreibt, wie viel wärmer die Kontakte sind als die Fühler daneben. Er steht auf 1.25, damit die Kontakte auch dann unter 70 °C bleiben, wenn das angeschlossene Gerät oder Netzteil ihnen keine Wärme abnimmt. Eine Messung am ersten Aufbau ist Pflicht, bevor dieser Wert gesenkt wird. Erwartet werden etwa 0.68.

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
- der Anlauf des Lüfters bei der kleinsten Spannung von etwa 4,2 V,
- die Temperatur beider Steckstellen gegen die Schätzung bei mehreren Strömen,
- die Genauigkeit der Spannungsmessung nahe 0 V (Grenze „stromlos“: 0,52 V),
- das Verhalten unter 0 °C; vorgesehen ist der Betrieb bis etwa -10 °C,
- der freie Speicher und die Dauer eines Updates bei 80 MHz.

</details>
