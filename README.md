<p align="center"><img src="images/RamsetTV.png" width="150" alt="RamsetTV"></p>

# Boards for Home Assistant – work in progress

*Deutsche Fassung: [README.de.md](README.de.md)*

**Work in progress.** All content of this repository is still under development. The boards are **prototypes**. Each board is designed, built, tested and improved. Not every revision has completed all of these steps.

## Boards

| Board | Purpose | State |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/) | Radio (433 and 868 MHz), infrared and DMX512, controlled from Home Assistant. Firmware: ESPHome | V1.1 is built and in use and has known faults. Newer revisions contain the corrections and exist as designs. |
| [LED-Controller](LED-Controller/) | Controllers for addressable LED strips in five sizes: Nano, Mini, Lite, Max Eco and Max. Firmware: WLED | The variant [Lite](LED-Controller/Lite/) is published: V2.0 is built and in use and has known faults, newer revisions exist as designs. The other variants: (coming soon) |

Further boards are in preparation.

## What "prototype" means here

- Every revision has a **status**. "built & partly tested" means: the board has been built and is in use, and the page of the board lists what has been tested. "design – not tested" means: the board has not been built and has not been tested in hardware.
- **"Built" does not mean "without faults".** A built revision works, but it has known faults and weaknesses, in the same way as an early version of a software. These faults are listed on the page of the board and are corrected in the newer revisions.
- **"Newer" does not mean "tested".** The newer revisions contain these corrections, but they have not been built yet. Their changes are calculated and checked. They are not tested in hardware and can contain faults that are not known yet.
- A person who builds a board therefore chooses between a tested revision with known faults and a corrected revision without a practical test.
- You build the boards at your own risk. Please read the revision table before you order.

## Support

This project is privately funded. For budget reasons, the current revisions have not been manufactured yet. Donations are used to manufacture and test the prototypes and to continue their development. Any support is voluntary and greatly appreciated.

- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Feedback, bug reports and build experience are equally valuable.

## Licence

All content is licensed under [CC BY-NC-SA 4.0](LICENSE). You may build, change and share it if you name the author and use the same licence. **Commercial use is not permitted.**

Exception: the `firmware` folders contain files that are derived from WLED. For these files the licence of WLED applies, the EUPL 1.2. Each of these folders contains its own `LICENSE` file.

Author: RamsetTV · Schematics and boards created with EasyEDA Pro
