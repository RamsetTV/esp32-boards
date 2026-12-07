# Boards for Home Assistant – work in progress

*Deutsche Fassung: [README.de.md](README.de.md)*

**Work in progress.** All content of this repository is still under development. The boards are **prototypes**. Each board passes through design, hardware test and improvement. Not every revision has completed all of these steps.

## Boards

| Board | Purpose | State |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/) | Radio (433 and 868 MHz), infrared and DMX512, controlled from Home Assistant. The variant Pro V3.0 additionally has LAN and PoE. Firmware: ESPHome | V1.1 is partly verified in hardware and has known faults. Newer revisions contain the corrections and are design revisions. The newest revisions are V2.6 and the variant Pro V3.0, both with the status design. |
| [LED-Controller](LED-Controller/) | Controllers for addressable LED strips in five sizes: Nano, Mini, Lite, Max Eco and Max. Firmware: WLED | The variant [Lite](LED-Controller/Lite/) is published: V2.0 is partly verified in hardware and has known faults, newer revisions are design revisions. The other variants: (coming soon) |

Further boards are in preparation.

## What "prototype" means here

- Every revision has a **status**. "Hardware-verified revision" means: the revision has been tested in hardware, and the page of the board lists what has been tested. The addition "(partly)" means: only a part of the functions has been tested. "Design revision" means: the revision has passed the automatic checks of the design and has not been tested in hardware.
- **"Hardware-verified" does not mean "without faults".** Such a revision works, but it has known faults and weaknesses, in the same way as an early version of a software. These faults are listed on the page of the board and are corrected in the newer revisions.
- **"Newer" does not mean "tested".** The newer revisions contain these corrections, but they are design revisions. Their changes are calculated and checked. They are not tested in hardware and can contain faults that are not known yet.
- A person who builds a board therefore chooses between a tested revision with known faults and a corrected revision without a practical test.
- You build the boards at your own risk. Please read the revision table before you order.

## Support

This project is privately funded. For budget reasons, the current revisions have not been manufactured yet. Donations are used to manufacture and test the prototypes and to continue their development. Any support is voluntary and greatly appreciated.

- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Feedback, bug reports and build experience are equally valuable.

## Licence

All content is licensed under [CC BY-NC-SA 4.0](LICENSE). You may build, change and share it if you name the author and use the same licence. **Commercial use is not permitted.**

Exceptions: the `firmware` folders of the LED-Controller contain files that are derived from WLED. For these files the licence of WLED applies, the EUPL 1.2. The `firmware` folders of the IR-RF-Controller contain ESPHome configurations and firmware images that include the ESPHome runtime. For these files the GNU General Public License version 3 (GPLv3) applies. Each of these folders contains its own `LICENSE` file.

Author: RamsetTV · Schematics and boards created with EasyEDA Pro
