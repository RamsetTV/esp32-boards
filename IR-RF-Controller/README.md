<img src="../images/banner/ir-rf-controller.jpg" width="100%" alt="IR-RF-Controller, picture: preview of the new board V2.9.0 from the design">

# IR-RF-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The IR-RF-Controller controls devices by radio (433 and 868 MHz) and by infrared. It is operated from Home Assistant. The firmware is ESPHome.

## New board, in planning

<table>
<tr>
<td width="50%" valign="top">
<img src="../images/tiles/ir-rf-controller.jpg" width="100%" alt="3D: IR-RF-Controller V2.9.0, preview from the design"><br>
<b>IR-RF-Controller V2.9.0</b><br>
<img src="../images/status/in-planning.svg" height="20" alt="IN PLANNING"><br>
Radio (433 and 868 MHz) and infrared with 8 LEDs, soldered ESP32 module, supply through USB-C, 56 x 50 mm. No DMX512, no relay and no expansion header.<br>
<sub>The picture is a preview from the design and can still change. The board is not tested in hardware. Its files follow with the publication.</sub>
</td>
</tr>
</table>

> [!NOTE]
> **Boards with DMX512:** the former IR-RF-Controller Pro is now called [Multi-Controller Pro](../Multi-Controller/Pro/README.md). All its revisions are in the folder [`Multi-Controller/`](../Multi-Controller/README.md).

## Discontinued variant

The Dev is not recommended for new builds. Its files stay online.

> [!WARNING]
> **Prototypes, work in progress.** Only revision V1.1.0 is verified in hardware (partly). It has faults; they are listed on the page of the [Dev](Dev/README.md#known-issues) and are corrected in the newer revisions. All other revisions of the Dev have the status design.

<table>
<tr>
<td width="50%" valign="top">
<a href="Dev/"><img src="../images/tiles/ir-rf-controller-dev.jpg" width="100%" alt="3D: Dev"></a><br>
<b><a href="Dev/">Dev</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"> <img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br>
Plug-in ESP32 DevKitC (38 pins), radio, infrared, DMX512 and relay, supply through USB-C<br>
<sub>Last revision: V2.8.3<br>V1.1.0 is partly tested and has known faults.</sub>
</td>
</tr>
</table>

<table>
<tr><td colspan="5"><b>Status marks</b></td></tr>
<tr>
<td width="20%" align="center" valign="top"><img src="../images/status/in-planning.svg" height="20" alt="IN PLANNING"><br><sub>Design in progress, files follow.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<a name="revisions" id="revisions"></a><a name="known-issues" id="known-issues"></a><a name="what-has-been-tested-on-v11" id="what-has-been-tested-on-v11"></a><a name="what-has-been-tested-on-v110" id="what-has-been-tested-on-v110"></a>

On the page of the Dev: [revisions](Dev/README.md#revisions), [known issues](Dev/README.md#known-issues), [what has been tested on V1.1.0](Dev/README.md#what-has-been-tested-on-v110).

<details>
<summary><b>Names changed, older links</b></summary>

**Name changed on 2026-12-30.** The folder `Pro/` was moved to [`Multi-Controller/Pro/`](../Multi-Controller/Pro/), and the board is now called Multi-Controller Pro. Older links to the folders of its revisions no longer work.

**Names changed on 2026-12-10.** The revisions were grouped by variant: the folder [`Dev/`](Dev/) contains the revisions V1.1.0 to V2.8.3 with a plug-in ESP32 DevKit (IR-RF-Controller Dev, formerly "IR-RF-Controller"), and the folder [`Pro/`](../Multi-Controller/Pro/) contained the revisions V3.0.0 to V3.1.3 with a soldered ESP32-S3 module (IR-RF-Controller Pro, formerly the folder `V3.0-Pro`). Older links to the folders `V1.1` to `V2.6` and `V3.0-Pro` no longer work. The text printed on the boards and the manufacturing files of the revisions V1.1.0 to V2.8.0, as well as the schematic PDFs of V1.1.0 to V2.6.0, carry the name "IR-RF-Controller" without the addition "Dev".

</details>

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders contain ESPHome configurations and my own ESPHome components; for these files the GNU General Public License version 3 (GPLv3) applies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller

Der IR-RF-Controller steuert Geräte über Funk (433 und 868 MHz) und über Infrarot. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome.

## Neue Platine, in Planung

<table>
<tr>
<td width="50%" valign="top">
<img src="../images/tiles/ir-rf-controller.jpg" width="100%" alt="3D: IR-RF-Controller V2.9.0, preview from the design"><br>
<b>IR-RF-Controller V2.9.0</b><br>
<img src="../images/status/in-planning.svg" height="20" alt="IN PLANNING"><br>
Funk (433 und 868 MHz) und Infrarot mit 8 LEDs, aufgelötetes ESP32-Modul, Versorgung über USB-C, 56 x 50 mm. Kein DMX512, kein Relais und kein Erweiterungsanschluss.<br>
<sub>Das Bild ist eine Vorschau aus dem Entwurf und kann sich noch ändern. Die Platine ist nicht in Hardware getestet. Ihre Dateien folgen mit der Veröffentlichung.</sub>
</td>
</tr>
</table>

> **Platinen mit DMX512:** Der frühere IR-RF-Controller Pro heißt jetzt [Multi-Controller Pro](../Multi-Controller/Pro/README.md#deutsch). Alle seine Fassungen liegen im Ordner [`Multi-Controller/`](../Multi-Controller/README.md#deutsch).

## Eingestellte Variante

Die Dev ist für Neubauten nicht empfohlen. Ihre Dateien bleiben online.

> **⚠️ Warnung**
>
> **Prototypen, Work in Progress.** Nur die Fassung V1.1.0 ist in Hardware geprüft (teilweise). Sie hat Fehler; sie stehen auf der Seite der [Dev](Dev/README.md#deutsch) und sind in den neueren Fassungen korrigiert. Alle anderen Fassungen der Dev haben den Status Entwurf.

<table>
<tr>
<td width="50%" valign="top">
<a href="Dev/README.md#deutsch"><img src="../images/tiles/ir-rf-controller-dev.jpg" width="100%" alt="3D: Dev"></a><br>
<b><a href="Dev/README.md#deutsch">Dev</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"> <img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br>
Gestecktes ESP32 DevKitC (38 Pin), Funk, Infrarot, DMX512 und Relais, Versorgung über USB-C<br>
<sub>Letzte Fassung: V2.8.3<br>V1.1.0 ist teilweise geprüft und hat bekannte Fehler.</sub>
</td>
</tr>
</table>

<table>
<tr><td colspan="5"><b>Statusmarken</b></td></tr>
<tr>
<td width="20%" align="center" valign="top"><img src="../images/status/in-planning.svg" height="20" alt="IN PLANNING"><br><sub>Entwurf in Arbeit, Dateien folgen.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="20%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die Fassungen, die bekannten Fehler der V1.1.0 und die Testergebnisse stehen auf der Seite der [Dev](Dev/README.md#deutsch).

<details>
<summary><b>Umbenennungen, ältere Links</b></summary>

**Umbenennung am 30.12.2026.** Der Ordner `Pro/` ist nach [`Multi-Controller/Pro/`](../Multi-Controller/Pro/README.md#deutsch) umgezogen, und die Platine heißt jetzt Multi-Controller Pro. Ältere Links auf die Ordner ihrer Fassungen funktionieren nicht mehr.

**Umbenennung am 10.12.2026.** Die Fassungen wurden nach Varianten geordnet: Der Ordner [`Dev/`](Dev/README.md#deutsch) enthält die Fassungen V1.1.0 bis V2.8.3 mit gestecktem ESP32 DevKit (IR-RF-Controller Dev, früher „IR-RF-Controller“), und der Ordner [`Pro/`](../Multi-Controller/Pro/README.md#deutsch) enthielt die Fassungen V3.0.0 bis V3.1.3 mit aufgelötetem ESP32-S3-Modul (IR-RF-Controller Pro, früher der Ordner `V3.0-Pro`). Ältere Links auf die Ordner `V1.1` bis `V2.6` und `V3.0-Pro` funktionieren nicht mehr. Der Aufdruck auf den Platinen und die Fertigungsdateien der Fassungen V1.1.0 bis V2.8.0 sowie die Schaltplan-PDF der Fassungen V1.1.0 bis V2.6.0 tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“.

</details>

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../README.md#deutsch)). Die Ordner `firmware` enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten; für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).

</details>
