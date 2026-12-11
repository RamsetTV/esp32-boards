# IR-RF-Controller Dev V2.1 – Nachtrag zur Durchrechnung

Stand 21.11.2026. Gilt zusätzlich zu [Durchrechnung_V2.0.md](../../V2.0/docs/Durchrechnung_V2.0.md); alles dort Gerechnete bleibt gültig.
Soll-Netzliste: `netlist_irrf_v21.mjs` (78 Bauteile, 55 Netze, deckungsgleich mit dem Layout). V2.1 hat den Status Entwurf, alle Werte sind gerechnet.

## 1. Was sich gegenüber V2.0 geändert hat

| Stelle | V2.0 | V2.1 |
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
  Das entspricht der V1.1. R3 trägt höchstens 7 mW (Bauform 0603, 100 mW).
- **Q3 AO3400A:** Schwelle 0,65 bis 1,45 V, bei 2,5 V am Gate höchstens 48 mΩ. Mit 3,3 V vom ESP voll durchgeschaltet;
  Spannungsabfall bei 2,4 mA unter 1 mV. Zulässig 30 V / 5,7 A.
- **R25 = 100 kΩ** vom Gate nach Masse: hält die LED aus, solange GPIO2 nicht treibt (Start, Flashen, ESP abgezogen).
- **GPIO2 als Start-Pin:** muss beim Start Low oder offen sein, damit der ESP32 in den Flash-Modus kommen kann. Am Pin hängen
  nur das Gate (hochohmig) und R25 nach Masse – unschädlich.
- **Dimmen:** PWM vom ESP (in `ir-rf-controller_v2.1.yaml` 1 kHz). Die Gate-Ladung des AO3400A ist klein, der Pin wird dadurch nicht belastet.

## 3. IR-Empfänger an neuer Stelle

- Beschaltung unverändert: 3V3 – R10 100 Ω – U5 Pin 3, C12 10 µF von dort nach Masse; R10 und C12 sitzen direkt neben U5.
- Die Ausgangsleitung IR_RX ist jetzt etwa 38 mm länger und läuft auf der Unterseite unter der LED-Reihe hindurch.
  Der Ausgang des TSOP4838 ist ein langsames, entprelltes Signal (Hüllkurve); beim eigenen Senden sieht der Empfänger die
  LEDs ohnehin optisch. Ein Einfluss auf den Empfang fremder Fernbedienungen ist nicht zu erwarten, aber **nicht gemessen**.

## 4. Offene Punkte

- Wie in der Durchrechnung V2.0: Klinke J7 ausmessen, Keramik statt Tantal am AMS1117, Relaisbahnen nur für Kleinspannung,
  ungeregelte DMX-Versorgung.
- Erledigt am 22.11.2026: Der gezeichnete Schaltplan zeigt V2.1 (Q3, R25, R3 = 1 kΩ, Netz LED_W an Sockel-Pin 15);
  alle fünf Seiten Pin für Pin gegen `netlist_irrf_v21.mjs` geprüft, keine Abweichung. PDFs im Ordner `pdf/`.
