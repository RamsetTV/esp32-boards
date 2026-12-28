<a name="ir-rf-controller-dev-v21--addendum-to-the-calculation" id="ir-rf-controller-dev-v21--addendum-to-the-calculation"></a>

# IR-RF-Controller Dev V2.1.0 – Addendum to the calculation

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

As of 21 November 2026. Applies in addition to [Calculation_V2.0.0.md](../../V2.0.0/docs/Calculation_V2.0.0.md); everything calculated there remains valid.
Target netlist: `netlist_irrf_v21.mjs` (78 parts, 55 nets, identical with the layout). V2.1.0 has the status design; all values are calculated.

<a name="1-what-has-changed-compared-with-v20" id="1-what-has-changed-compared-with-v20"></a>

## 1. What has changed compared with V2.0.0

| Location | V2.0.0 | V2.1.0 |
|---|---|---|
| IR LEDs | LED2–LED4 lying at the top edge, LED7 upright | all four lying in one row: LED7 – LED2 – LED3 – LED4 (pitch 7.1 mm, anode on the left) |
| IR receiver U5 with R10, C12 | top edge, between LED3 and LED4 | top left above the 433 MHz module U3 |
| White LED1 | permanently at 5 V through R3 22 kΩ (glows) | 5 V – R3 1 kΩ – LED1 – Q3 – ground; Q3 is switched by GPIO2 |

Electrically the three IR strings are unchanged (same resistors, same LEDs, same switching transistor Q1);
only the positions have changed. The currents from section 2 of the calculation remain valid.

## 2. White power LED (LED1, R3, Q3, R25)

- **LED1 KT-0805W:** forward voltage according to the datasheet 2.6 to 3.1 V at 5 mA, continuous current at most 30 mA.
- **Why not directly at the ESP pin:** at 3.3 V only 0.2 to 0.7 V would remain for the series resistor. The brightness would then depend almost
  entirely on the individual LED. The current would not be a problem.
- **Current at 5 V with R3 = 1 kΩ:** (5.0 V − 2.6…3.1 V) / 1 kΩ = **1.9 to 2.4 mA**, with a supply of 4.75 to 5.25 V 1.65 to 2.65 mA.
  This corresponds to V1.1.0. R3 carries at most 7 mW (package 0603, 100 mW).
- **Q3 AO3400A:** threshold 0.65 to 1.45 V, at most 48 mΩ at 2.5 V at the gate. Fully switched on with 3.3 V from the ESP;
  voltage drop at 2.4 mA below 1 mV. Rated 30 V / 5.7 A.
- **R25 = 100 kΩ** from the gate to ground: keeps the LED off as long as GPIO2 does not drive it (start, installing the firmware, ESP removed).
- **GPIO2 as a strapping pin:** it must be low or open at the start, so that the ESP32 can enter the download mode. Only the gate
  (high impedance) and R25 to ground are connected to the pin – harmless.
- **Dimming:** PWM from the ESP (1 kHz in `ir-rf-controller_v2.1.0.yaml`). The gate charge of the AO3400A is small, so it does not load the pin.

## 3. IR receiver at the new position

- Circuit unchanged: 3V3 – R10 100 Ω – U5 pin 3, C12 10 µF from there to ground; R10 and C12 are placed directly next to U5.
- The output line IR_RX is now about 38 mm longer and runs on the bottom side underneath the row of LEDs.
  The output of the TSOP4838 is a slow, debounced signal (envelope); while the board transmits, the receiver sees the
  LEDs optically anyway. An influence on the reception of other remote controls is not expected, but **not measured**.

## 4. Open points

- As in the calculation of V2.0.0: measure jack J7, ceramic instead of tantalum at the AMS1117, relay tracks only for extra-low voltage,
  unregulated DMX supply.
- Done on 22 November 2026: the drawn schematic shows V2.1.0 (Q3, R25, R3 = 1 kΩ, net LED_W at socket pin 15);
  all five pages checked pin by pin against `netlist_irrf_v21.mjs`, no deviation. PDFs in the folder `pdf/`.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v21--nachtrag-zur-durchrechnung" id="ir-rf-controller-dev-v21--nachtrag-zur-durchrechnung"></a>

# IR-RF-Controller Dev V2.1.0 – Nachtrag zur Durchrechnung

Stand 21.11.2026. Gilt zusätzlich zu [Durchrechnung V2.0.0](../../V2.0.0/docs/Calculation_V2.0.0.md#deutsch); alles dort Gerechnete bleibt gültig.
Soll-Netzliste: `netlist_irrf_v21.mjs` (78 Bauteile, 55 Netze, deckungsgleich mit dem Layout). V2.1.0 hat den Status Entwurf, alle Werte sind gerechnet.

<a name="1-was-sich-gegenüber-v20-geändert-hat" id="1-was-sich-gegenüber-v20-geändert-hat"></a>

## 1. Was sich gegenüber V2.0.0 geändert hat

| Stelle | V2.0.0 | V2.1.0 |
|---|---|---|
| IR-LEDs | LED2–LED4 liegend an der Oberkante, LED7 stehend | alle vier liegend in einer Reihe: LED7 – LED2 – LED3 – LED4 (Raster 7,1 mm, Anode links) |
| IR-Empfänger U5 mit R10, C12 | Oberkante, zwischen LED3 und LED4 | oben links über dem 433-MHz-Modul U3 |
| Weiße LED1 | fest an 5 V über R3 22 kΩ (glimmt) | 5 V – R3 1 kΩ – LED1 – Q3 – Masse; Q3 wird von GPIO2 geschaltet |

Elektrisch sind die drei IR-Stränge unverändert (gleiche Widerstände, gleiche LEDs, gleicher Schalttransistor Q1);
nur die Plätze haben gewechselt. Die Ströme aus Abschnitt 2 der Durchrechnung gelten weiter.

## 2. Weiße Betriebs-LED (LED1, R3, Q3, R25)

- **LED1 KT-0805W:** Durchlassspannung laut Datenblatt 2,6 bis 3,1 V bei 5 mA, Dauerstrom höchstens 30 mA.
- **Warum nicht direkt am ESP-Pin:** An 3,3 V blieben nur 0,2 bis 0,7 V für den Vorwiderstand. Die Helligkeit hinge dann fast
  nur von der einzelnen LED ab. Der Strom wäre kein Problem.
- **Strom an 5 V mit R3 = 1 kΩ:** (5,0 V − 2,6…3,1 V) / 1 kΩ = **1,9 bis 2,4 mA**, bei 4,75 bis 5,25 V Versorgung 1,65 bis 2,65 mA.
  Das entspricht der V1.1.0. R3 trägt höchstens 7 mW (Bauform 0603, 100 mW).
- **Q3 AO3400A:** Schwelle 0,65 bis 1,45 V, bei 2,5 V am Gate höchstens 48 mΩ. Mit 3,3 V vom ESP voll durchgeschaltet;
  Spannungsabfall bei 2,4 mA unter 1 mV. Zulässig 30 V / 5,7 A.
- **R25 = 100 kΩ** vom Gate nach Masse: hält die LED aus, solange GPIO2 nicht treibt (Start, Flashen, ESP abgezogen).
- **GPIO2 als Start-Pin:** muss beim Start Low oder offen sein, damit der ESP32 in den Flash-Modus kommen kann. Am Pin hängen
  nur das Gate (hochohmig) und R25 nach Masse – unschädlich.
- **Dimmen:** PWM vom ESP (in `ir-rf-controller_v2.1.0.yaml` 1 kHz). Die Gate-Ladung des AO3400A ist klein, der Pin wird dadurch nicht belastet.

## 3. IR-Empfänger an neuer Stelle

- Beschaltung unverändert: 3V3 – R10 100 Ω – U5 Pin 3, C12 10 µF von dort nach Masse; R10 und C12 sitzen direkt neben U5.
- Die Ausgangsleitung IR_RX ist jetzt etwa 38 mm länger und läuft auf der Unterseite unter der LED-Reihe hindurch.
  Der Ausgang des TSOP4838 ist ein langsames, entprelltes Signal (Hüllkurve); beim eigenen Senden sieht der Empfänger die
  LEDs ohnehin optisch. Ein Einfluss auf den Empfang fremder Fernbedienungen ist nicht zu erwarten, aber **nicht gemessen**.

## 4. Offene Punkte

- Wie in der Durchrechnung V2.0.0: Klinke J7 ausmessen, Keramik statt Tantal am AMS1117, Relaisbahnen nur für Kleinspannung,
  ungeregelte DMX-Versorgung.
- Erledigt am 22.11.2026: Der gezeichnete Schaltplan zeigt V2.1.0 (Q3, R25, R3 = 1 kΩ, Netz LED_W an Sockel-Pin 15);
  alle fünf Seiten Pin für Pin gegen `netlist_irrf_v21.mjs` geprüft, keine Abweichung. PDFs im Ordner `pdf/`.

</details>
