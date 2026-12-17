# Thread Border Router

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: alpha, in development.** This board is a design, and no firmware exists for it yet. The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="images/Thread-Border-Router_V1.1_3d.png" alt="3D view of the Thread Border Router V1.1" width="640">

*3D view of V1.1. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

The Thread Border Router is a board that connects a Thread network with the home network over Ethernet or Wi-Fi. It is designed to work as a stand-alone border router, for example next to or instead of a radio stick that needs border router software on a separate computer. The board can be supplied through USB-C or through Power over Ethernet.

## Revisions

| Revision | Date | Status | Available here |
|---|---|---|---|
| [V1.0](V1.0/README.md) | 2026-12-12 | design (alpha, in development) | manufacturing data for JLCPCB and for other manufacturers, schematic; assembly drawing (coming soon); no firmware and no enclosure yet |
| [V1.1](V1.1/README.md) | 2026-12-17 | design (alpha, in development) | manufacturing data for JLCPCB and for other manufacturers, schematic, assembly drawing, firmware (built, not yet run on a board), enclosure | smaller board, antennas at opposite edges, corrected fallback from PoE to USB-C, capacitors per data sheet |

Board size: V1.0 82.6 × 58.4 mm, V1.1 60 × 64 mm.

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Thread Border Router

**Status: Alpha, in Entwicklung.** Diese Platine ist ein Entwurf, und für sie gibt es noch keine Firmware. Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="images/Thread-Border-Router_V1.1_3d.png" alt="3D-Ansicht des Thread Border Routers V1.1" width="640">

*3D-Ansicht der V1.1. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

Der Thread Border Router ist eine Platine, die ein Thread-Netz über Ethernet oder WLAN mit dem Heimnetz verbindet. Sie ist als eigenständiger Border Router ausgelegt, zum Beispiel neben oder anstelle eines Funk-Sticks, der eine Border-Router-Software auf einem eigenen Rechner braucht. Die Platine wird über USB-C oder über Power over Ethernet versorgt.

## Fassungen

| Fassung | Datum | Status | Hier vorhanden |
|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 12.12.2026 | Entwurf (Alpha, in Entwicklung) | Fertigungsdaten für JLCPCB und für andere Hersteller, Schaltplan; Bestückungsplan (folgt); noch keine Firmware und kein Gehäuse |
| [V1.1](V1.1/README.md#deutsch) | 17.12.2026 | Entwurf (Alpha, in Entwicklung) | Fertigungsdaten für JLCPCB und für andere Hersteller, Schaltplan, Bestückungsplan, Firmware (übersetzt, noch auf keiner Platine gelaufen), Gehäuse | kleinere Platine, Antennen an gegenüberliegenden Kanten, korrigierter Rückfall von PoE auf USB-C, Kondensatoren nach Datenblatt |

Größe der Platine: V1.0 82,6 × 58,4 mm, V1.1 60 × 64 mm.

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
