<a name="enclosure-for-the-dmx-nano-lan-v13" id="enclosure-for-the-dmx-nano-lan-v13"></a>

# Enclosure for the DMX Nano LAN V1.3.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [DMX Nano LAN V1.3.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. 3 screws M3 × 16 hold the three parts together. One further screw Neutrik A-SCREW-1-8 fastens the XLR socket to the front wall. The base has wall tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print.

<p>
  <img src="DMX-Nano-LAN_V1.3.0_enclosure_open.png" alt="Assembled enclosure of the DMX Nano LAN V1.3.0 with a semi-transparent lid" width="49%">
  <img src="DMX-Nano-LAN_V1.3.0_enclosure_front.png" alt="Closed enclosure of the DMX Nano LAN V1.3.0, seen from the front" width="49%">
</p>

*3D view of the design, not a photo: assembled with a semi-transparent lid (left) and closed, seen from the front (right).*

<img src="DMX-Nano-LAN_V1.3.0_enclosure_3d.png" alt="Exploded view: base, board and lid of the enclosure for the DMX Nano LAN V1.3.0" width="640">

*Exploded view: base, board with parts, lid. Rendered from the STL files of this folder and from the placement plan of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `dmx_nano_lan_base.stl` | 1 | Base. The board lies on its 3 spacers and 5 support posts. |
| `dmx_nano_lan_lid.stl` | 1 | Lid with the screw posts, the front panel of the XLR socket, the supports above and behind the connectors, the light wells, the shaft above JP1 and the openings. |
| `dmx_plunger.stl` | 1 | Button extension for the push button SW1 (BOOT). A pin through a hole in the lid. |
| `dmx_nano_lan_light_pipe.stl` | 2 (optional) | Light guide for the light wells above the two LEDs, printed from clear filament. Without it the LEDs are seen through the open wells. |
| `dmx_nano_lan_lid_high.stl` | 1 (optional) | High lid instead of the standard lid, see [High lid](#high-lid-optional). |
| `dmx_plunger_high.stl` | 1 (optional) | Button extension for the high lid. |
| `dmx_nano_lan_light_pipe_high.stl` | 2 (optional) | Light guide for the high lid. |

Further parts: 3 socket head cap screws M3 × 16 (ISO 4762) for the board; 1 screw Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, pan head) for the XLR socket, alternatively 1 tapping screw DIN 7981 ST2.9 × 9.5 with pan head; screws for the wall tabs.

## Properties of this board revision

- **Front wall:** the XLR3 socket J2 and the RJ45 socket J4. The rear wall carries the USB-C port J1.
- **XLR socket J2 (XLR3):** the flange of the socket lies 4.885 mm behind the edge of the board and therefore inside the enclosure. The front wall is the front panel of the socket, as in the rear mounting of the manufacturer (Neutrik): in front of the flange the wall is 2.0 mm thick, with a gap of 0.2 mm to the flange. The slot in the panel around the front of the socket has a diameter of 22.6 mm (Neutrik panel cutout: at least 22 mm); it is open downwards, because the lid is put on from above. The front of the socket protrudes 0.5 mm from the panel. In front of the panel the wall has a pocket of 24 mm for the plug, 5.5 mm deep. A stop plate 4.2 mm thick behind the socket takes the insertion force (gap 0.3 mm), and a rib on the top of the socket takes lever forces upwards (gap 0.3 mm).
- **Screw for the XLR socket:** the flange has two ears with holes on a diagonal (19.8 × 19.8 mm). The upper left ear (seen from the front) is screwed to the front panel: a screw Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, the mounting screw that Neutrik names for these sockets) goes from the front through a hole of 3.2 mm in the panel into the ear and cuts its thread there. A common alternative is a tapping screw DIN 7981 ST2.9 × 9.5 with pan head. The screw head lies in the pocket. The screw is only tightened until the head rests on the panel. Tightened further, it would pull the flange across the gap of 0.2 mm against the panel and load the solder joints of the socket. The lower right ear lies 2.6 mm above the board, below the front of the socket. A panel there would have to pass through the front of the socket when the lid is put on from above, and the base does not reach over the board. The lower right ear therefore stays free.
- **Release lever (PUSH):** the lever lies free at the front, in the pocket in front of the panel, 1.1 mm behind the outer face of the wall. It does not protrude from the enclosure. Above the lever the pocket and the top of the lid are open from 6.2 mm left to 9 mm right of the socket axis, so that a finger reaches the lever from the front and from above. A gap of 11 mm in the panel leaves room for the arm of the lever.
- **RJ45 socket J4:** in the front wall, beside the XLR socket. The opening leaves the whole front face of the socket free, with both LEDs visible (up to 14.3 mm above the board). Below the latch of the plug the wall of the base is lowered to 4 mm below the top side of the board over a width of 8 mm. Two ribs from the lid lie on the top of the socket (gap 0.25 mm; near the front they stay above the shield springs and are joined to the wall above the opening), and a block 3 mm thick behind the socket takes the insertion force (gap 0.25 mm, 2.8 mm above the board, clear of the parts behind it). Ribs, block and wall form one frame.
- **USB-C port J1:** in the rear wall. The opening is only as large as the metal shell of the socket (9.7 mm wide, up to 3.7 mm above the board). A rib from the lid lies on the shell (gap 0.29 mm at the datasheet height), and stepped blocks from the lid behind the socket take the insertion force (gap 0.25 mm; 0.8 mm above the pin pads, 1.8 mm above the small parts behind them). Rib and blocks form one frame with the wall.
- **Push button SW1 (BOOT):** pressed with the button extension through a hole of 5.4 mm in the lid.
- **LEDs LED1 and LED2:** the two LEDs lie only 2.9 mm apart. Each LED has its own light well with a bore of 1.9 mm; between the two bores the lid keeps a web of 1.0 mm. The wells reach from the lid down to 2.6 mm above the board and keep the light of the two LEDs apart. The light guides of this board are thinner than on the other DMX boards (stem 1.6 mm, foot 2.6 mm).
- **Jumper JP1 (termination):** the lid has a shaft above JP1. The printed wall of the shaft (1.6 mm) reaches from the lid down to 1.5 mm above the board, so a jumper can only fall back onto its header. The shaft leaves about 2 mm of space for pliers on each side; its left side is the wall of the enclosure. Above the transceiver U11 the wall ends 3.1 mm above the board.
- **Markings (engraved, 0.6 mm deep):** the front of the base carries `DMX ISO` below J2. ISO means that the DMX port is electrically isolated from the rest of the board. The isolation interrupts ground loops; it is not an isolation for mains voltage. Next to the shaft above JP1 the lid shows `TERM 120R`, `JMP:ON` and `OPEN:OFF`: with the jumper fitted the termination of 120 Ω is on, without the jumper it is off.
- **Wi-Fi antenna:** the module ESP32-C3-MINI-1 lies in the upper right corner of the board, with its antenna at the right edge. The right wall is about 1.2 mm away from the module. There is no ventilation slot, rib or post above the antenna, and no metal screw is closer than 20 mm to it (wall tabs and mounting holes).
- **Ventilation:** 23 slots in the lid and two rows with 26 slots each in the walls, together about 1650 mm². All slots are 2 mm wide. The lower row in the walls ends 20 mm above the board and mainly lets air in; the upper row (22.5 to 27 mm above the board) and the lid let it out. I left the lid closed above the isolation barrier of the DMX port (transceiver U11, DC/DC converter U12, capacitor C47 and the gap in the copper), above the RJ45 socket and above the antenna, so that dust or drops do not fall directly onto these places. No slot is closer to the parts and conductors on the cable side of the PoE supply than in the first version of this enclosure.

Outer dimensions of the enclosure: 73.8 × 68.6 mm without the wall tabs; with the wall tabs 97.8 mm in width and 80.6 mm in depth. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `dmx_nano_lan_base.stl` | Design |
| `dmx_nano_lan_lid.stl` | Design |
| `dmx_plunger.stl` | Design |
| `dmx_nano_lan_light_pipe.stl` | Design |
| `dmx_nano_lan_lid_high.stl` | Design |
| `dmx_plunger_high.stl` | Design |
| `dmx_nano_lan_light_pipe_high.stl` | Design |

No file in this folder is verified by a print.

## Heat

**Calculated:** the power loss in the enclosure is about 2.2 W in normal operation (sending DMX into a terminated line, average Wi-Fi traffic, supply over PoE). A simple model (heat transfer through the walls, air flow through the slots, lid on top) gives a thermal resistance of about 8.0 K/W, 10.4 K/W in a pessimistic case. The air inside is then about 18 K warmer than the room, 24 K in the pessimistic case. The recommended room temperature is at most 17 °C (pessimistic case), in the normal case of the model 23 °C; the limiting part is the USB-C socket J1, see the note on the thermal calculation in the [board description](../README.md). The model does not count the upper row of slots as an outlet and does not include the friction in the narrow slots; the friction alone would raise the values by about 2 to 5 K. The slots must stay free.

**Measured:** nothing yet. I have not measured any temperature.

## High lid (optional)

For warmer rooms I designed a second lid that is 10 mm higher. It fits the same base and the same screws; only the lid, the button extension and the light guides are replaced. The enclosure is then 50.6 mm high, the inner height is 39 mm above the top side of the board.

- **Ventilation:** the upper row of slots in the walls reaches from 22.5 to 37 mm above the board, together about 2170 mm² of openings instead of about 1650 mm². All slots are 2 mm wide. As in the standard lid, there is no slot above the isolation barrier of the DMX port (U11, U12, C47 and the gap in the copper). No slot is closer to the cable side of the PoE supply than in the standard lid.
- **Button extension:** 10 mm longer. A sleeve below the lid guides it over the additional length.
- **Light guides:** 10 mm longer. They are slender; a slow print speed helps. The LEDs are also visible without them.
- **Jumper shaft:** 10 mm deeper, the opening is unchanged. The top of the header lies about 30 mm below the outer face of the lid; long-nose pliers are needed.
- **Release lever (PUSH):** pressed from the front as before; from above it lies 10 mm deeper.

**Calculated, not measured:** the thermal resistance falls from 8.0 to 7.0 K/W, in the pessimistic case from 10.4 to 9.1 K/W. The room temperature at which every part still has at least 5 K to its maximum rating rises from about 23 to 25 °C, in the pessimistic case from about 17 to 20 °C. The model does not count the upper row of slots as an outlet; counted, the values for the high lid would be about 27 and 23 °C. The friction in the narrow slots is not included and would lower all values by about 1 to 5 K.

```
openscad -o dmx_nano_lan_lid_high.stl -D "part=\"lid\"" -D "board=\"nano_lan\"" -D "extra_h=10" dmx_gehaeuse.scad
openscad -o dmx_plunger_high.stl -D "part=\"plunger\"" -D "board=\"nano_lan\"" -D "extra_h=10" dmx_gehaeuse.scad
openscad -o dmx_nano_lan_light_pipe_high.stl -D "part=\"light_pipe\"" -D "board=\"nano_lan\"" -D "extra_h=10" dmx_gehaeuse.scad
```

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA is not suitable: parts of the board reach up to about 80 °C (calculated), and PLA softens at that temperature. PETG is only suitable for use at room temperature, away from sunlight and other heat sources (its softening temperature is lower).
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The button extension and the light guides are printed standing upright. The light guides are small (stem 1.6 mm); a slow print speed helps.
- The shaft, the light wells, the XLR front panel, the screw posts and the connector supports stand on the inner side of the lid top. They are printed together with the lid.
- The lower faces of the connector supports lie on layer boundaries (layer height 0.2 mm, first layer 0.25 mm), counted from the screw posts. The printed gaps above the connectors therefore match the model (0.25 to 0.30 mm).
- The base and the lid are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. Two auxiliary layers of 0.2 mm above each recess for a screw head in the base allow printing without support structures.

## Assembly

1. The board is placed on the spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid above SW1. Its collar prevents it from falling out. If used, the light guides are inserted from the inside into the light wells.
3. The lid is placed over the board from above. The slot of the front panel slides over the front of the XLR socket, and the release lever passes through the pocket.
4. 3 socket head cap screws M3 × 16 are screwed from below through the base and the board into the screw posts of the lid. The screw heads lie 0.4 mm deep in the recesses of the base.
5. One screw A-SCREW-1-8 (or DIN 7981 ST2.9 × 9.5) is screwed from the front through the front panel into the upper left ear of the XLR socket. It is only tightened until the head rests on the panel.
6. The enclosure is fastened to the wall with the tabs of the base (holes 4.5 mm with countersinks for countersunk screws with a diameter of 4 mm).

To open the enclosure, the XLR screw is removed first, then the screws M3 × 16 from below.

The plated mounting holes of the board are connected to GND, so the screws in them are connected with each other through the board. The enclosure must not be mounted on a metal plate that touches several screws.

## Operation with the lid mounted

- XLR plugs are inserted through the front wall and released with the lever PUSH.
- The RJ45 socket and the USB-C port are accessible from outside.
- The push button SW1 (BOOT) is pressed with the button extension.
- The LEDs are visible through the light wells.
- The termination jumper JP1 is set through its shaft with long-nose pliers. A fitted jumper lies about 20 mm below the outer face of the lid, with the high lid about 30 mm.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`dmx_gehaeuse.scad` contains the enclosures of the DMX Nano USB, the DMX Mini USB and the DMX Mini LAN (revisions V1.0.0 to V1.2.0; record `mini_lan_v11` for the DMX Mini LAN V1.1.0 and V1.2.0) and of the DMX Nano LAN V1.0.0 and V1.1.0 (record `nano_lan`) as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls and the supports of the connectors by connector type (XLR, RJ45, USB-C). The comments in both files are in English; some identifiers of the library are German. Each board is one data record in the source file; a further board needs one more record. The boards of revision V1.2.0 have the same outline and the same part positions where they matter for the enclosure; the same records apply.

The variable `board` selects the board, the variable `part` the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `dmx_nano_lan_base.stl` |
| `"lid"` | lid (in print orientation) | `dmx_nano_lan_lid.stl` |
| `"plunger"` | button extension | `dmx_plunger.stl` |
| `"light_pipe"` | light guide (with `board="nano_lan"`: the thin version) | `dmx_nano_lan_light_pipe.stl` |

The default `"all"` shows an overview and is not intended for printing.

```
openscad -o dmx_nano_lan_base.stl -D "part=\"base\"" -D "board=\"nano_lan\"" dmx_gehaeuse.scad
openscad -o dmx_nano_lan_lid.stl -D "part=\"lid\"" -D "board=\"nano_lan\"" dmx_gehaeuse.scad
openscad -o dmx_plunger.stl -D "part=\"plunger\"" dmx_gehaeuse.scad
openscad -o dmx_nano_lan_light_pipe.stl -D "part=\"light_pipe\"" -D "board=\"nano_lan\"" dmx_gehaeuse.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base, lid, button extension and light guides were checked against the board with all part bodies and against the plugs: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.2 mm (XLR flange, LEDs below the light guides). Each support above or behind a connector was checked as a block down from the lid against the nearest part bodies.
- The positions of the parts in this check come from the placement plan of the board. Manufacturing data of the board did not exist yet.
- The dimensions of the XLR socket come from the dimension drawings of the manufacturer (about ±0.2 mm). The front panel was also checked against the 3D models of the manufacturer (socket, inserted plug, pressed release lever, screw, screwdriver, finger on the lever): no body touches the enclosure. The stop plate and the rib were confirmed on the printed enclosure of the IR-RF-Controller V1.1.0 with the same socket NC3FAH1. The front panel with the screw is new and not verified by a print.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the placement plan and the datasheets. They were not measured on a board.
- Only the upper left ear of the XLR socket is screwed; the lower right ear stays free.
- Espressif recommends a free space of 15 mm around the antenna of the module. On the right side the wall of the enclosure is about 1.2 mm away from the module, as on the other DMX enclosures. The influence on the Wi-Fi range was not measured.
- The gaps behind the connectors are based on the maximum lengths in the datasheets; with shorter real parts the gap is larger.
- The screws M3 × 16 cut their own thread in the screw posts of the lid, the XLR screw in the ear of the socket.
- Neutrik gives no panel thickness for these sockets. The 2.0 mm of the front panel are derived from the travel of the release lever and the length of the screw.
- The heat in the enclosure is only estimated. No temperature was measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-dmx-nano-lan-v13" id="gehäuse-für-den-dmx-nano-lan-v13"></a>

# Gehäuse für den DMX Nano LAN V1.3.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [DMX Nano LAN V1.3.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. 3 Schrauben M3 × 16 halten die drei Teile zusammen. Eine weitere Schraube Neutrik A-SCREW-1-8 hält die XLR-Buchse an der Frontwand. Der Boden hat Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft.

<p>
  <img src="DMX-Nano-LAN_V1.3.0_enclosure_open.png" alt="Zusammengebautes Gehäuse des DMX Nano LAN V1.3.0 mit halb durchsichtigem Deckel" width="49%">
  <img src="DMX-Nano-LAN_V1.3.0_enclosure_front.png" alt="Geschlossenes Gehäuse des DMX Nano LAN V1.3.0 von vorn" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: zusammengebaut mit halb durchsichtigem Deckel (links) und geschlossen von vorn (rechts).*

<img src="DMX-Nano-LAN_V1.3.0_enclosure_3d.png" alt="Explosionsansicht: Boden, Platine und Deckel des Gehäuses für den DMX Nano LAN V1.3.0" width="640">

*Explosionsansicht: Boden, Platine mit Bauteilen, Deckel. Gerendert aus den STL-Dateien dieses Ordners und aus dem Bestückungsplan der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Design-Ausnahme) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `dmx_nano_lan_base.stl` | 1 | Boden. Die Platine liegt auf seinen 3 Abstandshaltern und 5 Stützen. |
| `dmx_nano_lan_lid.stl` | 1 | Deckel mit den Schraubdomen, der Frontplatte der XLR-Buchse, den Stützen auf und hinter den Anschlüssen, den Lichtschächten, dem Schacht über JP1 und den Öffnungen. |
| `dmx_plunger.stl` | 1 | Tasterverlängerung für den Taster SW1 (BOOT). Ein Stift durch ein Loch im Deckel. |
| `dmx_nano_lan_light_pipe.stl` | 2 (optional) | Lichtleiter für die Lichtschächte über den beiden LEDs, aus durchsichtigem Filament gedruckt. Ohne ihn sieht man die LEDs durch die offenen Schächte. |
| `dmx_nano_lan_lid_high.stl` | 1 (optional) | Hoher Deckel anstelle des Standarddeckels, siehe [Hoher Deckel](#hoher-deckel-optional). |
| `dmx_plunger_high.stl` | 1 (optional) | Tasterverlängerung für den hohen Deckel. |
| `dmx_nano_lan_light_pipe_high.stl` | 2 (optional) | Lichtleiter für den hohen Deckel. |

Weitere Teile: 3 Zylinderschrauben M3 × 16 (ISO 4762) für die Platine; 1 Schraube Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, Linsenkopf) für die XLR-Buchse, ersatzweise 1 Blechschraube DIN 7981 ST2,9 × 9,5 mit Linsenkopf; Schrauben für die Wandlaschen.

## Eigenschaften dieser Fassung der Platine

- **Frontwand:** die XLR3-Buchse J2 und die RJ45-Buchse J4. Die Rückwand trägt die USB-C-Buchse J1.
- **XLR-Buchse J2 (XLR3):** der Flansch der Buchse liegt 4,885 mm hinter der Platinenkante und damit im Gehäuse. Die Frontwand ist die Frontplatte der Buchse, wie beim Einbau von hinten nach Hersteller (Neutrik): vor dem Flansch ist die Wand 2,0 mm dick, mit 0,2 mm Spalt zum Flansch. Der Schlitz in der Frontplatte um die Front der Buchse hat 22,6 mm Durchmesser (Neutrik-Frontplattenausschnitt: mindestens 22 mm); er ist nach unten offen, weil der Deckel von oben aufgesetzt wird. Die Front der Buchse steht 0,5 mm aus der Frontplatte. Vor der Frontplatte hat die Wand eine Tasche von 24 mm für den Stecker, 5,5 mm tief. Eine 4,2 mm dicke Anschlagplatte hinter der Buchse nimmt die Steckkraft auf (Spalt 0,3 mm), eine Rippe auf dem Dach der Buchse Hebelkräfte nach oben (Spalt 0,3 mm).
- **Schraube der XLR-Buchse:** der Flansch hat zwei Ohren mit Löchern auf einer Diagonale (19,8 × 19,8 mm). Das von vorn gesehen linke obere Ohr ist an die Frontplatte geschraubt: eine Schraube Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, die Befestigungsschraube, die Neutrik für diese Buchsen nennt) geht von vorn durch ein Loch von 3,2 mm in der Frontplatte in das Ohr und schneidet dort ihr Gewinde. Eine übliche Alternative ist eine Blechschraube DIN 7981 ST2,9 × 9,5 mit Linsenkopf. Der Schraubenkopf liegt in der Tasche. Die Schraube wird nur angelegt, bis der Kopf auf der Frontplatte aufliegt, nicht festgezogen. Weiter angezogen, zöge sie den Flansch über den Spalt von 0,2 mm an die Frontplatte und belastete die Lötstellen der Buchse. Das rechte untere Ohr liegt 2,6 mm über der Platine unter der Front der Buchse. Eine Frontplatte dort müsste beim Aufsetzen des Deckels von oben durch die Front der Buchse, und der Boden reicht nicht über die Platine. Das rechte untere Ohr bleibt deshalb frei.
- **Entriegelung (PUSH):** der Hebel liegt vorn frei in der Tasche vor der Frontplatte, 1,1 mm hinter der Außenfläche der Wand. Er steht nicht über das Gehäuse hinaus. Über dem Hebel sind Tasche und Deckel von 6,2 mm links bis 9 mm rechts der Buchsenachse offen, damit ein Finger den Hebel von vorn und von oben erreicht. Ein Spalt von 11 mm in der Frontplatte lässt dem Arm des Hebels Platz.
- **RJ45-Buchse J4:** in der Frontwand neben der XLR-Buchse. Die Öffnung lässt die ganze Front der Buchse mit beiden LEDs frei (bis 14,3 mm über der Platine). Unter der Rastnase des Steckers ist die Wand des Bodens auf 8 mm Breite bis 4 mm unter die Platinenoberseite abgesenkt. Zwei Rippen vom Deckel liegen auf der Oberseite der Buchse (Spalt 0,25 mm; vorn bleiben sie über den Schirmfedern und sind dort mit der Wand über der Öffnung verbunden), ein 3 mm dicker Block hinter der Buchse nimmt die Steckkraft auf (Spalt 0,25 mm, 2,8 mm über der Platine, frei von den Bauteilen dahinter). Rippen, Block und Wand bilden einen Rahmen.
- **USB-C-Buchse J1:** in der Rückwand. Die Öffnung ist nur so groß wie das Blechgehäuse der Buchse (9,7 mm breit, bis 3,7 mm über der Platine). Eine Rippe vom Deckel liegt auf dem Blech (Spalt 0,29 mm bei Datenblatthöhe), gestufte Blöcke vom Deckel hinter der Buchse nehmen die Steckkraft auf (Spalt 0,25 mm; 0,8 mm über den Anschlusspads, 1,8 mm über den kleinen Bauteilen dahinter). Rippe und Blöcke bilden mit der Wand einen Rahmen.
- **Taster SW1 (BOOT):** wird mit der Tasterverlängerung durch ein Loch von 5,4 mm im Deckel gedrückt.
- **LEDs LED1 und LED2:** die beiden LEDs liegen nur 2,9 mm auseinander. Jede LED hat ihren eigenen Lichtschacht mit 1,9 mm Bohrung; zwischen den beiden Bohrungen bleibt im Deckel ein Steg von 1,0 mm. Die Schächte reichen vom Deckel bis 2,6 mm über die Platine und trennen das Licht der beiden LEDs. Die Lichtleiter dieser Platine sind dünner als bei den anderen DMX-Platinen (Stiel 1,6 mm, Fuß 2,6 mm).
- **Steckbrücke JP1 (Abschluss):** der Deckel hat einen Schacht über JP1. Die gedruckte Wand des Schachts (1,6 mm) reicht vom Deckel bis 1,5 mm über die Platine, eine Steckbrücke kann nur auf ihre Stiftleiste zurückfallen. Der Schacht lässt auf jeder Seite etwa 2 mm Platz für eine Zange; seine linke Seite ist die Gehäusewand. Über dem Transceiver U11 endet die Wand 3,1 mm über der Platine.
- **Beschriftung (vertieft, 0,6 mm):** die Vorderseite des Bodens trägt `DMX ISO` unter J2. ISO bedeutet, dass der DMX-Anschluss galvanisch vom Rest der Platine getrennt ist. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. Neben dem Schacht über JP1 steht auf dem Deckel `TERM 120R`, `JMP:ON` und `OPEN:OFF`: mit Steckbrücke ist der Abschluss von 120 Ω eingeschaltet, ohne Steckbrücke ist er aus.
- **WLAN-Antenne:** das Modul ESP32-C3-MINI-1 liegt in der rechten oberen Ecke der Platine, seine Antenne am rechten Rand. Die rechte Wand ist etwa 1,2 mm vom Modul entfernt. Über der Antenne liegen kein Lüftungsschlitz, keine Rippe und keine Stütze, und keine Metallschraube ist näher als 20 mm (Wandlaschen und Befestigungslöcher).
- **Lüftung:** 23 Schlitze im Deckel und zwei Reihen mit je 26 Schlitzen in den Wänden, zusammen etwa 1650 mm². Alle Schlitze sind 2 mm breit. Die untere Reihe in den Wänden endet 20 mm über der Platine und lässt vor allem Luft ein; durch die obere Reihe (22,5 bis 27 mm über der Platine) und den Deckel tritt sie aus. Über der Trennstelle des DMX-Anschlusses (Transceiver U11, DC/DC-Wandler U12, Kondensator C47 und der Spalt im Kupfer), über der RJ45-Buchse und über der Antenne habe ich den Deckel geschlossen gelassen, damit Staub oder Tropfen nicht direkt auf diese Stellen fallen. Kein Schlitz liegt näher an den Teilen und Leitern der Kabelseite der PoE-Versorgung als in der ersten Ausführung dieses Gehäuses.

Außenmaße des Gehäuses: 73,8 × 68,6 mm ohne die Wandlaschen; mit den Wandlaschen 97,8 mm breit und 80,6 mm tief. Die Höhe ist 40,6 mm. Die Innenhöhe ist 29 mm über der Platinenoberseite.

## Druckstand

| Datei | Druckstand |
|---|---|
| `dmx_nano_lan_base.stl` | Entwurf |
| `dmx_nano_lan_lid.stl` | Entwurf |
| `dmx_plunger.stl` | Entwurf |
| `dmx_nano_lan_light_pipe.stl` | Entwurf |
| `dmx_nano_lan_lid_high.stl` | Entwurf |
| `dmx_plunger_high.stl` | Entwurf |
| `dmx_nano_lan_light_pipe_high.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

**Gerechnet:** Die Verlustleistung im Gehäuse beträgt im Normalbetrieb etwa 2,2 W (DMX senden in eine abgeschlossene Leitung, mittlerer WLAN-Verkehr, Versorgung über PoE). Ein einfaches Modell (Wärmeübergang durch die Wände, Luftstrom durch die Schlitze, Deckel oben) ergibt einen Wärmewiderstand von etwa 8,0 K/W, im ungünstigen Fall 10,4 K/W. Die Luft innen ist dann etwa 18 K wärmer als der Raum, im ungünstigen Fall 24 K. Die empfohlene Raumtemperatur beträgt höchstens 17 °C (ungünstiger Fall), im normalen Fall des Modells 23 °C; begrenzend ist die USB-C-Buchse J1, siehe die Fußnote zur Wärmekalkulation in der [Beschreibung der Platine](../README.md#deutsch). Das Modell zählt die obere Schlitzreihe nicht als Auslass und enthält nicht die Reibung in den schmalen Schlitzen; die Reibung allein würde die Werte um etwa 2 bis 5 K erhöhen. Die Schlitze müssen frei bleiben.

**Gemessen:** noch nichts. Ich habe keine Temperatur gemessen.

## Hoher Deckel (optional)

Für wärmere Räume habe ich einen zweiten Deckel entworfen, der 10 mm höher ist. Er passt auf denselben Boden und nutzt dieselben Schrauben; getauscht werden nur der Deckel, die Tasterverlängerung und die Lichtleiter. Das Gehäuse ist dann 50,6 mm hoch, die Innenhöhe ist 39 mm über der Platinenoberseite.

- **Lüftung:** Die obere Schlitzreihe in den Wänden reicht von 22,5 bis 37 mm über der Platine, zusammen sind es etwa 2170 mm² Öffnungen statt etwa 1650 mm². Alle Schlitze sind 2 mm breit. Wie im Standarddeckel liegt kein Schlitz über der Trennstelle des DMX-Anschlusses (U11, U12, C47 und der Spalt im Kupfer). Kein Schlitz liegt näher an der Kabelseite der PoE-Versorgung als im Standarddeckel.
- **Tasterverlängerung:** 10 mm länger. Eine Hülse unter dem Deckel führt sie auf der zusätzlichen Länge.
- **Lichtleiter:** 10 mm länger. Sie sind schlank; eine langsame Druckgeschwindigkeit hilft. Die LEDs sind auch ohne sie sichtbar.
- **Schacht der Steckbrücke:** 10 mm tiefer, die Öffnung ist unverändert. Die Oberkante der Stiftleiste liegt etwa 30 mm unter der Außenseite des Deckels; nötig ist eine Spitzzange.
- **Entriegelung (PUSH):** wird wie bisher von vorn gedrückt; von oben liegt sie 10 mm tiefer.

**Gerechnet, nicht gemessen:** Der Wärmewiderstand sinkt von 8,0 auf 7,0 K/W, im ungünstigen Fall von 10,4 auf 9,1 K/W. Die Raumtemperatur, bei der jedes Bauteil noch mindestens 5 K Abstand zu seinem Höchstwert hat, steigt von etwa 23 auf 25 °C, im ungünstigen Fall von etwa 17 auf 20 °C. Das Modell zählt die obere Schlitzreihe nicht als Auslass; mitgezählt wären es mit dem hohen Deckel etwa 27 und 23 °C. Die Reibung in den schmalen Schlitzen ist nicht enthalten und würde alle Werte um etwa 1 bis 5 K senken.

Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA ist nicht geeignet: Teile der Platine werden bis etwa 80 °C warm (berechnet), und PLA wird bei dieser Temperatur weich. PETG ist nur für den Betrieb bei Raumtemperatur geeignet, ohne Sonnenlicht und ohne andere Wärmequellen in der Nähe (es wird früher weich).
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Tasterverlängerung und die Lichtleiter werden stehend gedruckt. Die Lichtleiter sind klein (Stiel 1,6 mm); eine langsame Druckgeschwindigkeit hilft.
- Schacht, Lichtschächte, XLR-Frontplatte, Schraubdome und die Stützen der Anschlüsse stehen auf der Innenseite der Deckfläche und werden mit dem Deckel gedruckt.
- Die Unterseiten der Stützen liegen auf Schichtgrenzen (Schichthöhe 0,2 mm, erste Schicht 0,25 mm), gezählt von den Schraubdomen. Die gedruckten Spalte über den Anschlüssen entsprechen deshalb dem Modell (0,25 bis 0,30 mm).
- Boden und Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Zwei Hilfsschichten von 0,2 mm über jeder Senkung für einen Schraubenkopf im Boden erlauben den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel über SW1 gesteckt. Ihr Bund verhindert, dass sie herausfällt. Falls verwendet, werden die Lichtleiter von innen in die Lichtschächte gesteckt.
3. Der Deckel wird von oben über die Platine gesetzt. Der Schlitz der Frontplatte gleitet über die Front der XLR-Buchse, der Entriegelungshebel läuft durch die Tasche.
4. 3 Zylinderschrauben M3 × 16 werden von unten durch den Boden und die Platine in die Schraubdome des Deckels geschraubt. Die Schraubenköpfe liegen 0,4 mm tief in den Senkungen des Bodens.
5. Eine Schraube A-SCREW-1-8 (oder DIN 7981 ST2,9 × 9,5) wird von vorn durch die Frontplatte in das linke obere Ohr der XLR-Buchse geschraubt. Sie wird nur angelegt, bis der Kopf auf der Frontplatte aufliegt, nicht festgezogen.
6. Das Gehäuse wird mit den Laschen des Bodens an der Wand befestigt (Löcher 4,5 mm mit Senkung für Senkkopfschrauben mit 4 mm Durchmesser).

Zum Öffnen wird zuerst die XLR-Schraube gelöst, dann die Schrauben M3 × 16 von unten.

Die beschichteten Befestigungslöcher der Platine liegen an GND, die Schrauben darin sind also über die Platine miteinander verbunden. Das Gehäuse darf nicht auf eine Metallplatte montiert werden, die mehrere Schrauben berührt.

## Bedienung bei montiertem Deckel

- XLR-Stecker werden durch die Frontwand gesteckt und mit dem Hebel PUSH entriegelt.
- Die RJ45-Buchse und die USB-C-Buchse sind von außen zugänglich.
- Der Taster SW1 (BOOT) wird mit der Tasterverlängerung gedrückt.
- Die LEDs sind durch die Lichtschächte sichtbar.
- Die Steckbrücke JP1 wird mit einer Spitzzange durch ihren Schacht gesetzt. Eine gesteckte Steckbrücke liegt etwa 20 mm unter der Außenseite des Deckels, beim hohen Deckel etwa 30 mm.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`dmx_gehaeuse.scad` enthält die Gehäuse des DMX Nano USB, des DMX Mini USB und des DMX Mini LAN (Fassungen V1.0.0 bis V1.2.0; Datensatz `mini_lan_v11` für den DMX Mini LAN V1.1.0 und V1.2.0) sowie des DMX Nano LAN V1.0.0 und V1.1.0 (Datensatz `nano_lan`) als parametrisches Modell. Die Datei braucht `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Wände und die Stützen der Anschlüsse je Anschlusstyp (XLR, RJ45, USB-C). Die Kommentare in beiden Dateien sind englisch; einige Bezeichner der Bibliothek sind deutsch. Jede Platine ist ein Datensatz in der Quelldatei; eine weitere Platine braucht einen weiteren Datensatz. Die Platinen der V1.2.0 haben dieselben Umrisse und Bauteillagen, soweit sie das Gehäuse betreffen; es gelten dieselben Datensätze.

Die Variable `board` wählt die Platine, die Variable `part` das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `dmx_nano_lan_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `dmx_nano_lan_lid.stl` |
| `"plunger"` | Tasterverlängerung | `dmx_plunger.stl` |
| `"light_pipe"` | Lichtleiter (mit `board="nano_lan"`: die dünne Ausführung) | `dmx_nano_lan_light_pipe.stl` |

Der Standardwert `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden, Deckel, Tasterverlängerung und Lichtleiter wurden gegen die Platine mit allen Bauteilkörpern und gegen die Stecker geprüft: kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse ist 0,2 mm (XLR-Flansch, LEDs unter den Lichtleitern). Jede Stütze auf oder hinter einem Anschluss wurde als Block vom Deckel abwärts gegen die nächsten Bauteilkörper geprüft.
- Die Lage der Bauteile stammt bei dieser Prüfung aus dem Bestückungsplan der Platine. Fertigungsdaten der Platine gab es noch nicht.
- Die Maße der XLR-Buchse stammen aus den Maßzeichnungen des Herstellers (etwa ±0,2 mm). Die Frontplatte wurde zusätzlich gegen die 3D-Modelle des Herstellers geprüft (Buchse, gesteckter Stecker, gedrückter Entriegelungshebel, Schraube, Schraubendreher, Finger auf dem Hebel): kein Körper berührt das Gehäuse. Anschlagplatte und Rippe wurden am gedruckten Gehäuse des IR-RF-Controllers V1.1.0 mit derselben Buchse NC3FAH1 bestätigt. Die Frontplatte mit der Schraube ist neu und nicht durch einen Druck geprüft.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus dem Bestückungsplan und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Nur das linke obere Ohr der XLR-Buchse ist verschraubt; das rechte untere bleibt frei.
- Espressif empfiehlt um die Antenne des Moduls 15 mm Freiraum. Auf der rechten Seite ist die Gehäusewand wie bei den anderen DMX-Gehäusen nur etwa 1,2 mm vom Modul entfernt. Der Einfluss auf die WLAN-Reichweite wurde nicht gemessen.
- Die Spalte hinter den Anschlüssen beruhen auf den Größtmaßen der Datenblätter; bei kürzeren echten Teilen ist der Spalt größer.
- Die Schrauben M3 × 16 schneiden ihr Gewinde selbst in die Schraubdome des Deckels, die XLR-Schraube in das Ohr der Buchse.
- Neutrik nennt für diese Buchsen keine Frontplattenstärke. Die 2,0 mm der Frontplatte sind aus dem Weg des Entriegelungshebels und der Länge der Schraube abgeleitet.
- Die Wärme im Gehäuse ist nur abgeschätzt. Gemessen wurde keine Temperatur.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
