# LED-Controller Max Eco V2.6

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

> **⚠️ Do not build this board any more. The current version is the [Max](../../Max/README.md).** On this revision the thermal pads of the voltage regulators are poorly connected to the ground copper. According to a calculation, the regulators can become too hot under load. This has been calculated, not measured.

**Discontinued, replaced by the [Max V2.7](../../Max/V2.7/README.md).** Status: design. This variant is not developed further. The files stay online for reference; they are not recommended for new builds.

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*3</sup></sub> | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked on an earlier state of the board; the corrections made afterwards have not been checked completely.</sub><br>
<sub>*2 Calculated for an earlier state; at continuous full load some parts exceed their limit.</sub><br>
<sub>*3 There is no enclosure for this revision.</sub>
<!-- /checks -->

<img src="../../images/LED-Controller-Max-Eco_V2.6_3d.png" alt="3D view of the LED-Controller Max Eco V2.6" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Max-Eco_V2.6_3d_top.png" alt="Top side of the LED-Controller Max Eco V2.6, 3D view" width="49%">
  <img src="../../images/LED-Controller-Max-Eco_V2.6_3d_bottom.png" alt="Bottom side of the LED-Controller Max Eco V2.6, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Max-Eco_V2.6_top.png" alt="Top side of the bare board LED-Controller Max Eco V2.6, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Max-Eco_V2.6_bottom.png" alt="Bottom side of the bare board LED-Controller Max Eco V2.6, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.6 is the first published revision of the [LED-Controller Max Eco](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2) and an onboard USB-C port J3 for the firmware. Earlier revisions were not published. Date of the revision: 2026-12-12.

## Changes in this revision

- The push buttons SW2 and SW3 (Omron B3F-3152) have a new footprint. Their pins 3 and 4 are connected to GND. The track ESP_EN is routed again for this.
- Larger pads at the plated holes and slots of the XT60 connector J1, the DC socket J2, the shield of the USB-C socket J3, the fan connector J10, the jumper headers JP2 and JP3 and the fuse holders F1 and F3 to F10, so that the annular ring is at least 0.254 mm.
- The text printed on the board is in English. The designators of resistors, capacitors, diodes, transistors and inductors are not printed.

## Firmware

The folder [`firmware/`](firmware/README.md) contains WLED build settings for this revision and ready-made firmware images. The status LEDs of this board are switched only by the slide switch SW1; the firmware does not dim them. With the jumper JP2 in position 2-3, the firmware switches off the 5 V converter while the LEDs are off (relay function of WLED, GPIO 38).

## Circuit

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

## Open points

The revision has not been tested in hardware. This variant is not developed further: faults that are found and corrected on the [Max](../../Max/README.md) are not corrected on this variant.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max-Eco_V2.6_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Eco_V2.6_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max-Eco_V2.6_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Eco_V2.6_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max Eco V2.6

> **⚠️ Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../../Max/README.md#deutsch).** Bei dieser Fassung sind die Wärmepads der Spannungsregler schlecht an die Massefläche angebunden. Laut Rechnung können die Regler unter Last zu heiß werden. Das ist gerechnet, nicht gemessen.

**Eingestellt, ersetzt durch die [Max V2.7](../../Max/V2.7/README.md#deutsch).** Status: Entwurf. Diese Variante wird nicht weiterentwickelt. Die Dateien bleiben zum Nachschlagen online; für neue Nachbauten werden sie nicht empfohlen.

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*3</sup></sub> | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Geprüft an einem früheren Stand der Platine; die danach ausgeführten Korrekturen sind nicht vollständig nachgeprüft.</sub><br>
<sub>*2 Gerechnet für einen früheren Stand; bei dauernder Volllast liegen einzelne Bauteile über ihrer Grenze.</sub><br>
<sub>*3 Für diese Fassung gibt es kein Gehäuse.</sub>
<!-- /checks -->

<img src="../../images/LED-Controller-Max-Eco_V2.6_3d.png" alt="3D-Ansicht des LED-Controllers Max Eco V2.6" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Max-Eco_V2.6_3d_top.png" alt="Oberseite des LED-Controllers Max Eco V2.6, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Max-Eco_V2.6_3d_bottom.png" alt="Unterseite des LED-Controllers Max Eco V2.6, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Max-Eco_V2.6_top.png" alt="Oberseite der unbestückten Platine LED-Controller Max Eco V2.6, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Max-Eco_V2.6_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Max Eco V2.6, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.6 ist die erste veröffentlichte Fassung des [LED-Controllers Max Eco](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2) und einem Onboard-USB-C-Anschluss J3 für die Firmware. Frühere Fassungen wurden nicht veröffentlicht. Datum der Fassung: 12.12.2026.

## Änderungen in dieser Fassung

- Die Taster SW2 und SW3 (Omron B3F-3152) haben einen neuen Footprint. Ihre Pins 3 und 4 sind mit GND verbunden. Die Leiterbahn ESP_EN ist dafür neu verlegt.
- Größere Pads an den durchkontaktierten Bohrungen und Schlitzen des XT60-Anschlusses J1, der DC-Buchse J2, der Abschirmung der USB-C-Buchse J3, des Lüfteranschlusses J10, der Stiftleisten JP2 und JP3 und der Sicherungshalter F1 und F3 bis F10, sodass der Restring mindestens 0,254 mm beträgt.
- Der Aufdruck auf der Platine ist englisch. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen sind nicht gedruckt.

## Firmware

Der Ordner [`firmware/`](firmware/README.md#deutsch) enthält WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images. Die Status-LEDs dieser Platine schaltet nur der Schiebeschalter SW1; die Firmware dimmt sie nicht. Mit dem Jumper JP2 in Stellung 2-3 schaltet die Firmware den 5-V-Wandler ab, solange die LEDs aus sind (Relaisfunktion von WLED, GPIO 38).

## Schaltung

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

## Offene Punkte

Die Fassung ist nicht in Hardware getestet. Diese Variante wird nicht weiterentwickelt: Fehler, die auf der [Max](../../Max/README.md#deutsch) gefunden und behoben werden, werden auf dieser Variante nicht behoben.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max-Eco_V2.6_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Eco_V2.6_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max-Eco_V2.6_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Eco_V2.6_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |

</details>
