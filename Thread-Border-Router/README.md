<img src="../images/banner/thread-border-router.jpg" width="100%" alt="Thread Border Router">

# Thread Border Router

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The Thread Border Router is a board that connects a Thread network with the home network over Ethernet or Wi-Fi. It is designed to work as a stand-alone border router, for example next to or instead of a radio stick that needs border router software on a separate computer. The board can be supplied through USB-C or through Power over Ethernet.

> [!WARNING]
> **Status: alpha, in development.** This board is a design. The firmware is built, but it has not run on a board yet. The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Manufacturing is not recommended for V1.1.** The reason is on the page of this revision.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.3/README.md">V1.3</a></td><td align="center">2026‑12‑27</td><td align="center"><img src="../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V1.3/schematic/">Schematic</a> · <a href="V1.3/manufacturing/README.md">Manufacturing data</a> · <a href="V1.3/firmware/README.md">Firmware</a> · <a href="V1.3/enclosure/README.md">Enclosure</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="images/Thread-Border-Router_V1.3_3d.png" alt="3D view of the Thread Border Router V1.3" width="640">

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view of V1.3. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

</details>

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V1.0](V1.0/README.md) | 2026‑12‑12 | <img src="../images/status/design.svg" height="20" alt="DESIGN"><br>alpha, in development | manufacturing data for JLCPCB and for other manufacturers, schematic; assembly drawing (coming soon); no firmware and no enclosure yet | first revision |
| [V1.1](V1.1/README.md) | 2026‑12‑17 | <img src="../images/status/design.svg" height="20" alt="DESIGN"><br>alpha, in development<br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, schematic, assembly drawing, firmware (built, not yet run on a board), enclosure | manufacturing not recommended, see the page; smaller board, antennas at opposite edges, corrected fallback from PoE to USB-C, capacitors per data sheet |
| [V1.2](V1.2/README.md) | 2026‑12‑26 | <img src="../images/status/design.svg" height="20" alt="DESIGN"><br>alpha, in development | manufacturing data for JLCPCB and for other manufacturers, schematic, assembly drawing, firmware (built, not yet run on a board), enclosure | two connections in the Ethernet part corrected, input current limit 1.0 A, capacitors with a higher temperature rating, firmware with watchdog and return to the previous version |
| [V1.3](V1.3/README.md) | 2026‑12‑27 | <img src="../images/status/design.svg" height="20" alt="DESIGN"><br>alpha, in development | manufacturing data for JLCPCB and for other manufacturers, schematic, assembly drawing, firmware (built, not yet run on a board), enclosure | as V1.2; larger distance of the copper areas to the unused pins 7 and 8 of the RJ45 socket |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

Board size: V1.0 82.6 × 58.4 mm, V1.1 to V1.3 60 × 64 mm.

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Thread Border Router

Der Thread Border Router ist eine Platine, die ein Thread-Netz über Ethernet oder WLAN mit dem Heimnetz verbindet. Sie ist als eigenständiger Border Router ausgelegt, zum Beispiel neben oder anstelle eines Funk-Sticks, der eine Border-Router-Software auf einem eigenen Rechner braucht. Die Platine wird über USB-C oder über Power over Ethernet versorgt.

> **⚠️ Warnung**
>
> **Status: Alpha, in Entwicklung.** Diese Platine ist ein Entwurf. Die Firmware ist gebaut, lief aber noch auf keiner Platine. Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Von der Fertigung wird abgeraten: V1.1.** Der Grund steht auf der Seite dieser Fassung.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.3/README.md#deutsch">V1.3</a></td><td align="center">27.12.2026</td><td align="center"><img src="../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V1.3/schematic/">Schaltplan</a> · <a href="V1.3/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V1.3/firmware/README.md#deutsch">Firmware</a> · <a href="V1.3/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="images/Thread-Border-Router_V1.3_3d.png" alt="3D-Ansicht des Thread Border Routers V1.3" width="640">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht der V1.3. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

</details>

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 12.12.2026 | <img src="../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Schaltplan; Bestückungsplan (folgt); noch keine Firmware und kein Gehäuse | erste Fassung |
| [V1.1](V1.1/README.md#deutsch) | 17.12.2026 | <img src="../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Schaltplan, Bestückungsplan, Firmware (übersetzt, noch auf keiner Platine gelaufen), Gehäuse | Fertigung nicht empfohlen, siehe Seite; kleinere Platine, Antennen an gegenüberliegenden Kanten, korrigierter Rückfall von PoE auf USB-C, Kondensatoren nach Datenblatt |
| [V1.2](V1.2/README.md#deutsch) | 26.12.2026 | <img src="../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Schaltplan, Bestückungsplan, Firmware (übersetzt, noch auf keiner Platine gelaufen), Gehäuse | zwei Verbindungen im Ethernet-Teil berichtigt, Strombegrenzung der Eingänge 1,0 A, Kondensatoren mit höherer Temperaturgrenze, Firmware mit Watchdog und Rückkehr zur vorherigen Fassung |
| [V1.3](V1.3/README.md#deutsch) | 27.12.2026 | <img src="../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Schaltplan, Bestückungsplan, Firmware (übersetzt, noch auf keiner Platine gelaufen), Gehäuse | wie V1.2; größerer Abstand der Kupferflächen zu den unbenutzten Stiften 7 und 8 der RJ45-Buchse |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Größe der Platine: V1.0 82,6 × 58,4 mm, V1.1 bis V1.3 60 × 64 mm.

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
