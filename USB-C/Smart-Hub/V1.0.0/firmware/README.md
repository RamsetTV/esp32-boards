<a name="firmware-for-the-smart-hub-v10" id="firmware-for-the-smart-hub-v10"></a>

# Firmware for the Smart Hub V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for the Smart Hub, revision V1.0.0. The firmware switches the four USB-C ports from Home Assistant, measures voltage, current and power of every port, distributes the power of the USB-C power supply, controls the fan and reduces the ports if the board gets too warm or the fan fails.

**Status:** this revision has the status design. The configuration passes the check `esphome config`, and the ready-made image was compiled with ESPHome 2026.12.2. The control and protection logic was simulated on a computer. **The firmware has not been tested on real hardware.** All limits are calculated and have to be checked on the first board (section "Notes for the first board").

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the board (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `smart-hub_board.yaml` | Configuration of the board: pins, limits, entities. Each limit has its reason as a comment. |
| `components/smart_hub/` | Own ESPHome component: control and protection logic, access to the devices on the board |
| `smart-hub.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `smart-hub_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `Smart-Hub_V1.0.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through the receptacle PROG |
| `Smart-Hub_V1.0.0_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |

## Current per port

| State | Announced to the device | Limit by the firmware |
|---|---|---|
| Normal operation with fan | 3 A | 2.3 A as a mean value of 10 s |
| Mean value above 2.3 A, or temperature level 1 | 1.5 A | limiter of the port at about 1.7 A |
| First seconds after a start, until the fan test is passed | USB default current | 0.9 A |
| Fan failed or missing, or temperature level 2 | USB default current | 0.9 A per port, 2.2 A for all ports together |
| Temperature level 3, or temperature sensor defective | off | off |

The firmware releases 2.3 A per port with fan (calculated). The release requires the fan and the enclosure to reach the calculated air flow (about 27 W/m²K), at up to 45 °C air temperature in the enclosure. With less cooling, or if the sensors read too high, temperature level 1 is reached earlier and the ports are reduced to 1.5 A. Higher currents are not released.

The current per port and the temperature levels are set under `substitutions` in `smart-hub.yaml`: `port_current` (preset 2.3 A) and `temperature_level_1` to `temperature_level_3` (one value per sensor). A current above 2.3 A is only accepted together with `temperatures_measured: "true"`. This entry is only made after a temperature measurement on the built board at the higher current and a separate release; heatsinks alone are not sufficient. The preset temperature levels belong to 2.3 A; for a higher current they have to be set again from the measurement.

## Protection

All functions run on the board and do not need Wi-Fi or Home Assistant.

| Event | Reaction |
|---|---|
| Fan already at a standstill when the board starts, or no fan | After every start the fan is switched on for a test. Until its speed was seen, no port announces more than the USB default current. Without a speed signal this limit stays, and an alarm is reported after about 7 s. |
| Speed of the fan below 30 % for 2 s (5 s after the start of the fan) | All ports change to the USB default current. A port that still draws more than 1 A after 3 s is switched off. In the simulation every port was below 1 A within 6 s after the failure; the thermal calculation allows 10 to 15 s at full load. |
| Operation without fan, all ports together above 2.2 A for 5 s | The port with the last rank is switched off until the fan runs again or the port is switched off and on. |
| Overcurrent or short circuit at a port | Off after 0.1 to 0.2 s, new attempt after 5 s. After three faults within 60 s the port is locked until it is switched off and on again. |
| Power supply too weak | A current is only announced if the power supply can deliver it. The ports with rank 1 get power first. If the measured input current is too high, the port with the last rank is reduced. |
| Overvoltage on a 5 V rail (above 5.35 V at the converters for ports 2 and 4; at ports 1 and 3 above 5.6 V, measured at the port) | Everything off and locked. The lock survives a restart by the firmware and ends with "Reset faults", with the button RESET or when the supply is unplugged. |
| Failure of a converter | The two ports of this converter pair go off. One new attempt after 30 s, then locked. |
| One of the five temperature sensors (converters A to D, data hub) open or shorted | Everything off |
| Measuring device, port expander or PD controller does not answer | Everything off after 0.5 s (PD controller: 3 s) |
| Input switch of the converters for ports 2 or 4 defective | Found by a self-test at the start, everything stays off. The test is left out if a 5 V rail is still charged above 1 V, for example when the power supply was unplugged for less than about one minute |

**Limits of the protection:** the detection of a failed fan only works while the firmware runs. Without the firmware, only the hardware protects: the current limiters of the ports, the input switches and a temperature switch-off at about 100 °C at each converter. The self-test cannot check the input switches of the converters for ports 1 and 3, because the board does not measure their rails directly. If a temperature sensor at a converter is open, the hardware switch-off of this converter does not act; the firmware detects this and switches everything off.

- **Restart of the ESP32 by the firmware:** the ports stay on. After an unexpected restart all ports announce only the USB default current for 30 s.
- **Update:** before the transfer starts, all ports change to the USB default current and the fan is switched on. A port that still draws more than 1 A is switched off. During the transfer the protection functions of the firmware do not run.
- **Safe mode:** after ten starts in a row that were shorter than 10 s, the board starts in safe mode for 5 minutes. All ports are off, and only Wi-Fi and updates run.
- **Download mode:** while the ESP32 waits for a firmware (button BOOT at the start), the ports can stay on. The fan runs, because a pull-up resistor switches it on without firmware, but its speed and the temperatures are not monitored. All devices should be unplugged before.
- **After a power failure** every port returns to the last requested state. At the first start all ports are off.

## Operation

| Entity | Function |
|---|---|
| Port 1 to 4 | Switches the port on and off. The switch shows the request; "Port n state" shows what the port really does. |
| Port n highest current | 3 A, 1.5 A or USB default current |
| Port n rank | Order in which the ports get power if the supply is too weak |
| Power limit | Highest power of all ports together, 10 to 65 W |
| Port n data, Computer | USB connection, read from the data hub |
| Reset faults | Releases locked ports and converters |
| Fan failed | Alarm: the fan stands still or is missing |
| Fan removed | Deletes the stored information that a fan was present. The limit without fan stays. |

- **Port off:** the supply voltage and the USB 3 lines are switched off. The USB 2.0 lines are not switched. A device with its own power supply can therefore stay connected through USB 2.0.
- **Button BOOT:** pressed briefly, it switches the status LEDs on or off. Pressed for 3 s, it switches all ports off.
- **Button RESET:** restarts the ESP32. All ports are off for a few seconds.
- **LEDs:** white = ready, green = device connected, yellow = reduced or not enough power, red = fault, blinking blue = waiting for the power supply, blinking red = too hot, blinking red and the colour of the port in turn = fan alarm. The brightness is adjustable from 0 to 30 % (default 3 %).

## Fan

Three-wire fan 60 × 60 × 15 mm for 5 V at the pin header J4 (ground, +5 V, speed). The values `fan_rpm_min`, `fan_rpm_max` and `fan_pulses` are set for the Noctua NF-A6x15 5V (3500 rpm). Two pulses per revolution are assumed. Without a fan, or with a fan without speed signal, the ports stay at the USB default current.

A fan whose speed was seen once stays stored in the flash memory. If it does not turn at a later start, the message names a failed fan instead of a missing one.

The fan starts at 0.7 A at one port or at 50 °C at one of the sensors, and it always runs at full speed. It stops 2 minutes after the reason has ended.

## First installation

1. The power supply, the computer and all devices are unplugged.
2. The receptacle PROG is connected to a computer.
3. The button BOOT is held, the button RESET is pressed briefly, then BOOT is released. The ESP32 now waits for the firmware.
4. `Smart-Hub_V1.0.0_ESPHome-2026.12.2_factory.bin` is written to address 0x0, for example with `esptool --chip esp32c6 write-flash 0x0 Smart-Hub_V1.0.0_ESPHome-2026.12.2_factory.bin` or on the page [web.esphome.io](https://web.esphome.io).
5. PROG is disconnected, and the power supply is connected to PD IN.

The ready-made image contains no network data and no encryption key. It is intended only for the first setup:

1. The board opens the access point "Smart Hub Setup" without a password. The setup page opens after connecting, and the Wi-Fi network is selected there.
2. Home Assistant finds the board through the ESPHome integration and sets the encryption key of the API.
3. As long as this image is installed, every device in the local network can install a different firmware. The image should therefore be replaced soon with an own configuration (next section).

## Compiling the firmware

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder, and every value in it is replaced.
2. `smart-hub.yaml` is compiled with ESPHome 2026.12.2 or newer.
3. The firmware is installed as an OTA update. From then on, updates use the encryption key of the API.

For the power-only assembly variant without the data hub, `data: "false"` is entered under `substitutions` in `smart-hub.yaml`.

ESPHome reports four warnings about the strapping pins GPIO4, GPIO5, GPIO8 and GPIO9. They are expected.

## Notes for the first board

The first run should use a laboratory power supply with current limit. The following points have to be checked:

- temperatures at LED1, U102, J1, Y1 and U4 and the values of the five sensors with 4 × 2.3 A over 30 minutes, before a higher current is released,
- time from stopping the fan until the ports are reduced,
- speed signal of the fan, also with interference from the converters,
- port expanders during a restart: no output may switch briefly,
- signals "converter in order" without input voltage,
- accuracy of the current measurement (calculated error from the wiring up to 1.1 % per connection at the ports, 2.4 % at the input),
- SMBus address of the data hub (0x0B or 0x16) and the meaning of the status registers,
- efficiency and own consumption, for the power calculation (assumed: 92 %, 2 W),
- behaviour of real devices when the announcement changes from 3 A to a lower value,
- free memory and Wi-Fi reception under load.

<a name="deutsch" id="deutsch"></a>
<details>
<summary><b>Deutsche Fassung</b></summary>

<a name="firmware-für-den-smart-hub-v10" id="firmware-für-den-smart-hub-v10"></a>

# Firmware für den Smart Hub V1.0.0

Dieser Ordner enthält die ESPHome-Konfiguration für den Smart Hub, Fassung V1.0.0. Die Firmware schaltet die vier USB-C-Ports aus Home Assistant, misst Spannung, Strom und Leistung jedes Ports, verteilt die Leistung des USB-C-Netzteils, steuert den Lüfter und drosselt die Ports, wenn die Platine zu warm wird oder der Lüfter ausfällt.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration besteht die Prüfung `esphome config`, und das fertige Abbild wurde mit ESPHome 2026.12.2 gebaut. Die Regel- und Schutzlogik wurde am Rechner simuliert. **Die Firmware wurde nicht auf echter Hardware getestet.** Alle Grenzwerte sind gerechnet und müssen an der ersten Platine geprüft werden (Abschnitt „Hinweise für die erste Platine“).

**Lizenz:** Eine aus diesen Dateien gebaute Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platine (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Zweck |
|---|---|
| `smart-hub_board.yaml` | Konfiguration der Platine: Pins, Grenzwerte, Entitäten. Zu jedem Grenzwert steht der Grund als Kommentar. |
| `components/smart_hub/` | Eigene ESPHome-Komponente: Regel- und Schutzlogik, Zugriff auf die Bausteine der Platine |
| `smart-hub.yaml` | Eigene Konfiguration: ergänzt die Netzdaten und Schlüssel aus `secrets.yaml` |
| `smart-hub_neutral.yaml` | Konfiguration des fertigen Abbilds, ohne Netzdaten und Schlüssel |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |
| `Smart-Hub_V1.0.0_ESPHome-2026.12.2_factory.bin` | Fertiges Abbild für die erste Installation über die Buchse PROG |
| `Smart-Hub_V1.0.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbilder |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Abbildern enthalten ist |

## Strom je Port

| Zustand | Dem Gerät angekündigt | Grenze der Firmware |
|---|---|---|
| Normalbetrieb mit Lüfter | 3 A | 2,3 A im Mittel über 10 s |
| Mittelwert über 2,3 A oder Temperaturstufe 1 | 1,5 A | Begrenzer des Ports bei etwa 1,7 A |
| Erste Sekunden nach einem Start, bis die Lüfterprüfung bestanden ist | USB-Standardstrom | 0,9 A |
| Lüfter ausgefallen oder nicht vorhanden, oder Temperaturstufe 2 | USB-Standardstrom | 0,9 A je Port, 2,2 A für alle Ports zusammen |
| Temperaturstufe 3 oder Temperatursensor defekt | aus | aus |

Die Firmware gibt 2,3 A je Port mit Lüfter frei (gerechnet). Voraussetzung ist, dass Lüfter und Gehäuse die gerechnete Luftströmung erreichen (etwa 27 W/m²K), bei höchstens 45 °C Lufttemperatur im Gehäuse. Bei schlechterer Kühlung oder zu hoch messenden Sensoren wird Temperaturstufe 1 früher erreicht, und die Ports werden auf 1,5 A gedrosselt. Höhere Ströme sind nicht freigegeben.

Der Strom je Port und die Temperaturstufen werden in `smart-hub.yaml` unter `substitutions` eingestellt: `port_current` (Voreinstellung 2,3 A) und `temperature_level_1` bis `temperature_level_3` (ein Wert je Sensor). Ein Strom über 2,3 A wird nur zusammen mit `temperatures_measured: "true"` angenommen. Dieser Eintrag erfolgt erst nach einer Temperaturmessung an der gebauten Platine bei dem höheren Strom und einer eigenen Freigabe; Kühlkörper allein genügen nicht. Die voreingestellten Temperaturstufen gehören zu 2,3 A; für einen höheren Strom sind sie aus der Messung neu festzulegen.

## Schutz

Alle Funktionen laufen auf der Platine und brauchen weder WLAN noch Home Assistant.

| Ereignis | Reaktion |
|---|---|
| Lüfter steht schon beim Start der Platine, oder kein Lüfter vorhanden | Nach jedem Start wird der Lüfter zur Prüfung eingeschaltet. Bis seine Drehzahl erkannt ist, kündigt kein Port mehr als den USB-Standardstrom an. Ohne Drehzahlsignal bleibt es bei dieser Grenze, und nach etwa 7 s wird ein Alarm gemeldet. |
| Drehzahl des Lüfters 2 s lang unter 30 % (nach dem Anlauf des Lüfters 5 s) | Alle Ports wechseln auf den USB-Standardstrom. Ein Port, der nach 3 s noch mehr als 1 A zieht, wird abgeschaltet. In der Simulation lag jeder Port spätestens 6 s nach dem Ausfall unter 1 A; die Wärmerechnung erlaubt bei Volllast 10 bis 15 s. |
| Betrieb ohne Lüfter, alle Ports zusammen 5 s lang über 2,2 A | Der Port mit dem letzten Rang wird abgeschaltet, bis der Lüfter wieder läuft oder der Port aus- und wieder eingeschaltet wird. |
| Überstrom oder Kurzschluss an einem Port | Nach 0,1 bis 0,2 s aus, neuer Versuch nach 5 s. Nach drei Fehlern innerhalb von 60 s ist der Port gesperrt, bis er aus- und wieder eingeschaltet wird. |
| Netzteil zu schwach | Ein Strom wird nur angekündigt, wenn das Netzteil ihn liefern kann. Ports mit Rang 1 werden zuerst versorgt. Ist der gemessene Eingangsstrom zu hoch, wird der Port mit dem letzten Rang gedrosselt. |
| Überspannung auf einer 5-V-Schiene (über 5,35 V an den Wandlern für Port 2 und 4; an Port 1 und 3 über 5,6 V, am Port gemessen) | Alles aus und gesperrt. Die Sperre bleibt über einen Neustart durch die Firmware bestehen und endet mit „Reset faults“, mit der Taste RESET oder beim Abziehen des Netzteils. |
| Ausfall eines Wandlers | Die beiden Ports dieses Wandlerpaars gehen aus. Ein neuer Versuch nach 30 s, danach gesperrt. |
| Einer der fünf Temperatursensoren (Wandler A bis D, Datenhub) unterbrochen oder kurzgeschlossen | Alles aus |
| Messbaustein, Port-Erweiterung oder PD-Baustein antwortet nicht | Alles aus nach 0,5 s (PD-Baustein: 3 s) |
| Eingangsschalter der Wandler für Port 2 oder 4 defekt | Wird beim Start durch einen Selbsttest gefunden, alles bleibt aus. Der Test entfällt, wenn eine 5-V-Schiene noch über 1 V geladen ist, zum Beispiel wenn das Netzteil weniger als etwa eine Minute abgezogen war |

**Grenzen des Schutzes:** Ein Lüfterausfall wird nur erkannt, solange die Firmware läuft. Ohne Firmware schützt nur die Hardware: die Strombegrenzer der Ports, die Eingangsschalter und eine Temperaturabschaltung bei etwa 100 °C an jedem Wandler. Die Eingangsschalter der Wandler für Port 1 und 3 kann der Selbsttest nicht prüfen, weil die Platine deren Schienen nicht direkt misst. Ist ein Temperatursensor an einem Wandler unterbrochen, wirkt die Hardware-Abschaltung dieses Wandlers nicht; die Firmware erkennt das und schaltet alles ab.

- **Neustart des ESP32 durch die Firmware:** Die Ports bleiben an. Nach einem unerwarteten Neustart kündigen alle Ports 30 s lang nur den USB-Standardstrom an.
- **Update:** Vor der Übertragung wechseln alle Ports auf den USB-Standardstrom, und der Lüfter wird eingeschaltet. Ein Port, der noch mehr als 1 A zieht, wird abgeschaltet. Während der Übertragung laufen die Schutzfunktionen der Firmware nicht.
- **Safe Mode:** Nach zehn Starts in Folge, die kürzer als 10 s waren, startet die Platine 5 Minuten lang im Safe Mode. Alle Ports sind aus, nur WLAN und Updates laufen.
- **Download-Modus:** Solange der ESP32 auf eine Firmware wartet (Taste BOOT beim Start), können die Ports an bleiben. Der Lüfter läuft, weil ihn ein Pull-up-Widerstand ohne Firmware einschaltet, aber seine Drehzahl und die Temperaturen werden nicht überwacht. Vorher sollten alle Geräte abgezogen werden.
- **Nach einem Stromausfall** kehrt jeder Port in den zuletzt gewünschten Zustand zurück. Beim ersten Start sind alle Ports aus.

## Bedienung

| Entität | Funktion |
|---|---|
| Port 1 bis 4 | Schaltet den Port ein und aus. Der Schalter zeigt den Wunsch; „Port n state“ zeigt, was der Port tatsächlich tut. |
| Port n highest current | 3 A, 1,5 A oder USB-Standardstrom |
| Port n rank | Reihenfolge, in der die Ports bei einem zu schwachen Netzteil versorgt werden |
| Power limit | Höchste Leistung aller Ports zusammen, 10 bis 65 W |
| Port n data, Computer | USB-Verbindung, gelesen aus dem Datenhub |
| Reset faults | Gibt gesperrte Ports und Wandler frei |
| Fan failed | Alarm: Der Lüfter steht oder fehlt |
| Fan removed | Löscht die gespeicherte Angabe, dass ein Lüfter vorhanden war. Die Grenze ohne Lüfter bleibt. |

- **Port aus:** Die Versorgungsspannung und die USB-3-Leitungen werden abgeschaltet. Die USB-2.0-Leitungen werden nicht geschaltet. Ein Gerät mit eigener Stromversorgung kann deshalb über USB 2.0 verbunden bleiben.
- **Taste BOOT:** Ein kurzer Druck schaltet die Status-LEDs ein oder aus. Ein Druck von 3 s schaltet alle Ports aus.
- **Taste RESET:** startet den ESP32 neu. Alle Ports sind einige Sekunden aus.
- **LEDs:** weiß = bereit, grün = Gerät verbunden, gelb = gedrosselt oder zu wenig Leistung, rot = Störung, blau blinkend = wartet auf das Netzteil, rot blinkend = zu heiß, abwechselnd rot und die Farbe des Ports = Lüfteralarm. Die Helligkeit ist von 0 bis 30 % einstellbar (Vorgabe 3 %).

## Lüfter

Lüfter mit drei Leitungen, 60 × 60 × 15 mm, für 5 V an der Stiftleiste J4 (Masse, +5 V, Drehzahl). Die Werte `fan_rpm_min`, `fan_rpm_max` und `fan_pulses` sind auf den Noctua NF-A6x15 5V eingestellt (3500 U/min). Zwei Impulse je Umdrehung sind angenommen. Ohne Lüfter oder mit einem Lüfter ohne Drehzahlsignal bleiben die Ports beim USB-Standardstrom.

Ein Lüfter, dessen Drehzahl einmal erkannt wurde, bleibt im Flash-Speicher vermerkt. Dreht er sich bei einem späteren Start nicht, nennt die Meldung einen ausgefallenen statt eines fehlenden Lüfters.

Der Lüfter startet bei 0,7 A an einem Port oder bei 50 °C an einem der Sensoren und läuft immer mit voller Drehzahl. Er stoppt 2 Minuten, nachdem der Anlass entfallen ist.

## Erste Installation

1. Das Netzteil, der Computer und alle Geräte sind abgezogen.
2. Die Buchse PROG wird mit einem Computer verbunden.
3. Die Taste BOOT wird gehalten, die Taste RESET kurz gedrückt, danach wird BOOT losgelassen. Der ESP32 wartet jetzt auf die Firmware.
4. `Smart-Hub_V1.0.0_ESPHome-2026.12.2_factory.bin` wird an die Adresse 0x0 geschrieben, zum Beispiel mit `esptool --chip esp32c6 write-flash 0x0 Smart-Hub_V1.0.0_ESPHome-2026.12.2_factory.bin` oder auf der Seite [web.esphome.io](https://web.esphome.io).
5. PROG wird getrennt und das Netzteil an PD IN angeschlossen.

Das fertige Abbild enthält keine Netzdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht:

1. Die Platine öffnet den Zugangspunkt „Smart Hub Setup“ ohne Passwort. Nach dem Verbinden öffnet sich die Einrichtungsseite, dort wird das WLAN ausgewählt.
2. Home Assistant findet die Platine über die ESPHome-Integration und setzt den Schlüssel der API.
3. Solange dieses Abbild installiert ist, kann jedes Gerät im lokalen Netz eine andere Firmware aufspielen. Das Abbild sollte deshalb bald durch eine eigene Konfiguration ersetzt werden (nächster Abschnitt).

## Firmware selbst bauen

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert, und jeder Wert darin wird ersetzt.
2. `smart-hub.yaml` wird mit ESPHome 2026.12.2 oder neuer gebaut.
3. Die Firmware wird als OTA-Update aufgespielt. Ab dann nutzen Updates den Schlüssel der API.

Für die Bestückungsvariante „nur Strom“ ohne Datenhub wird in `smart-hub.yaml` unter `substitutions` der Eintrag `data: "false"` gesetzt.

ESPHome meldet vier Warnungen zu den Strapping-Pins GPIO4, GPIO5, GPIO8 und GPIO9. Sie sind erwartet.

## Hinweise für die erste Platine

Der erste Betrieb sollte an einem Labornetzteil mit Strombegrenzung stattfinden. Folgende Punkte sind zu prüfen:

- Temperaturen an LED1, U102, J1, Y1 und U4 sowie die Werte der fünf Sensoren bei 4 × 2,3 A über 30 Minuten, bevor ein höherer Strom freigegeben wird,
- Zeit vom Stillstand des Lüfters bis zur Drosselung der Ports,
- Drehzahlsignal des Lüfters, auch bei Störungen durch die Wandler,
- Port-Erweiterungen bei einem Neustart: Kein Ausgang darf kurz schalten,
- Signale „Wandler in Ordnung“ ohne Eingangsspannung,
- Genauigkeit der Strommessung (gerechneter Fehler durch die Leitungsführung bis 1,1 % je Anschluss an den Ports, 2,4 % am Eingang),
- SMBus-Adresse des Datenhubs (0x0B oder 0x16) und Bedeutung der Statusregister,
- Wirkungsgrad und Eigenbedarf für die Leistungsrechnung (angenommen: 92 %, 2 W),
- Verhalten echter Geräte, wenn die Ankündigung von 3 A auf einen kleineren Wert wechselt,
- freier Speicher und WLAN-Empfang unter Last.

</details>
