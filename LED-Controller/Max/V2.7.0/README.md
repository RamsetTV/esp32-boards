<img src="../../../images/banner/led-controller-max.jpg" width="100%" alt="LED-Controller Max V2.7.0">

<a name="led-controller-max-v27" id="led-controller-max-v27"></a>

# LED-Controller Max V2.7.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.7.0 is the first published revision of the [LED-Controller Max](../README.md). It replaces the Max Dev and the Max Eco Dev with their plug-in ESP32 DevKit and the Max Eco. Date of the revision: 2026-12-12.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.7.0</td><td align="center">2026‑12‑12</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="../../images/LED-Controller-Max_V2.7.0_3d.png" alt="3D view of the LED-Controller Max V2.7.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Max V2.7.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max V2.7.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Max V2.7.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max V2.7.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8R2 (8 MB flash, 2 MB quad PSRAM), soldered; onboard USB-C port J20 for the firmware |
| PCB | 4 copper layers, 2 oz on all layers, 100 × 100 mm, all parts on the top side |
| Power supply | 12 to 24 V at the XT60 connector J1, at the screw terminal J21 or at the DC socket J2; reverse polarity protection with two LM74700 controllers and MOSFETs; TVS diode SMCJ26A |
| Outputs | eight outputs for LED strips at the screw terminals J12 to J19 (+, data, −), all at the supply voltage; outputs 1 to 4 and 5 to 8 form two groups, each with its own fuse (F1, F1b: 5 A) and its own current measurement; each output has a fuse F3 to F10 (7.5 A); the DC socket J2 has the fuse F11 (5 A) |
| Level shifter | SN74HCT240 (U13) and a protection stage in each data output |
| 5 V supply | LMR36520 (U10) for the control electronics |
| 3.3 V supply | switching regulator LMR51610 (U21) |
| Network | Wi-Fi; Ethernet with the W5500 (U23) at the RJ45 socket J22 |
| Current measurement | two INA226 (U5 at 0x40, U9 at 0x41), one per group, each with a 1 mΩ measuring resistor (RS1, RS1b) |
| Fan | connector J10 (4 pins, 12 V from its own converter LMR51606, U20, switchable through GPIO 46, PWM, tacho); jumper JP3 for a 4-pin or a 3-pin fan |
| Sensors | temperature sensor DS18B20U (U17), infrared receiver TSOP4838 (U16), connectors for an INMP441 microphone module (J8, J9) and a motion sensor at the pin header J11 (which also carries I2C); input voltage on GPIO 3 |
| Controls | slide switch SW1 (status LEDs), push buttons SW2 (BOOT, also the button for WLED) and SW3 (RESET); status LEDs and the LEDs of the RJ45 socket dimmable by the firmware |

## Currents

- Each group of four outputs: at most 4 A continuous (group fuse F1 or F1b: 5 A, not 15 A). Each output: fuse 7.5 A. With a group fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistors Q1 and Q1b and the output terminals above their limits (calculated, not measured).
- In total at most 8 A continuous, with and without a fan, with the air inside the enclosure at up to 45 °C (a higher value printed on the board does not apply).
- Through the DC socket J2: 4 A continuous; its fuse F11 has 5 A.
- The current values apply to 2 oz copper on all layers. They are calculated and have not been measured.

## Details

<a name="gpio-assignment" id="gpio-assignment"></a>

<details>
<summary><b>GPIO assignment</b></summary>

The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment). GPIO 35 drives LED output 8. For this reason the module must have quad PSRAM (N8R2); a module with octal PSRAM (for example N8R8) does not fit this board.

</details>

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (6)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the Ethernet connection, the protection stage and the entry into the download mode.
- Isolation of the network cable: the pins 9 and 10 of the RJ45 socket J22 are connected to the cable side inside the socket. On the board they are not used, but other copper is only about 0.64 mm away on all layers, and the shield of the socket on inner layer 2 is only about 0.53 mm away. By calculation, the isolation of 1500 V between network cable and board that the socket is specified for needs about 1.4 mm. The board therefore does not reach this value. The distance is taken from the Gerber files, not measured on a board. This is corrected in [V2.7.6](../V2.7.6/README.md).
- At the USB-C socket J20 the solder mask bridges between the pads are 0.125 mm wide. For 2 oz copper, JLCPCB states a minimum of 0.20 mm.
- The board size of 100 × 100 mm is the largest size in the lowest price class of JLCPCB.
- The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max_V2.7.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max_V2.7.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-max-v27-1" id="led-controller-max-v27-1"></a>

# LED-Controller Max V2.7.0

Die V2.7.0 ist die erste veröffentlichte Fassung des [LED-Controllers Max](../README.md#deutsch). Sie ersetzt die Max Dev und die Max Eco Dev mit gestecktem ESP32 DevKit sowie die Max Eco. Datum der Fassung: 12.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.7.0</td><td align="center">12.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="../../images/LED-Controller-Max_V2.7.0_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max V2.7.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max V2.7.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max V2.7.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max V2.7.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

## Technische Daten

| Punkt | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8R2 (8 MB Flash, 2 MB Quad-PSRAM), aufgelötet; Onboard-USB-C-Anschluss J20 für die Firmware |
| Platine | 4 Kupferlagen, 2 oz auf allen Lagen, 100 × 100 mm, alle Bauteile auf der Oberseite |
| Versorgung | 12 bis 24 V am XT60-Anschluss J1, an der Schraubklemme J21 oder an der DC-Buchse J2; Verpolschutz mit zwei LM74700-Controllern und MOSFETs; TVS-Diode SMCJ26A |
| Ausgänge | acht Ausgänge für LED-Streifen an den Schraubklemmen J12 bis J19 (+, Daten, −), alle mit der Versorgungsspannung; die Ausgänge 1 bis 4 und 5 bis 8 bilden zwei Gruppen mit je eigener Sicherung (F1, F1b: 5 A) und eigener Strommessung; jeder Ausgang hat eine Sicherung F3 bis F10 (7,5 A); die DC-Buchse J2 hat die Sicherung F11 (5 A) |
| Pegelwandler | SN74HCT240 (U13) und eine Schutzstufe in jedem Datenausgang |
| 5-V-Versorgung | LMR36520 (U10) für die Steuerelektronik |
| 3,3-V-Versorgung | Schaltregler LMR51610 (U21) |
| Netzwerk | WLAN; Ethernet mit dem W5500 (U23) an der RJ45-Buchse J22 |
| Strommessung | zwei INA226 (U5 an 0x40, U9 an 0x41), einer je Gruppe, jeder mit einem 1-mΩ-Messwiderstand (RS1, RS1b) |
| Lüfter | Anschluss J10 (4 Pins, 12 V aus einem eigenen Wandler LMR51606, U20, über GPIO 46 abschaltbar, PWM, Tacho); Jumper JP3 für einen Lüfter mit 4 oder 3 Anschlüssen |
| Sensoren | Temperatursensor DS18B20U (U17), Infrarot-Empfänger TSOP4838 (U16), Anschlüsse für ein Mikrofonmodul INMP441 (J8, J9) und einen Bewegungsmelder an der Stiftleiste J11 (die auch I2C führt); Eingangsspannung an GPIO 3 |
| Bedienung | Schiebeschalter SW1 (Status-LEDs), Taster SW2 (BOOT, zugleich Taster für WLED) und SW3 (RESET); Status-LEDs und die LEDs der RJ45-Buchse von der Firmware dimmbar |

## Ströme

- Jede Gruppe aus vier Ausgängen: höchstens 4 A Dauerstrom (Gruppensicherung F1 bzw. F1b: 5 A, nicht 15 A). Jeder Ausgang: Sicherung 7,5 A. Mit Gruppensicherungen von 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, die Transistoren Q1 und Q1b und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen).
- Insgesamt höchstens 8 A Dauerstrom, mit und ohne Lüfter, bei Luft im Gehäuse bis 45 °C (ein höherer Aufdruck auf der Platine gilt nicht).
- Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F11 hat 5 A.
- Die Stromwerte gelten für 2 oz Kupfer auf allen Lagen. Sie sind gerechnet und nicht gemessen.

## Einzelheiten

<a name="gpio-belegung" id="gpio-belegung"></a>

<details>
<summary><b>GPIO-Belegung</b></summary>

Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch). GPIO 35 steuert den LED-Ausgang 8. Das Modul muss deshalb Quad-PSRAM haben (N8R2); ein Modul mit Octal-PSRAM (zum Beispiel N8R8) passt nicht zu dieser Platine.

</details>

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (6)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Ethernet-Verbindung, die Schutzstufe und den Wechsel in den Download-Modus.
- Isolation des Netzwerkkabels: Die Stifte 9 und 10 der RJ45-Buchse J22 sind in der Buchse mit der Kabelseite verbunden. Auf der Platine sind sie nicht benutzt, anderes Kupfer liegt aber auf allen Lagen nur etwa 0,64 mm entfernt, der Schirm der Buchse auf Innenlage 2 nur etwa 0,53 mm. Für die Isolation von 1500 V zwischen Netzwerkkabel und Platine, für die die Buchse angegeben ist, sind rechnerisch etwa 1,4 mm nötig. Die Platine erreicht diesen Wert deshalb nicht. Der Abstand stammt aus den Gerber-Dateien, nicht aus einer Messung an einer Platine. Das ist in der [V2.7.6](../V2.7.6/README.md#deutsch) berichtigt.
- An der USB-C-Buchse J20 sind die Lötstopplack-Stege zwischen den Pads 0,125 mm breit. Für 2 oz Kupfer nennt JLCPCB mindestens 0,20 mm.
- Die Größe von 100 × 100 mm ist die größte Größe in der günstigsten Preisklasse von JLCPCB.
- Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max_V2.7.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max_V2.7.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
