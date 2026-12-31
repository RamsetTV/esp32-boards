<a name="ir-rf-controller-dev-v20--calculation-and-comparison-with-the-datasheets" id="ir-rf-controller-dev-v20--calculation-and-comparison-with-the-datasheets"></a>

# IR-RF-Controller Dev V2.0.0 – Calculation and comparison with the datasheets

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

As of 20 November 2026. Basis: target netlist `netlist_irrf_v2.mjs` (76 parts, 53 nets, identical with the layout)
and the manufacturer datasheets of the installed types. V2.0.0 has the status design; all values are calculated.
Values without a datasheet specification are marked as guide values.

## 1. Findings (points that do not work out cleanly)

| No. | Location | Finding | Proposal for V2.0.0 |
|---|---|---|---|
| 1 | U7 DMX transceiver | **Done on 20 November 2026:** according to its datasheet, the originally planned ISO3082 is specified only for 200 kbit/s (edges 0.5–1.5 µs); DMX runs at 250 kbit/s. V2.0.0 now has the ISO3088DWR (C39386): same package and pin assignment, 20 Mbit/s. Revision V1.1.0 still has the ISO3082 (DMX not tested there). | Implemented. |
| 2 | U2 LM66100 (disconnect switch to the ESP) | **Done on 20 November 2026:** CE was connected to ground (switch always on as soon as the board is supplied). Now CE is connected to the output (ESP3V3) – according to the datasheet the device then blocks reverse current – and ST to ground. | Implemented. |
| 3 | IR string A (2 × IR333-A) | **Done on 20 November 2026:** with R6 = 10 Ω, a duty cycle of 50 % (ESPHome default) would have given a worst-case average of 114 mA and 179 mW (limits 100 mA, 150 mW). Now R6 = 12 Ω (C17913, 1206, 0.25 W, "Extended" at JLC): worst case 197 mA pulse, therefore below 100 mA at 50 %. Corrected on 31 December 2026: these values apply up to 5.25 V. At a supply voltage near 5.5 V the average at 50 % would exceed 100 mA, so the firmware of V2.0.0 uses 33 %. | Implemented. |
| 4 | J7 jack | Which pad is the tip and which is the sleeve cannot be derived from the datasheet (the library counts 2–5, the datasheet 1–4). | Measure on a V1.1.0 board with a continuity tester, then document. |
| 5 | U1 AMS1117 | The datasheet names 22 µF **tantalum** at the output for reliable stability; 22 µF ceramic is installed. V1.1.0 runs stably with it. | No change, only noted. |
| 6 | Relay contacts | The relay itself is rated 10 A / 250 V, but the board is not: tracks 0.76 mm (about 2 A), clearance to other copper 0.25–0.46 mm. | Switch extra-low voltage only (as intended); state this in the instructions. |
| 7 | R7 (56 Ω, 0603, jack) | **Done on 20 November 2026:** with an external transmitter at 50 %, the power while transmitting is typ. 0.12 W, worst case 0.14 W. The previous type was rated 0.1 W. Now the Panasonic ERJ-PA3F56R0V (C441914) is placed there: same value, same package 0603, but 0.25 W. The current through the external transmitter stays unchanged. | Implemented. |
| 8 | Supply of the DMX bus side (U6 B0505S → U7) | **Base load done on 20 November 2026:** R20 and R24 (470 Ω each, in parallel) draw 21 mA together and meet the minimum load of the converter on their own, regardless of the own consumption of the DMX transceiver. What remains: the converter is unregulated: at low load it delivers typ. +5 %, at most +10 %, and follows the input voltage. With 5.0 V at the input and DMX in receive mode this gives typ. 5.24 V (at most 5.5 V) – acceptable. With 5.25 V from the power supply it is typ. 5.6 V, in the worst case 5.8 V; for U7 at most 5.5 V is recommended, without damage up to 6 V. | Noted for V2.0.0; not critical with a power supply close to 5.0 V. |

## 2. IR transmitter

Forward voltages from the datasheets: IR333-A 1.4 V typ. / 1.8 V max. at 100 mA, 2.6 V typ. at 1 A;
TSAL6400 1.35 V typ. / 1.6 V max. at 100 mA, 2.6 V typ. at 1 A. Calculated linearly in between.

| String | Circuit | Pulse current min. / typ. / max. | Limit according to the datasheet | Average at 33 % | Average at 50 % |
|---|---|---|---|---|---|
| A focused (±10°) | 5 V – R6 12 Ω – LED2 – LED3 | 95 / 166 / 197 mA | 100 mA continuous, 1 A pulse (≤ 100 µs, ≤ 1 %), 150 mW | 55 / 65 mA | 83 / 98 mA |
| B wide, lying (±25°) | 5 V – R19 + R21 (20 Ω) – LED4 | 152 / 176 / 192 mA | 100 mA continuous, 200 mA at 50 % duty cycle, 160 mW | 59 / 64 mA | 88 / 96 mA |
| C wide, upright (±25°) | 5 V – R22 + R23 (20 Ω) – LED7 | 152 / 176 / 192 mA | as B | 59 / 64 mA | 88 / 96 mA |

(min.: 4.75 V and highest forward voltage; max.: 5.25 V and 0.1 V below the typical forward voltage.)

- Total: about 520 mA pulse current, 170 mA average at 33 %, 260 mA at 50 % – in each case only while transmitting.
- Series resistors (1206, 0.25 W): R6 0.11 W (33 %) or 0.17 W (50 %), worst case 0.23 W; R19/R21/R22/R23 0.10 W or 0.15 W each.
- Q1 AO3400A: threshold 0.65–1.45 V, on-resistance ≤ 48 mΩ at 2.5 V. Loss below 10 mW.
- Gate drive: IR_TX – R8 100 Ω – C19 100 nF – gate, R9 100 kΩ to ground, D3 clamps at about −0.4 V.
  In operation the gate swings between about −0.4 V and +2.9 V, so it is reliably off and reliably fully on.
  If the pin stays "on" permanently, R9 discharges the gate with a time constant of 10 ms: after 8–16 ms the transistor is off.
  Surge current at the ESP pin at most 33 mA for less than 1 µs.
- At the start the IR transmitter is off (gate to ground through R9, no DC connection to the pin).

## 3. Supply

| Load | Current from 5 V | Source |
|---|---|---|
| ESP32 through U1/U2 | about 100 mA on average, peaks up to about 500 mA | guide value |
| 2 radio modules E07 (CC1101) | 2 × 18 mA receive, 32 mA transmit | datasheet |
| DMX transceiver logic side, TSOP4838, indicator LEDs | about 15 mA | datasheets |
| Relay coil | 71 mA (0.36 W), picks up from 3.75 V | datasheet |
| DMX isolated (B0505S + ISO3088) | about 40 mA receive, 90 mA transmit | calculated |
| IR while transmitting | 170 mA (33 %) to 260 mA (50 %) | section 2 |
| **Peak total** | **about 1.0 A** | |

- A power supply 5 V / 1.5 A (as printed on the board) is sufficient. USB-C: 5.1 kΩ at CC1 and CC2, correct for 5 V.
- U1 AMS1117-3.3: 1 A, current limit from 0.9 A, dropout 1.1 V typ. / 1.3 V max. at 0.8 A. It therefore needs at least 4.6 V at the input;
  with a weak power supply or a long cable this is the tightest point. Loss typ. 0.26 W (permitted 1.2 W).
- U2 LM66100: 1.5 A, 79–125 mΩ, voltage drop at 0.5 A below 65 mV.
- Tracks VBUS and 3V3 0.5 mm throughout; adequate for 1 A.
- B0505S-1WR3: requires at least 10 % load (20 mA). Present: R20 and R24, 470 Ω each in parallel = 21.3 mA at 5.0 V – the minimum load is therefore met without the DMX transceiver (its typical consumption is not stated in the datasheet, at most 15 mA). Each of the two resistors carries 53 mW, in the worst case (5.8 V) 72 mW (0805, 125 mW).

## 4. Pin assignments checked against the datasheets – correct

- U1 AMS1117 (1 ground, 2 output, 3 input, tab output).
- U3/U4 E07-400MM10S / E07-900MM10S: 1 VCC, 2/7/16 ground, 6 antenna, 12 MISO, 13 MOSI, 14 CSN, 15 SCK, 18 GDO0, 20 GDO2; 1.8–3.6 V.
- U5 TSOP4838: 1 output, 2 ground, 3 supply; 2.5–5.5 V; filter 100 Ω + 10 µF.
- Q1/Q2 AO3400A: 1 gate, 2 source, 3 drain. D1/D3 1N4148WS: cathode at pin 1 (D1 freewheeling diode, D3 gate clamp).
- K1 SRD-05VDC-SL-C: coil at 1 and 4, changeover contact at 5; normally closed and normally open contacts match the dimensional drawing.
- U6 B0505S: 1 ground, 2 input, 3 isolated ground, 4 isolated 5 V.
- U7 ISO3088 (pin assignment as ISO3082): 1 logic supply (3.3 V permitted), 3 R, 4 RE, 5 DE, 6 D, 12 = A, 13 = B, 16 isolated 5 V.
  XLR: 1 isolated ground, 2 = B (Data−), 3 = A (Data+); input plug, output socket.
- D2 PSM712: lines at 1 and 2, ground at 3.
- Capacitors: 22 µF/25 V, 10 µF/10 V, 1 µF/50 V, 100 nF/50 V – everywhere at least twice the operating voltage.

## 5. States at power-on

- IR off (see section 2), relay off (R12 100 kΩ at the gate of Q2), DMX in receive mode (R16 10 kΩ at DE).
- ESP pins relevant for the start: IO12, IO0, IO2 unused; IO5 (CS 433) through R4 to 3.3 V; IO15 (status LED 2) only affects the boot messages.
- Button at IO34 with its own 10 kΩ resistor (the pin has no internal one).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v20--durchrechnung-und-abgleich-mit-den-datenblättern" id="ir-rf-controller-dev-v20--durchrechnung-und-abgleich-mit-den-datenblättern"></a>

# IR-RF-Controller Dev V2.0.0 – Durchrechnung und Abgleich mit den Datenblättern

Stand 20.11.2026. Grundlage: Soll-Netzliste `netlist_irrf_v2.mjs` (76 Bauteile, 53 Netze, deckungsgleich mit dem Layout)
und die Hersteller-Datenblätter der verbauten Typen. Die V2.0.0 hat den Status Entwurf; alle Werte sind gerechnet.
Werte ohne Datenblatt-Angabe sind als Richtwert gekennzeichnet.

## 1. Befunde (was nicht glatt aufgeht)

| Nr. | Stelle | Befund | Vorschlag für V2.0.0 |
|---|---|---|---|
| 1 | U7 DMX-Baustein | **Erledigt am 20.11.2026:** Der ursprünglich vorgesehene ISO3082 ist laut Datenblatt nur für 200 kbit/s ausgelegt (Flanken 0,5–1,5 µs), DMX läuft mit 250 kbit/s. In V2.0.0 sitzt jetzt der ISO3088DWR (C39386): gleiche Bauform und Belegung, 20 Mbit/s. Die Fassung V1.1.0 hat noch den ISO3082 (DMX dort ungetestet). | Eingebaut. |
| 2 | U2 LM66100 (Trennschalter zum ESP) | **Erledigt am 20.11.2026:** CE lag an Masse (Schalter immer an, sobald die Platine versorgt ist). Jetzt liegt CE am Ausgang (ESP3V3) – so sperrt der Baustein laut Datenblatt gegen Rückspeisung – und ST an Masse. | Eingebaut. |
| 3 | IR-Strang A (2 × IR333-A) | **Erledigt am 20.11.2026:** Mit R6 = 10 Ω wären es bei 50 % Tastverhältnis (ESPHome-Standard) ungünstigst 114 mA Mittelwert und 179 mW gewesen (Grenzen 100 mA, 150 mW). Jetzt R6 = 12 Ω (C17913, 1206, 0,25 W, bei JLC „Extended"): ungünstigst 197 mA Puls, bei 50 % also unter 100 mA. Berichtigt am 31.12.2026: Diese Werte gelten bis 5,25 V. Bei einer Versorgung nahe 5,5 V läge der Mittelwert bei 50 % über 100 mA, deshalb verwendet die Firmware der V2.0.0 33 %. | Eingebaut. |
| 4 | J7 Klinke | Welche Lötfläche Spitze und welche Schaft ist, lässt sich aus dem Datenblatt nicht ableiten (Bibliothek zählt 2–5, Datenblatt 1–4). | An einer Platine V1.1.0 mit dem Durchgangsprüfer ausmessen, dann dokumentieren. |
| 5 | U1 AMS1117 | Datenblatt nennt 22 µF **Tantal** am Ausgang für sichere Stabilität; verbaut sind 22 µF Keramik. Die V1.1.0 läuft damit stabil. | Keine Änderung, nur vermerkt. |
| 6 | Relaiskontakte | Relais selbst 10 A / 250 V, die Platine aber nicht: Leiterbahnen 0,76 mm (etwa 2 A), Abstand zu fremdem Kupfer 0,25–0,46 mm. | Nur Kleinspannung schalten (wie vorgesehen); so in die Anleitung schreiben. |
| 7 | R7 (56 Ω, 0603, Klinke) | **Erledigt am 20.11.2026:** Mit externem Sender bei 50 % sind es während des Sendens typ. 0,12 W, ungünstigst 0,14 W. Der bisherige Typ trug 0,1 W. Jetzt sitzt dort der Panasonic ERJ-PA3F56R0V (C441914): gleicher Wert, gleiche Bauform 0603, aber 0,25 W. Der Strom durch den externen Sender bleibt unverändert. | Eingebaut. |
| 8 | Versorgung der DMX-Busseite (U6 B0505S → U7) | **Grundlast erledigt am 20.11.2026:** R20 und R24 (je 470 Ω parallel) ziehen zusammen 21 mA und erfüllen die Mindestlast des Wandlers allein, unabhängig vom Eigenverbrauch des DMX-Bausteins. Es bleibt: Der Wandler ist ungeregelt: bei wenig Last liefert er typ. +5 %, höchstens +10 %, und folgt der Eingangsspannung. Bei 5,0 V am Eingang und DMX im Empfang ergibt das typ. 5,24 V (höchstens 5,5 V) – in Ordnung. Bei 5,25 V vom Netzteil sind es typ. 5,6 V, im ungünstigsten Fall 5,8 V; empfohlen sind für U7 höchstens 5,5 V, zerstörungsfrei bis 6 V. | Für V2.0.0 vermerkt; mit einem Netzteil nahe 5,0 V unkritisch. |

## 2. IR-Sender

Vorwärtsspannungen aus den Datenblättern: IR333-A 1,4 V typ. / 1,8 V max. bei 100 mA, 2,6 V typ. bei 1 A;
TSAL6400 1,35 V typ. / 1,6 V max. bei 100 mA, 2,6 V typ. bei 1 A. Dazwischen linear gerechnet.

| Strang | Aufbau | Pulsstrom min. / typ. / max. | Grenze laut Datenblatt | Mittel bei 33 % | Mittel bei 50 % |
|---|---|---|---|---|---|
| A gebündelt (±10°) | 5 V – R6 12 Ω – LED2 – LED3 | 95 / 166 / 197 mA | 100 mA Dauer, 1 A Puls (≤ 100 µs, ≤ 1 %), 150 mW | 55 / 65 mA | 83 / 98 mA |
| B breit, liegend (±25°) | 5 V – R19 + R21 (20 Ω) – LED4 | 152 / 176 / 192 mA | 100 mA Dauer, 200 mA bei 50 % Tastverhältnis, 160 mW | 59 / 64 mA | 88 / 96 mA |
| C breit, stehend (±25°) | 5 V – R22 + R23 (20 Ω) – LED7 | 152 / 176 / 192 mA | wie B | 59 / 64 mA | 88 / 96 mA |

(min.: 4,75 V und höchste Vorwärtsspannung; max.: 5,25 V und 0,1 V unter der typischen Vorwärtsspannung.)

- Summe: etwa 520 mA Pulsstrom, 170 mA Mittel bei 33 %, 260 mA bei 50 % – jeweils nur während gesendet wird.
- Vorwiderstände (1206, 0,25 W): R6 0,11 W (33 %) bzw. 0,17 W (50 %), ungünstigst 0,23 W; R19/R21/R22/R23 je 0,10 W bzw. 0,15 W.
- Q1 AO3400A: Schwelle 0,65–1,45 V, Einschaltwiderstand ≤ 48 mΩ bei 2,5 V. Verlust unter 10 mW.
- Gate-Ansteuerung: IR_TX – R8 100 Ω – C19 100 nF – Gate, R9 100 kΩ nach Masse, D3 klemmt bei etwa −0,4 V.
  Das Gate pendelt im Betrieb zwischen etwa −0,4 V und +2,9 V, also sicher aus und sicher voll ein.
  Bleibt der Pin dauerhaft auf „ein", entlädt R9 das Gate mit 10 ms Zeitkonstante: nach 8–16 ms ist der Transistor aus.
  Stoßstrom am ESP-Pin höchstens 33 mA für unter 1 µs.
- Beim Start ist der IR-Sender aus (Gate über R9 an Masse, keine Gleichstromverbindung zum Pin).

## 3. Versorgung

| Verbraucher | Strom aus 5 V | Quelle |
|---|---|---|
| ESP32 über U1/U2 | etwa 100 mA im Mittel, Spitzen bis etwa 500 mA | Richtwert |
| 2 Funkmodule E07 (CC1101) | 2 × 18 mA Empfang, 32 mA Senden | Datenblatt |
| DMX-Baustein Logikseite, TSOP4838, Anzeige-LEDs | etwa 15 mA | Datenblätter |
| Relaisspule | 71 mA (0,36 W), zieht ab 3,75 V an | Datenblatt |
| DMX isoliert (B0505S + ISO3088) | etwa 40 mA Empfang, 90 mA Senden | gerechnet |
| IR während des Sendens | 170 mA (33 %) bis 260 mA (50 %) | Abschnitt 2 |
| **Spitze gesamt** | **etwa 1,0 A** | |

- Netzteil 5 V / 1,5 A (steht so auf der Platine) reicht. USB-C: 5,1 kΩ an CC1 und CC2, richtig für 5 V.
- U1 AMS1117-3.3: 1 A, Strombegrenzung ab 0,9 A, Abfall 1,1 V typ. / 1,3 V max. bei 0,8 A. Braucht also mindestens 4,6 V am Eingang;
  bei schwachem Netzteil oder langem Kabel ist das die knappste Stelle. Verlust typ. 0,26 W (zulässig 1,2 W).
- U2 LM66100: 1,5 A, 79–125 mΩ, Abfall bei 0,5 A unter 65 mV.
- Leiterbahnen VBUS und 3V3 durchgehend 0,5 mm; für 1 A in Ordnung.
- B0505S-1WR3: verlangt mindestens 10 % Last (20 mA). Vorhanden: R20 und R24, je 470 Ω parallel = 21,3 mA bei 5,0 V – die Mindestlast ist damit ohne den DMX-Baustein erfüllt (dessen typischer Verbrauch ist im Datenblatt nicht angegeben, höchstens 15 mA). Jeder der beiden Widerstände trägt 53 mW, im ungünstigsten Fall (5,8 V) 72 mW (0805, 125 mW).

## 4. Anschlussbelegungen gegen Datenblatt geprüft – in Ordnung

- U1 AMS1117 (1 Masse, 2 Ausgang, 3 Eingang, Fahne Ausgang).
- U3/U4 E07-400MM10S / E07-900MM10S: 1 VCC, 2/7/16 Masse, 6 Antenne, 12 MISO, 13 MOSI, 14 CSN, 15 SCK, 18 GDO0, 20 GDO2; 1,8–3,6 V.
- U5 TSOP4838: 1 Ausgang, 2 Masse, 3 Versorgung; 2,5–5,5 V; Filter 100 Ω + 10 µF.
- Q1/Q2 AO3400A: 1 Gate, 2 Source, 3 Drain. D1/D3 1N4148WS: Kathode an Anschluss 1 (D1 Freilauf, D3 Gate-Klemme).
- K1 SRD-05VDC-SL-C: Spule an 1 und 4, Wechsler an 5; Öffner/Schließer passen zur Maßzeichnung.
- U6 B0505S: 1 Masse, 2 Eingang, 3 isolierte Masse, 4 isolierte 5 V.
- U7 ISO3088 (Belegung wie ISO3082): 1 Logikversorgung (3,3 V zulässig), 3 R, 4 RE, 5 DE, 6 D, 12 = A, 13 = B, 16 isolierte 5 V.
  XLR: 1 isolierte Masse, 2 = B (Data−), 3 = A (Data+); Eingang Stecker, Ausgang Buchse.
- D2 PSM712: Leitungen an 1 und 2, Masse an 3.
- Kondensatoren: 22 µF/25 V, 10 µF/10 V, 1 µF/50 V, 100 nF/50 V – überall mindestens doppelte Betriebsspannung.

## 5. Zustände beim Einschalten

- IR aus (siehe Abschnitt 2), Relais aus (R12 100 kΩ am Gate von Q2), DMX auf Empfang (R16 10 kΩ an DE).
- Startrelevante ESP-Pins: IO12, IO0, IO2 unbenutzt; IO5 (CS 433) über R4 auf 3,3 V; IO15 (Status-LED 2) beeinflusst nur die Startmeldungen.
- Taster an IO34 mit eigenem 10-kΩ-Widerstand (der Pin hat keinen internen).

</details>
