<img src="../../../images/banner/led-controller-lite-dev.jpg" width="100%" alt="LED-Controller Lite Dev V2.3.0">

<a name="led-controller-lite-dev-v23" id="led-controller-lite-dev-v23"></a>

# LED-Controller Lite Dev V2.3.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.3.0 is a revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-21.

> [!WARNING]
> **Status: design, discontinued.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite Dev with a plug-in ESP32 DevKit are not developed further and are not recommended for new builds. The successor is the [Lite](../../Lite/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.3.0</td><td align="center">2026‑11‑21</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.3.0_3d.png" alt="3D view of the LED-Controller Lite Dev V2.3.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite Dev V2.3.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite Dev V2.3.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite Dev V2.3.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite Dev V2.3.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Full description</b></summary>

The text printed on the board, the schematic PDFs and the manufacturing files carry the earlier name "Light". The name of this variant is now Lite Dev.

</details>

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
| Design rules (DRC) | ❌ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ❌ | Firmware test | ❌ |
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

<a name="changes-from-v22" id="changes-from-v22"></a>

## Changes from V2.2.0

- After a check against the datasheets, four points are corrected: the enable pin of U12 is connected to the output of the part, the inductor L2 has a higher saturation current, the Schottky diode D8 is a PMEG4030ER for 3 A instead of a B5819W, and the diode D11 replaces the resistor R57 in the speed signal line of the fan.
- The fuse values for both inputs are printed on the board.

The manufacturing data of V2.3.0 in this repository already contain the change of V2.4.0: the XT60 connector J1 lies 1.06 mm and the DC socket J2 1.25 mm further outward than in V2.2.0. Apart from the revision number in the title printed on the board, the manufacturing data of V2.3.0 and V2.4.0 are the same.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the Lite Dev: [Known issues of V2.0.0](../README.md#known-issues).

<details>
<summary><b>Changes from V2.2.0: Notes</b></summary>

The manufacturing data of V2.3.0 in this repository already contain the change of V2.4.0: the XT60 connector J1 lies 1.06 mm and the DC socket J2 1.25 mm further outward than in V2.2.0. Apart from the revision number in the title printed on the board, the manufacturing data of V2.3.0 and V2.4.0 are the same. The schematic of V2.3.0 is not affected.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Lite-Dev_V2.3.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.3.0_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Lite-Dev_V2.3.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.3.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-lite-dev-v23-1" id="led-controller-lite-dev-v23-1"></a>

# LED-Controller Lite Dev V2.3.0

Die V2.3.0 ist eine Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 21.11.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf, eingestellt.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite Dev mit gestecktem ESP32 DevKit werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Lite](../../Lite/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.3.0</td><td align="center">21.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.3.0_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.3.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite Dev V2.3.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite Dev V2.3.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.3.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.3.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.3.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den früheren Namen „Light“. Der Name dieser Variante lautet jetzt Lite Dev.

</details>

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
| Entwurfsregeln (DRC) | ❌ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ❌ | Firmwaretest | ❌ |
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

<a name="änderungen-gegenüber-der-v22" id="änderungen-gegenüber-der-v22"></a>

## Änderungen gegenüber der V2.2.0

- Nach einer Prüfung gegen die Datenblätter sind vier Punkte korrigiert: Der Freigabe-Pin von U12 liegt am Ausgang des Bausteins, die Spule L2 hat einen höheren Sättigungsstrom, die Schottky-Diode D8 ist eine PMEG4030ER für 3 A statt einer B5819W, und die Diode D11 ersetzt den Widerstand R57 in der Leitung des Drehzahlsignals des Lüfters.
- Die Sicherungswerte für beide Eingänge sind auf die Platine gedruckt.

Die Fertigungsdaten der V2.3.0 in diesem Repository enthalten bereits die Änderung der V2.4.0: Der XT60-Anschluss J1 liegt 1,06 mm und die DC-Buchse J2 1,25 mm weiter außen als in der V2.2.0. Bis auf die Fassungsnummer im Titel auf der Platine sind die Fertigungsdaten von V2.3.0 und V2.4.0 gleich.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite der Lite Dev: [Bekannte Fehler der V2.0.0](../README.md#deutsch).

<details>
<summary><b>Änderungen gegenüber der V2.2.0: Anmerkungen</b></summary>

Die Fertigungsdaten der V2.3.0 in diesem Repository enthalten bereits die Änderung der V2.4.0: Der XT60-Anschluss J1 liegt 1,06 mm und die DC-Buchse J2 1,25 mm weiter außen als in der V2.2.0. Bis auf die Fassungsnummer im Titel auf der Platine sind die Fertigungsdaten von V2.3.0 und V2.4.0 gleich. Der Schaltplan der V2.3.0 ist davon nicht betroffen.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Lite-Dev_V2.3.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.3.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Lite-Dev_V2.3.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.3.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
