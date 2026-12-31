<img src="../images/banner/multi-controller.jpg" width="100%" alt="Multi-Controller">

# Multi-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The Multi-Controller controls devices by radio (433 and 868 MHz), by infrared, by DMX512 and with a relay. It is operated from Home Assistant. The firmware is ESPHome.

> [!WARNING]
> **Prototypes, work in progress.** No revision has been tested in hardware; all of them have the status design. The ready-made firmware images are built but have not yet been tested on real hardware.

## Variants

<table>
<tr>
<td width="50%" valign="top">
<a href="Pro/"><img src="../images/tiles/multi-controller-pro.jpg" width="100%" alt="3D: Pro"></a><br>
<b><a href="Pro/">Pro</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Soldered ESP32-S3 module, LAN with Power over Ethernet; separate DMX ports for input and output<br>
<sub>Newest revision: V3.1.5</sub>
</td>
<td width="50%" valign="top">
<b>Multi-Controller without LAN and PoE</b><br>
In planning. There are no files yet.
</td>
</tr>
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

Functions, technical data and all revisions are on the page of the [Pro](Pro/README.md).

## Former name

Until 2026-12-30 the Multi-Controller Pro was called IR-RF-Controller Pro. Its folder was moved from `IR-RF-Controller/Pro` to [`Multi-Controller/Pro`](Pro/). The revisions V3.0.0 to V3.1.3 have not been changed. Their board files, images, enclosures and pages still carry the former name.

The boards of the family [IR-RF-Controller](../IR-RF-Controller/README.md) keep their name.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders contain ESPHome configurations and my own ESPHome components; for these files the GNU General Public License version 3 (GPLv3) applies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Multi-Controller

Der Multi-Controller steuert Geräte über Funk (433 und 868 MHz), über Infrarot, über DMX512 und mit einem Relais. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Prototypen, Work in Progress.** Keine Fassung ist in Hardware getestet; alle haben den Status Entwurf. Die fertigen Firmware-Images sind gebaut, aber noch nicht auf echter Hardware getestet.

## Varianten

<table>
<tr>
<td width="50%" valign="top">
<a href="Pro/README.md#deutsch"><img src="../images/tiles/multi-controller-pro.jpg" width="100%" alt="3D: Pro"></a><br>
<b><a href="Pro/README.md#deutsch">Pro</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Aufgelötetes ESP32-S3-Modul, LAN mit Power over Ethernet; getrennte DMX-Anschlüsse für Eingang und Ausgang<br>
<sub>Neueste Fassung: V3.1.5</sub>
</td>
<td width="50%" valign="top">
<b>Multi-Controller ohne LAN und PoE</b><br>
In Planung. Es gibt noch keine Dateien.
</td>
</tr>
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

Funktionen, technische Daten und alle Fassungen stehen auf der Seite der [Pro](Pro/README.md#deutsch).

## Früherer Name

Bis zum 30.12.2026 hieß der Multi-Controller Pro „IR-RF-Controller Pro“. Sein Ordner ist von `IR-RF-Controller/Pro` nach [`Multi-Controller/Pro`](Pro/README.md#deutsch) umgezogen. Die Fassungen V3.0.0 bis V3.1.3 sind nicht geändert. Ihre Platinendateien, Bilder, Gehäuse und Seiten tragen noch den früheren Namen.

Die Platinen der Familie [IR-RF-Controller](../IR-RF-Controller/README.md#deutsch) behalten ihren Namen.

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../README.md#deutsch)). Die Ordner `firmware` enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten; für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).

</details>
