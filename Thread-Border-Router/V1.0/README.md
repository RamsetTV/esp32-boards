# Thread Border Router V1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: alpha, in development.** This board is a design, and no firmware exists for it yet. The information on this page describes the design. The automatic checks do not prove that the board works.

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
| Firmware built | ❌ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

<img src="../images/Thread-Border-Router_V1.0_3d.png" alt="3D view of the Thread Border Router V1.0" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../images/Thread-Border-Router_V1.0_3d_top.png" alt="Top side of the Thread Border Router V1.0, 3D view" width="49%">
  <img src="../images/Thread-Border-Router_V1.0_3d_bottom.png" alt="Bottom side of the Thread Border Router V1.0, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../images/Thread-Border-Router_V1.0_top.png" alt="Top side of the bare board Thread Border Router V1.0, rendered from the Gerber files" width="49%">
  <img src="../images/Thread-Border-Router_V1.0_bottom.png" alt="Bottom side of the bare board Thread Border Router V1.0, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V1.0 is the first revision of the [Thread Border Router](../README.md). Date of the revision: 2026-12-12.

## Technical data

| Item | Value |
|---|---|
| Main processor | ESP32-S3-WROOM-1-N8R2 (U5): border router software, Wi-Fi and Ethernet |
| Thread radio | ESP32-H2-MINI-1U-H4S (U9) as radio co-processor, connected to the ESP32-S3 through a UART; antenna connector on the module |
| Network | Ethernet with the W5500 (U8) at the RJ45 socket J3 with Power over Ethernet (PoE module U2); Wi-Fi of the ESP32-S3 |
| Power supply | USB-C (J1, 5 V, at least 1 A) or PoE; each input with an electronic fuse TPS259470 (U1, U3); 3.3 V from the buck converter SY8089 (U4) |
| Controls | push button SW1 (BOOT), power LED LED1, UART header J2 |
| PCB | 82.6 × 58.4 mm, 4 copper layers, all parts on the top side; 4 mounting holes M3 |

## Open points

- Firmware: the board follows the hardware reference of Espressif for a Thread border router (ESP32-S3 with ESP32-H2). A firmware for this board (for example Espressif esp-thread-br with Ethernet through the W5500) has not been built or tested.
- The minimum load of the PoE module is estimated, not measured.
- The ESP32-H2 variant with a PCB antenna fits the same footprint according to the datasheet; this has not been checked on this board.
- Enclosure: none.
- Assembly drawing: (coming soon).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`Thread-Border-Router_V1.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`Thread-Border-Router_V1.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Thread Border Router V1.0

**Status: Alpha, in Entwicklung.** Diese Platine ist ein Entwurf, und für sie gibt es noch keine Firmware. Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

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
| Firmware erstellt | ❌ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

<img src="../images/Thread-Border-Router_V1.0_3d.png" alt="3D-Ansicht des Thread Border Routers V1.0" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../images/Thread-Border-Router_V1.0_3d_top.png" alt="Oberseite des Thread Border Routers V1.0, 3D-Ansicht" width="49%">
  <img src="../images/Thread-Border-Router_V1.0_3d_bottom.png" alt="Unterseite des Thread Border Routers V1.0, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../images/Thread-Border-Router_V1.0_top.png" alt="Oberseite der unbestückten Platine Thread Border Router V1.0, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../images/Thread-Border-Router_V1.0_bottom.png" alt="Unterseite der unbestückten Platine Thread Border Router V1.0, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V1.0 ist die erste Fassung des [Thread Border Routers](../README.md#deutsch). Datum der Fassung: 12.12.2026.

## Technische Daten

| Punkt | Wert |
|---|---|
| Hauptprozessor | ESP32-S3-WROOM-1-N8R2 (U5): Border-Router-Software, WLAN und Ethernet |
| Thread-Funk | ESP32-H2-MINI-1U-H4S (U9) als Funk-Coprozessor, über einen UART mit dem ESP32-S3 verbunden; Antennenanschluss am Modul |
| Netzwerk | Ethernet mit dem W5500 (U8) an der RJ45-Buchse J3 mit Power over Ethernet (PoE-Modul U2); WLAN des ESP32-S3 |
| Versorgung | USB-C (J1, 5 V, mindestens 1 A) oder PoE; jeder Eingang mit einer elektronischen Sicherung TPS259470 (U1, U3); 3,3 V aus dem Abwärtswandler SY8089 (U4) |
| Bedienung | Taster SW1 (BOOT), Power-LED LED1, UART-Anschluss J2 |
| Platine | 82,6 × 58,4 mm, 4 Kupferlagen, alle Bauteile auf der Oberseite; 4 Befestigungslöcher M3 |

## Offene Punkte

- Firmware: Die Platine folgt der Hardware-Referenz von Espressif für einen Thread Border Router (ESP32-S3 mit ESP32-H2). Eine Firmware für diese Platine (zum Beispiel Espressif esp-thread-br mit Ethernet über den W5500) ist weder gebaut noch getestet.
- Die Mindestlast des PoE-Moduls ist geschätzt, nicht gemessen.
- Die Variante des ESP32-H2 mit Leiterplattenantenne passt laut Datenblatt auf denselben Footprint; das ist an dieser Platine nicht geprüft.
- Gehäuse: keines.
- Bestückungsplan: (folgt).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`Thread-Border-Router_V1.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`Thread-Border-Router_V1.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |

</details>
