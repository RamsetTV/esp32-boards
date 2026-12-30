<a name="firmware-for-usb-c-smart-plug-60-v12" id="firmware-for-usb-c-smart-plug-60-v12"></a>

# Firmware for USB-C Smart Plug 60 V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for the USB-C Smart Plug 60, revision V1.2.0. **Firmware 1.1.1:** as delivered the output switches on only at 5 V. **Firmware 1.1.0:** the output no longer switches on and off without end when a connector becomes too warm. The other protection functions are unchanged. The firmware switches the USB-C connection from Home Assistant, measures voltage, current and power, and switches off on overcurrent, short circuit, overvoltage and overtemperature.

**Status:** this revision has the status design. The configuration passes the check `esphome config`, and the ready-made image was compiled with ESPHome 2026.12.2. The protection logic was simulated on a computer. **The firmware has not been tested on real hardware.** All limits are calculated and have to be checked on the first board (section "Notes for the first board").

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the board (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `usb-c-smart-plug-60_board.yaml` | Values of this board: shunt, limits, temperature model. Each limit has its reason as a comment. |
| `usb-c-smart-plug_common.yaml` | Common part of all USB-C Smart Plug boards: pins, network, operation, display |
| `components/usbc_smart_plug/` | Own ESPHome component: protection logic, INA237, driver pin |
| `usb-c-smart-plug-60.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `usb-c-smart-plug-60_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through the programming pads |
| `USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |

## Protection

All functions run on the board and do not need Wi-Fi or Home Assistant.

| Function | Value | Reaction |
|---|---|---|
| Overcurrent | above 3.2 A for longer than 1 s | off, fault is stored |
| Short circuit, in hardware | above 6.5 A in both directions | off, fault is stored |
| Overvoltage, in hardware | above 22.5 V at the receptacle (INA237); 22.4 to 24.3 V at both sides (comparator) | off, fault is stored |
| Overvoltage, by the ADC | above 23.0 V at one side for 300 ms | off, fault is stored |
| Plug temperature (estimate from sensor and current) | warning from 66 °C, off at 70 °C | off, returns by itself after cooling down; after the third switch-off of this kind, each less than 2 hours after the one before, the fault is stored |
| Measuring chip, in hardware | limit falls with the current: 73 °C without load, 48 °C at 3.2 A | off, fault is stored |
| Temperature sensor defective | open or short | the chip temperature of the measuring chip takes over |
| Switch-on check | short circuit while switching on (fast measurement for 0.2 s); no voltage at the output afterwards | off, fault is stored, no second attempt |
| Measuring chip missing or settings lost | checked every second | off until the chip is set up again |
| Main loop stands still while the output is on | about 3 s | reset by a watchdog in hardware, the output is off |
| Crash of the program | about half a second (estimate) | the restarted program switches the output off at its very beginning; until then the limits in hardware apply |

The output is off after every start, in safe mode and without the 3.3 V supply. It is switched on only if exactly one side carries voltage, the other side is without voltage, the source voltage is at most 22 V, and the limits in the measuring chip were read back.

- **Stored fault:** the output stays off until it is switched on again in Home Assistant or the board is unplugged and plugged in again. A restart without unplugging does not release the fault.
- **Loop protection:** after more than three restarts or protection events with less than 60 seconds between them the output stays off for 10 minutes. The button "Release loop protection" ends this earlier.
- **Switching on above 5 V:** a short circuit, an overload or large capacitors at the output can overload the switching transistor. It can then conduct permanently, and the Smart Plug no longer switches off (calculated, not measured). As delivered, the output therefore switches on only at 5 V (firmware 1.1.1). The setting "Switch on only at 5 V" can be turned off; the risk described here then applies.
- **Short circuit protection has limits:** the source has to limit its current itself, as USB PD sources do. At a source with very large capacitors or without current limit, the switch can be damaged and may then no longer disconnect. If the supply breaks down within 0.5 s after switching on, this counts as a failed attempt for the loop protection.
- **After a power failure** the output returns to the last requested state as soon as all conditions are met. At the first start it is off.

## Operation

- **Switching on** is possible up to a source voltage of 22 V.
- **Setting "Switch on only at 5 V":** on as delivered. After an update from firmware 1.1.0 it stays off if it was off; it then has to be turned on once. "Switch-on protection" shows its state in plain words.
  - Off: the output can be switched on again at any time. A power supply that has kept a higher voltage after switching off passes it on at once, and a short circuit, an overload or large capacitors at the output meet this higher voltage. **Risk:** the switching transistor can be destroyed and then no longer disconnect (calculated).
  - On: the output switches on only while the source supplies 5 V, so an existing short circuit meets 5 V. If the power supply has kept a higher voltage, the board has to be unplugged and plugged in again before switching on; Home Assistant alone cannot switch it on then.
- **Continuous current:** 2.5 A calculated for a board lying free at up to 25 °C; 3 A are possible for a limited time. In an enclosure and in a warm room the output switches off earlier.
- **Output** switches the connection. It shows "on" only while the switch really conducts. If the output is waiting or in a fault, the button "Output off" withdraws the request. The entities "State" and "Message" give the reason.
- **Switch-off by temperature:** the output returns when the plug would stay below 64 °C with the same current. In a warm room this can take long. Switching off and on again in Home Assistant allows an earlier attempt, for example with a smaller load.
- **Updates** are only accepted while the output is off, because the protection does not run during the transfer. The output is switched off first in Home Assistant; otherwise the update ends with a timeout. An upload on the setup page switches the output off by itself. A restart interrupts the connection.
- **Status LED:** lit = on, slow pulsing = waiting, short flash every second = fault, dark = off. The brightness is adjustable from 0 to 100 %, and 0 switches the LED off.

## Wi-Fi

- Without a known network the board opens the access point "USB-C Smart Plug 60 Setup" after 90 seconds. Without stored network data the access point opens immediately.
- **If there was no connection within 5 minutes after plugging in, Wi-Fi is switched off completely, including the access point.** This lowers the heat next to the plug. Wi-Fi returns the next time the board is plugged in. Once connected, Wi-Fi stays on until the next start and searches again after a loss. The access point does not open again in this case; for another network the board is unplugged and plugged in again. All protection functions continue without Wi-Fi.
- After ten starts in a row that were shorter than 10 seconds the board starts in safe mode for 5 minutes: the output is off, and only Wi-Fi and updates run.

## First installation

The board has no USB connection to the ESP32. The first installation uses the six programming pads (GND, 3V3, EN, IO9, RX, TX) and a USB-to-serial adapter with 3.3 V signals.

1. The USB-C connections of the board are unplugged.
2. GND, 3V3, RX and TX are connected to the adapter. TX of the adapter goes to RX of the board and vice versa. The 3.3 V output of the adapter has to supply at least 500 mA.
3. IO9 is connected to GND, then EN is briefly connected to GND. The ESP32 now waits for the firmware.
4. `USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_factory.bin` is written to address 0x0, for example with `esptool --chip esp32c3 write-flash 0x0 USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_factory.bin` or on the page [web.esphome.io](https://web.esphome.io).
5. The connections are removed, and the board is plugged in.

The ready-made image contains no network data and no encryption key. It is intended only for the first setup:

1. After plugging in, the board opens the access point "USB-C Smart Plug 60 Setup" without a password. The setup page opens after connecting, and the Wi-Fi network is selected there. This has to be done within 5 minutes.
2. Home Assistant finds the board through the ESPHome integration and sets the encryption key of the API.
3. As long as this image is installed, every device in the local network can install a different firmware while the output is off. The image should therefore be replaced soon with an own configuration (next section).

## Compiling the firmware

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder, and every value in it is replaced.
2. `usb-c-smart-plug-60.yaml` is compiled with ESPHome 2026.12.2 or newer.
3. The output is switched off, and the firmware is installed as an OTA update. From then on, updates use the encryption key of the API.

ESPHome reports two warnings about GPIO18 and GPIO19 (USB-Serial-JTAG). They are expected, because these pins carry the I²C bus.

## Notes for the first board

The first run should use a laboratory power supply with current limit. The following points have to be measured:

- time from the trip line to the driver pin,
- behaviour of the output when the program stands still (about 3 s) and after a crash,
- switch-off at 3.2 A after 1 s and at 6.5 A in hardware, and the overvoltage switch-off,
- temperature of both plug connections against the estimate at several currents,
- accuracy of the voltage measurement near 0 V (limit "without voltage": 0.55 V),
- behaviour below 0 °C: the temperature sensor is then outside its measuring range, and the temperature of the measuring chip takes over; operation is intended down to about -10 °C,
- free memory and the duration of an update at 80 MHz.

<a id="deutsch"></a>
<details>
<summary><b>Deutsche Fassung</b></summary>

<a name="firmware-für-usb-c-smart-plug-60-v12" id="firmware-für-usb-c-smart-plug-60-v12"></a>

# Firmware für USB-C Smart Plug 60 V1.2.0

Dieser Ordner enthält die ESPHome-Konfiguration für den USB-C Smart Plug 60, Fassung V1.2.0. **Firmware 1.1.1:** Im Lieferzustand schaltet der Ausgang nur bei 5 V ein. **Firmware 1.1.0:** Der Ausgang schaltet nicht mehr endlos aus und ein, wenn eine Steckstelle zu warm wird. Die übrigen Schutzfunktionen sind unverändert. Die Firmware schaltet die USB-C-Verbindung aus Home Assistant, misst Spannung, Strom und Leistung und schaltet bei Überstrom, Kurzschluss, Überspannung und Übertemperatur ab.

**Status:** Diese Fassung hat den Status Design. Die Konfiguration besteht die Prüfung `esphome config`, und das fertige Abbild wurde mit ESPHome 2026.12.2 gebaut. Die Schutzlogik wurde am Rechner simuliert. **Die Firmware wurde nicht auf echter Hardware getestet.** Alle Grenzwerte sind gerechnet und müssen an der ersten Platine geprüft werden (Abschnitt „Hinweise für die erste Platine“).

**Lizenz:** Eine aus diesen Dateien gebaute Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platine (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Zweck |
|---|---|
| `usb-c-smart-plug-60_board.yaml` | Werte dieser Platine: Shunt, Grenzwerte, Temperaturmodell. Zu jedem Grenzwert steht die Begründung als Kommentar. |
| `usb-c-smart-plug_common.yaml` | Gemeinsamer Teil aller USB-C-Smart-Plug-Platinen: Pins, Netzwerk, Bedienung, Anzeige |
| `components/usbc_smart_plug/` | Eigene ESPHome-Komponente: Schutzlogik, INA237, Treiber-Pin |
| `usb-c-smart-plug-60.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und Schlüssel aus `secrets.yaml` |
| `usb-c-smart-plug-60_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml` mit Platzhaltern |
| `USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für das erste Aufspielen über die Programmierflächen |
| `USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbilder |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Abbildern enthalten ist |

## Schutz

Alle Funktionen laufen auf der Platine und brauchen weder WLAN noch Home Assistant.

| Funktion | Wert | Reaktion |
|---|---|---|
| Überstrom | über 3,2 A länger als 1 s | aus, Störung wird gespeichert |
| Kurzschluss, in Hardware | über 6,5 A in beiden Richtungen | aus, Störung wird gespeichert |
| Überspannung, in Hardware | über 22,5 V an der Buchse (INA237); 22,4 bis 24,3 V an beiden Seiten (Komparator) | aus, Störung wird gespeichert |
| Überspannung, über den ADC | über 23,0 V an einer Seite für 300 ms | aus, Störung wird gespeichert |
| Temperatur der Steckstelle (Schätzung aus Fühler und Strom) | Warnung ab 66 °C, aus bei 70 °C | aus, kehrt nach dem Abkühlen von selbst zurück; nach der dritten Abschaltung dieser Art, jeweils weniger als 2 Stunden nach der vorigen, wird die Störung gespeichert |
| Messchip, in Hardware | Grenze sinkt mit dem Strom: 73 °C ohne Last, 48 °C bei 3,2 A | aus, Störung wird gespeichert |
| Temperaturfühler defekt | Unterbrechung oder Kurzschluss | die Chiptemperatur des Messchips übernimmt |
| Einschaltprüfung | Kurzschluss beim Einschalten (schnelle Messung für 0,2 s); danach keine Spannung am Ausgang | aus, Störung wird gespeichert, kein zweiter Versuch |
| Messchip fehlt oder hat seine Einstellungen verloren | Prüfung jede Sekunde | aus, bis der Messchip wieder eingerichtet ist |
| Hauptschleife steht bei eingeschaltetem Ausgang still | etwa 3 s | Neustart durch einen Watchdog in Hardware, der Ausgang ist aus |
| Absturz des Programms | etwa eine halbe Sekunde (geschätzt) | das neu gestartete Programm schaltet den Ausgang ganz am Anfang aus; bis dahin gelten die Grenzen in Hardware |

Der Ausgang ist nach jedem Start, im Safe Mode und ohne 3,3-V-Versorgung aus. Er wird nur eingeschaltet, wenn genau eine Seite Spannung hat, die andere Seite stromlos ist, die Quelle höchstens 22 V liefert und die Grenzwerte im Messchip zurückgelesen wurden.

- **Gespeicherte Störung:** Der Ausgang bleibt aus, bis er in Home Assistant neu eingeschaltet oder die Platine neu eingesteckt wird. Ein Neustart ohne Ausstecken gibt die Störung nicht frei.
- **Schleifenschutz:** Nach mehr als drei Neustarts oder Schutzauslösungen mit jeweils weniger als 60 Sekunden Abstand bleibt der Ausgang 10 Minuten aus. Die Taste „Release loop protection“ beendet das früher.
- **Einschalten über 5 V:** Ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang können den Schalttransistor überlasten. Er kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb nur bei 5 V ein (Firmware 1.1.1). Die Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten) lässt sich ausschalten, dann gilt das hier beschriebene Risiko.
- **Der Kurzschlussschutz hat Grenzen:** Die Quelle muss ihren Strom selbst begrenzen, wie es USB-PD-Quellen tun. An einer Quelle mit sehr großen Kondensatoren oder ohne Strombegrenzung kann der Schalter beschädigt werden und trennt dann möglicherweise nicht mehr. Bricht die Versorgung innerhalb von 0,5 s nach dem Einschalten zusammen, zählt das als Fehlversuch für den Schleifenschutz.
- **Nach einem Stromausfall** kehrt der Ausgang in den zuletzt gewünschten Zustand zurück, sobald alle Bedingungen erfüllt sind. Beim ersten Start ist er aus.

## Bedienung

- **Einschalten** ist bis zu einer Quellspannung von 22 V möglich.
- **Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten):** im Lieferzustand an. Nach einem Update von Firmware 1.1.0 bleibt sie aus, wenn sie aus war; sie ist dann einmal einzuschalten. „Switch-on protection“ zeigt ihren Zustand im Klartext.
  - Aus: Der Ausgang lässt sich jederzeit wieder einschalten. Ein Netzteil, das nach dem Ausschalten auf einer höheren Spannung geblieben ist, gibt diese sofort weiter, und ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang treffen auf diese höhere Spannung. **Risiko:** Der Schalttransistor kann zerstört werden und trennt dann nicht mehr (gerechnet).
  - An: Der Ausgang schaltet nur ein, solange die Quelle 5 V liefert; ein bestehender Kurzschluss trifft dann auf 5 V. Ist das Netzteil auf einer höheren Spannung geblieben, muss die Platine vor dem Einschalten aus- und wieder eingesteckt werden; aus Home Assistant allein lässt sie sich dann nicht einschalten.
- **Dauerstrom:** 2,5 A, gerechnet für eine frei liegende Platine bis 25 °C; 3 A sind zeitweise möglich. Im Gehäuse und in einem warmen Raum schaltet der Ausgang früher ab.
- **Output** schaltet die Verbindung. Der Schalter zeigt nur dann „ein“, wenn die Verbindung wirklich besteht. Wartet der Ausgang oder liegt eine Störung an, nimmt die Taste „Output off“ den Wunsch zurück. Die Entitäten „State“ und „Message“ nennen den Grund.
- **Abschaltung wegen Temperatur:** Der Ausgang kehrt zurück, wenn die Steckstelle mit demselben Strom unter 64 °C bliebe. In einem warmen Raum kann das lange dauern. Aus- und Einschalten in Home Assistant erlaubt einen früheren Versuch, zum Beispiel mit kleinerer Last.
- **Updates** werden nur bei ausgeschaltetem Ausgang angenommen, weil der Schutz während der Übertragung nicht läuft. Der Ausgang wird vorher in Home Assistant ausgeschaltet; sonst endet das Update mit einer Zeitüberschreitung. Beim Hochladen über die Einrichtungsseite schaltet der Ausgang von selbst aus. Ein Neustart unterbricht die Verbindung.
- **Status-LED:** leuchtet = ein, langsames Pulsieren = wartet, kurzer Blitz jede Sekunde = Störung, dunkel = aus. Die Helligkeit ist von 0 bis 100 % einstellbar, 0 schaltet die LED ab.

## WLAN

- Ohne bekanntes Netz öffnet die Platine nach 90 Sekunden den Zugangspunkt „USB-C Smart Plug 60 Setup“. Ohne gespeicherte Netzwerkdaten öffnet er sich sofort.
- **Besteht 5 Minuten nach dem Einstecken keine Verbindung, wird das WLAN ganz abgeschaltet, auch der Zugangspunkt.** Das verringert die Wärme neben dem Stecker. Beim nächsten Einstecken ist das WLAN wieder da. Nach einer erfolgreichen Verbindung bleibt es bis zum nächsten Start an und sucht nach einem Abriss weiter. Der Zugangspunkt öffnet sich dann nicht wieder; für ein anderes Netz wird die Platine aus- und wieder eingesteckt. Alle Schutzfunktionen laufen ohne WLAN weiter.
- Nach zehn Starts in Folge unter 10 Sekunden startet die Platine für 5 Minuten im Safe Mode: Der Ausgang ist aus, nur WLAN und Updates laufen.

## Erstes Aufspielen

Die Platine hat keine USB-Verbindung zum ESP32. Das erste Aufspielen läuft über die sechs Programmierflächen (GND, 3V3, EN, IO9, RX, TX) und einen USB-Seriell-Adapter mit 3,3-V-Signalen.

1. Die USB-C-Verbindungen der Platine werden getrennt.
2. GND, 3V3, RX und TX werden mit dem Adapter verbunden. TX des Adapters geht an RX der Platine und umgekehrt. Der 3,3-V-Ausgang des Adapters muss mindestens 500 mA liefern.
3. IO9 wird mit GND verbunden, danach EN kurz mit GND. Der ESP32 wartet jetzt auf die Firmware.
4. `USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_factory.bin` wird an die Adresse 0x0 geschrieben, zum Beispiel mit `esptool --chip esp32c3 write-flash 0x0 USB-C-Smart-Plug-60_V1.2.0_ESPHome-2026.12.2_factory.bin` oder auf der Seite [web.esphome.io](https://web.esphome.io).
5. Die Verbindungen werden entfernt, und die Platine wird eingesteckt.

Das fertige Abbild enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht:

1. Nach dem Einstecken öffnet die Platine den Zugangspunkt „USB-C Smart Plug 60 Setup“ ohne Passwort. Nach dem Verbinden öffnet sich die Einrichtungsseite, dort wird das WLAN ausgewählt. Das muss innerhalb von 5 Minuten geschehen.
2. Home Assistant findet die Platine über die ESPHome-Integration und setzt den Schlüssel der API.
3. Solange dieses Abbild installiert ist, kann jedes Gerät im lokalen Netz bei ausgeschaltetem Ausgang eine andere Firmware aufspielen. Das Abbild sollte deshalb bald durch eine eigene Konfiguration ersetzt werden (nächster Abschnitt).

## Firmware bauen

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert, und jeder Wert darin wird ersetzt.
2. `usb-c-smart-plug-60.yaml` wird mit ESPHome 2026.12.2 oder neuer gebaut.
3. Der Ausgang wird ausgeschaltet und die Firmware als OTA-Update aufgespielt. Ab dann verwenden Updates den Schlüssel der API.

ESPHome meldet zwei Warnungen zu GPIO18 und GPIO19 (USB-Serial-JTAG). Sie sind erwartet, weil diese Pins den I²C-Bus tragen.

## Hinweise für die erste Platine

Der erste Lauf sollte an einem Labornetzteil mit Strombegrenzung stattfinden. Zu messen sind:

- die Zeit von der Abschaltleitung bis zum Treiber-Pin,
- das Verhalten des Ausgangs bei stehendem Programm (etwa 3 s) und nach einem Absturz,
- die Abschaltung bei 3,2 A nach 1 s und bei 6,5 A in Hardware, und die Abschaltung bei Überspannung,
- die Temperatur beider Steckstellen gegen die Schätzung bei mehreren Strömen,
- die Genauigkeit der Spannungsmessung nahe 0 V (Grenze „stromlos“: 0,55 V),
- das Verhalten unter 0 °C: Der Temperaturfühler liegt dann außerhalb seines Messbereichs, und die Temperatur des Messchips übernimmt; vorgesehen ist der Betrieb bis etwa -10 °C,
- der freie Speicher und die Dauer eines Updates bei 80 MHz.

</details>
