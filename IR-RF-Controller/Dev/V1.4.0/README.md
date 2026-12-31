<img src="../../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev V1.4.0">

<a name="ir-rf-controller-dev-v14" id="ir-rf-controller-dev-v14"></a>

# IR-RF-Controller Dev V1.4.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.4.0 is a revision of the [IR-RF-Controller Dev](../README.md) with a plug-in ESP32 DevKitC. It is based on [V1.3.0](../V1.3.0/README.md). Date of the revision: 2026-12-13.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.4.0</td><td align="center">2026‑12‑13</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V1.4.0_3d.png" alt="3D view of the IR-RF-Controller Dev V1.4.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Dev V1.4.0, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Dev V1.4.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Dev V1.4.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Dev V1.4.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

</details>

<details>
<summary><b>Full description</b></summary>

The text printed on the board and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

## Before the first use

> [!CAUTION]
> - **Infrared transmitter and 3.5 mm socket J7:** if the transistor Q1 fails with a short circuit or its control signal stays on, a continuous current flows, and R6, R7 and the infrared LEDs exceed their limits. Nothing should stay plugged into J7 permanently. [Details and what to do](#ir-fault)

**Radio modules after a restart:** if the ESP32 restarts while a radio module transmits, the module can continue to send a carrier until it is reset. Firmware published before 31 December 2026 does not reset the modules in the safe mode of ESPHome; the current firmware resets them first after every start. In the download mode no firmware runs: there the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at the data line GDO0 of each module would prevent it in every case; this revision does not have these resistors. All of this is derived from the datasheets, the circuit and the program. It has not been observed or measured on a board. [Details](firmware/README.md#radio-modules-after-a-restart)

<a name="ir-fault" id="ir-fault"></a>

<details>
<summary><b>Infrared transmitter and socket J7: continuous current after a fault</b></summary>

All values in this section are calculated, not measured.

- **What happens:** the transistor Q1 is controlled directly by the ESP32. If Q1 fails with a short circuit, or if its control signal stays on, the infrared LEDs carry current continuously, about 0.11 A, up to about 0.17 A. This is above their rated current of 0.1 A. R6 is loaded with 0.13 W to 0.28 W (rated 0.1 W) and reaches about 60 °C, up to about 90 °C.
- **With an infrared LED plugged into J7** the resistor R7 also carries current continuously. R7 (56 Ω) is loaded with 0.25 W to 0.29 W and reaches about 75 °C, up to about 105 °C.
- **With the contacts of J7 short-circuited** (cable or plug faulty) R7 reaches about 100 °C, up to about 125 °C.

What can be done:

- Nothing stays plugged into J7 permanently.
- If J7 is not used, R7 is not fitted or is removed.
- If an external infrared LED is used, R7 is replaced with 150 Ω (size 0603, 0.25 W). With this value R7 stays within its rating even in case of the fault; the external LED then has a shorter range.
- Without the infrared transmitter, R6 and R7 are not fitted or are removed.

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues of this revision (4)</b></summary>

- **R7 at the socket for an external infrared transmitter** is loaded beyond its rating of 0.1 W when the board transmits with an external transmitter at this socket and a duty cycle of 50 %: about 0.12 W (56 Ω). A duty cycle of 25 % is sufficient (about 0.06 W). Corrected from V2.0.0 (56 Ω, 0.25 W).
- **DMX transceiver ISO3082:** according to the datasheet it is specified for 200 kbit/s. DMX512 uses 250 kbit/s. In all tests of V1.1.0 so far, with short cables, it sent and received without errors. From V2.0.0 the design uses the ISO3088.
- **U2 (LM66100) does not block reverse current.** U2 connects the 3.3 V supply of the board to the 3.3 V pin of the DevKit. The enable pin of U2 is connected to ground. According to the datasheet, the part blocks reverse current only if this pin is connected to its output. Corrected from V2.0.0.
- **The power LED** is bright and cannot be switched off. From V2.1.0 it can be switched off.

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
| Firmware built <sub><sup>*1</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Image of V1.1.0; the pin assignment of V1.4.0 is the same.</sub>

</details>
<!-- /checks -->

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the same as in [V1.2.0](../V1.2.0/README.md) and V1.3.0. Schematic of V1.2.0: [`../V1.2.0/schematic/`](../V1.2.0/schematic/)

</details>

<a name="changes-from-v13" id="changes-from-v13"></a>

## Changes from V1.3.0

- The text printed on the board is in English.
- Larger copper-free zone below the antenna of the ESP32 module. With a DevKitC with the narrow module (socket rows 22.86 mm apart) and with the wide module (rows 25.4 mm apart) no copper lies below the antenna. With a wide module, the socket strip of the 22.86 mm row next to the antenna is best left unpopulated.
- Smaller solder mask openings at the signal pads of the USB-C socket J1, so that the solder mask bridges between the pads are wider.
- Larger pads at the plated holes of the 3.5 mm socket J7, so that the annular ring is at least 0.254 mm. The pads at the shield of the USB-C socket J1 are unchanged (annular ring 0.1998 mm): larger pads would make the solder mask bridges to the neighbouring GND pads of J1 narrower than 0.10 mm.
- The circuit, the parts and their positions are the same as in V1.3.0. All designators are printed on the board.

The known faults of V1.1.0 to V1.3.0 that are corrected in later revisions also apply to V1.4.0: the DMX transceiver ISO3082, the switch U2 (LM66100), the power LED and the rating of R7 (0.1 W) with an external infrared transmitter at J7.

<details>
<summary><b>Changes from V1.3.0: Notes</b></summary>

The known faults of V1.1.0 to V1.3.0 that are corrected in later revisions also apply to V1.4.0: the DMX transceiver ISO3082, the switch U2 (LM66100), the power LED and the rating of R7 (0.1 W) with an external infrared transmitter at J7. [Details](#known-issues)

</details>

**Accessories:** the axes of the antenna connector J6 and the 3.5 mm socket J7 are 8.89 mm apart. The foot of the antenna at J6 and the plug at J7 may therefore have a diameter of at most 17.5 mm together, for example 10 mm and 7.5 mm. The value is calculated from the drill data of this revision.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Dev_V1.4.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.4.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Dev_V1.4.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.4.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | ESPHome configuration; the firmware compiles but has not been run on this board revision (copy of the firmware of V1.1.0, same pin assignment) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v14-1" id="ir-rf-controller-dev-v14-1"></a>

# IR-RF-Controller Dev V1.4.0

Die V1.4.0 ist eine Fassung des [IR-RF-Controllers Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC. Sie baut auf der [V1.3.0](../V1.3.0/README.md#deutsch) auf. Datum der Fassung: 13.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.4.0</td><td align="center">13.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V1.4.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V1.4.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Dev V1.4.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Dev V1.4.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V1.4.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.4.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V1.4.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

</details>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante ist jetzt IR-RF-Controller Dev.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

## Vor der ersten Verwendung

> [!CAUTION]
> - **Infrarot-Sender und 3,5-mm-Buchse J7:** Fällt der Transistor Q1 mit einem Kurzschluss aus oder bleibt sein Steuersignal eingeschaltet, fließt Dauerstrom, und R6, R7 und die Infrarot-LEDs überschreiten ihre Grenzwerte. In J7 sollte nichts dauerhaft stecken. [Einzelheiten und Abhilfe](#ir-fault-de)

**Funkmodule nach einem Neustart:** Startet der ESP32 neu, während ein Funkmodul sendet, kann das Modul weiter einen Träger senden, bis es zurückgesetzt wird. Firmware, die vor dem 31.12.2026 veröffentlicht wurde, setzt die Module im abgesicherten Modus von ESPHome nicht zurück; die aktuelle Firmware setzt sie nach jedem Start als Erstes zurück. Im Download-Modus läuft keine Firmware: Dort endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. In jedem Fall verhindern würde ihn nur ein Pull-down-Widerstand an der Datenleitung GDO0 jedes Moduls; diese Fassung hat keine solchen Widerstände. All das ist aus den Datenblättern, der Schaltung und dem Programm abgeleitet. An einer Platine wurde es weder beobachtet noch gemessen. [Einzelheiten](firmware/README.md#funkmodule-nach-einem-neustart)

<a name="ir-fault-de" id="ir-fault-de"></a>

<details>
<summary><b>Infrarot-Sender und Buchse J7: Dauerstrom nach einem Fehler</b></summary>

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Der Transistor Q1 wird direkt vom ESP32 gesteuert. Fällt Q1 mit einem Kurzschluss aus oder bleibt sein Steuersignal eingeschaltet, führen die Infrarot-LEDs dauernd Strom, etwa 0,11 A, höchstens etwa 0,17 A. Das liegt über ihrem Nennstrom von 0,1 A. R6 wird mit 0,13 W bis 0,28 W belastet (Nennlast 0,1 W) und erreicht etwa 60 °C, höchstens etwa 90 °C.
- **Steckt eine Infrarot-LED in J7**, führt auch der Widerstand R7 dauernd Strom. R7 (56 Ω) wird mit 0,25 W bis 0,29 W belastet und erreicht etwa 75 °C, höchstens etwa 105 °C.
- **Sind die Kontakte von J7 kurzgeschlossen** (Kabel oder Stecker defekt), erreicht R7 etwa 100 °C, höchstens etwa 125 °C.

Was getan werden kann:

- In J7 steckt nichts dauerhaft.
- Wird J7 nicht verwendet, wird R7 nicht bestückt oder wieder entfernt.
- Wird eine externe Infrarot-LED verwendet, wird R7 durch 150 Ω ersetzt (Größe 0603, 0,25 W). Mit diesem Wert bleibt R7 auch im Fehlerfall innerhalb seiner Nennlast; die externe LED hat dann eine kleinere Reichweite.
- Ohne Infrarot-Sender werden R6 und R7 nicht bestückt oder wieder entfernt.

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler dieser Fassung (4)</b></summary>

- **R7 an der Buchse für einen externen Infrarot-Sender** wird über seine Belastbarkeit von 0,1 W hinaus belastet, wenn die Platine mit einem externen Sender an dieser Buchse und einem Tastverhältnis von 50 % sendet: etwa 0,12 W (56 Ω). Ein Tastverhältnis von 25 % genügt (etwa 0,06 W). Ab V2.0.0 korrigiert (56 Ω, 0,25 W).
- **DMX-Baustein ISO3082:** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s. In allen bisherigen Tests der V1.1.0 mit kurzen Leitungen hat er fehlerfrei gesendet und empfangen. Ab V2.0.0 verwendet der Entwurf den ISO3088.
- **U2 (LM66100) sperrt keinen Rückstrom.** U2 verbindet die 3,3-V-Versorgung der Platine mit dem 3,3-V-Pin des DevKits. Der Freigabe-Pin von U2 liegt an Masse. Laut Datenblatt sperrt das Bauteil Rückstrom nur, wenn dieser Pin mit seinem Ausgang verbunden ist. Ab V2.0.0 korrigiert.
- **Die Betriebs-LED** ist hell und lässt sich nicht abschalten. Ab V2.1.0 ist sie abschaltbar.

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
| Firmware erstellt <sub><sup>*1</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Image der V1.1.0; die Pinbelegung der V1.4.0 ist gleich.</sub>

</details>
<!-- /checks -->

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist dieselbe wie bei der [V1.2.0](../V1.2.0/README.md#deutsch) und der V1.3.0. Schaltplan der V1.2.0: [`../V1.2.0/schematic/`](../V1.2.0/schematic/)

</details>

<a name="änderungen-gegenüber-der-v13" id="änderungen-gegenüber-der-v13"></a>

## Änderungen gegenüber der V1.3.0

- Der Aufdruck auf der Platine ist englisch.
- Größere kupferfreie Zone unter der Antenne des ESP32-Moduls. Mit einem DevKitC mit dem schmalen Modul (Buchsenreihen 22,86 mm auseinander) und mit dem breiten Modul (Reihen 25,4 mm auseinander) liegt kein Kupfer unter der Antenne. Bei einem breiten Modul bleibt die Buchsenleiste der 22,86-mm-Reihe neben der Antenne am besten unbestückt.
- Kleinere Lötstopplack-Öffnungen an den Signalpads der USB-C-Buchse J1, damit die Stege zwischen den Pads breiter sind.
- Größere Pads an den durchkontaktierten Bohrungen der 3,5-mm-Buchse J7, sodass der Restring mindestens 0,254 mm beträgt. Die Pads an der Abschirmung der USB-C-Buchse J1 sind unverändert (Restring 0,1998 mm): Größere Pads würden die Lötstopplack-Stege zu den benachbarten GND-Pads von J1 schmaler als 0,10 mm machen.
- Die Schaltung, die Bauteile und ihre Lage sind dieselben wie bei der V1.3.0. Alle Bezeichner sind auf der Platine gedruckt.

Die bekannten Fehler der V1.1.0 bis V1.3.0, die in späteren Fassungen behoben sind, gelten auch für die V1.4.0: der DMX-Baustein ISO3082, der Schalter U2 (LM66100), die Power-LED und die Belastbarkeit von R7 (0,1 W) mit einem externen Infrarot-Sender an J7.

<details>
<summary><b>Änderungen gegenüber der V1.3.0: Anmerkungen</b></summary>

Die bekannten Fehler der V1.1.0 bis V1.3.0, die in späteren Fassungen behoben sind, gelten auch für die V1.4.0: der DMX-Baustein ISO3082, der Schalter U2 (LM66100), die Power-LED und die Belastbarkeit von R7 (0,1 W) mit einem externen Infrarot-Sender an J7. [Einzelheiten](#bekannte-fehler)

</details>

**Zubehör:** Die Achsen der Antennenbuchse J6 und der 3,5-mm-Buchse J7 liegen 8,89 mm auseinander. Der Fuß der Antenne an J6 und der Stecker an J7 dürfen deshalb zusammen höchstens 17,5 mm Durchmesser haben, zum Beispiel 10 mm und 7,5 mm. Der Wert ist aus den Bohrdaten dieser Fassung gerechnet.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Dev_V1.4.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.4.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Dev_V1.4.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.4.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration; die Firmware lässt sich übersetzen, wurde aber auf dieser Fassung der Platine nicht ausgeführt (Kopie der Firmware der V1.1.0, dieselbe Pin-Belegung) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
