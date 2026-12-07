# Gehäuse für den IR-RF-Controller

*English version: [README.md](README.md)*

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [IR-RF-Controller](../README.de.md). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Der Boden und der Deckel für die Fassung V1.1 sind durch einen Druck in ASA an einer Platine dieser Fassung geprüft. Sie passen zu dieser Fassung der Platine. Diesem Stand gingen mehrere Probedrucke mit Korrekturen voraus. Sie stehen unten. Alle anderen Dateien in diesem Ordner sind in ihrem jetzigen Stand nicht durch einen Druck geprüft, und ihre Fassungen der Platine haben den Status Entwurf.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel | Weitere Teile |
|---|---|---|---|
| V1.1 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V1.2, V1.3 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.0 | `irrf_boden.stl` | `irrf_deckel_v2.stl` | `irrf_led_huelse.stl`, `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.1, V2.2, V2.3, V2.4 | keine Druckdateien | | |
| V2.5 | `irrf_boden_v25.stl` | `irrf_deckel_v25.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.6, V3 Pro | keine Druckdateien | | |

In den Dateinamen bedeutet `stoessel` die Tasterverlängerung, `stopfen` den Blindstopfen und `led_huelse` die Abstandshülse für eine Infrarot-LED.

- **Tasterverlängerung:** ein Stift, der durch ein Loch im Deckel führt. Mit ihm wird der Taster der Platine bei montiertem Deckel gedrückt.
- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J4 in der Wand, wenn J4 nicht benutzt wird. Diese Öffnung hat in allen Deckeln dieselben Maße.
- **V1.1:** Nur diese Kombination ist durch einen Druck an einer Platine geprüft.
- **V1.2 und V1.3:** Diese Fassungen haben den Status Entwurf. Die Dateien sind ihnen zugeordnet, weil die festgehaltenen Änderungen von V1.1 bis V1.3 die Lage keines Anschlusses betreffen. Diese Zuordnung wurde nicht an einer Platine geprüft.
- **V2.0:** Der Deckel ist der Deckel für V1.1 mit einem zusätzlichen Loch. Das Loch befindet sich über der Infrarot-LED LED7, die bei dieser Fassung aufrecht steht. Die LED wird auf die Abstandshülse (Länge 21,5 mm) gesetzt, sodass ihre Spitze 0,8 mm unter der Außenseite des Deckels endet. Der Boden für V2.0 ist dieselbe Datei wie für V1.1. Diese Zuordnung ergibt sich aus der Quelldatei: Der Deckel für V2.0 verwendet dieselben Wandöffnungen wie der Deckel für V1.1.
- **V2.1 bis V2.4:** In diesen Fassungen wurden die Infrarot-LEDs, die 3,5-mm-Buchse und die USB-C-Buchse schrittweise geändert. Die Antennenanschlüsse wurden in V2.5 geändert. Deshalb passen weder die Dateien für V1.1 noch die Dateien für V2.5 zu diesen Fassungen. Dieser Ordner enthält für sie keine Druckdateien.
- **V2.5:** Die Öffnungen entsprechen den Anschlüssen dieser Fassung. Die Öffnung für die USB-C-Buchse ist nur so groß wie das Metallgehäuse der Buchse. Das Loch für die 3,5-mm-Buchse hat einen Durchmesser von 5,6 mm. Die beiden Löcher für die Antennenanschlüsse haben einen Durchmesser von 7,0 mm. Jedes dieser drei Löcher liegt zur Hälfte im Boden und zur Hälfte im Deckel. Jede der vier Infrarot-LEDs, die bei dieser Fassung liegend eingebaut sind, hat ein eigenes Loch mit einem Durchmesser von 6,0 mm.
- **V2.6 und V3 Pro:** Dieser Ordner enthält für diese Fassungen keine Druckdateien.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_boden.stl` | Durch einen Druck in ASA an einer Platine der Fassung V1.1 geprüft. Ergebnis: passt zu dieser Fassung der Platine. |
| `irrf_deckel.stl` | Durch einen Druck in ASA an einer Platine der Fassung V1.1 geprüft. Ergebnis: passt zu dieser Fassung der Platine. |
| `irrf_stopfen.stl` | Ein Probedruck in PLA. Ein Ergebnis zur Passung ist nicht festgehalten. |
| `irrf_stoessel.stl` | Ein Druckergebnis ist nicht festgehalten. |
| `irrf_deckel_v2.stl` | Im jetzigen Stand nicht gedruckt. Ein Probedruck eines früheren Stands in PLA wurde an einer Platine V1.1 geprüft. Die Fassung V2.0 hat den Status Entwurf. |
| `irrf_led_huelse.stl` | Nicht gedruckt. |
| `irrf_boden_v25.stl`, `irrf_deckel_v25.stl` | Nicht gedruckt. |

Die Teile für V1.1 passen zu einer Platine dieser Fassung. Das bedeutet nicht, dass sie fehlerfrei sind. Die Dateien für V2.0 und V2.5 enthalten die späteren Verbesserungen, sind aber nicht durch einen Druck belegt.

## Probedrucke und Korrekturen für V1.1

1. **Stand vom 02.11.2026, Druck in ASA, an einer Platine V1.1 geprüft.** Der Steg zwischen den beiden Antennenöffnungen brach beim Einsetzen der Platine ab. Der Entriegelungshebel (PUSH) des XLR-Anschlusses DMX OUT ließ sich nicht drücken. Es gab keine Öffnungen für Infrarot-LEDs, die liegend eingelötet sind. Die Unterseite der Platine war durch die Öffnungen sichtbar. Korrekturen: eine gemeinsame Öffnung für die 3,5-mm-Buchse und die beiden Antennenanschlüsse; eine Lücke in der Wand über dem Entriegelungshebel; ein Fenster in der oberen Wand für die Infrarot-LEDs und den Infrarot-Empfänger; Mauern auf dem Boden unter allen Öffnungen; ein Blindstopfen für die Öffnung von J4.
2. **Probedruck in PLA.** Die Füße der Antennen lagen am Gehäuse an. Der Deckel verdeckte den Entriegelungshebel weiterhin. Korrekturen: Die Öffnungen für die Antennen wurden ringsum um 2 mm vergrößert; die Lücke über dem Entriegelungshebel reicht jetzt auch in die Deckelfläche hinein.
3. **Probedruck des Deckels in PLA.** Die Lücke über dem Entriegelungshebel war etwa 0,5 mm zu flach. Der Boden hob sich beim Anziehen der Schrauben an einer Ecke ab. Korrekturen: Die Lücke wurde vertieft; die Schraubdome des Deckels liegen jetzt auf der Platine auf, und die Wand des Deckels endet 0,2 mm über dem Boden; die untere Hälfte der Öffnung für die 3,5-mm-Buchse und die Antennenanschlüsse wird jetzt von einer Mauer des Bodens gebildet; die Mauer des Bodens unter den Infrarot-LEDs endet jetzt auf Höhe der Oberseite der Platine; im Deckel wurden Stützrippen ergänzt.
4. **Probedruck des Deckels in PLA, mit den Stützrippen.** Die Schraubdome brachen beim Eindrehen der Schrauben. Das Filament dieses Drucks war von schlechter Qualität. Der Deckel wurde lose auf die Platine gesetzt. In dieser Lage passte er, einschließlich der Stützen an den XLR-Anschlüssen, an der USB-C-Buchse und an der 3,5-mm-Buchse.
5. **Messung an einer Platine V1.1.** Die Achse der Antennenanschlüsse liegt 6,5 mm über der Platine. Im Modell waren 4,2 mm angenommen. Die Löcher für die Antennen wurden auf die gemessene Höhe gesetzt.
6. **Druck von Boden und Deckel in ASA.** Das sind die jetzigen Dateien. Sie passen zu einer Platine der Fassung V1.1.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Die Prüfung an einer Platine V1.1 hat sie bestätigt.
- **Entriegelungshebel von DMX OUT:** Die Wand und die Deckelfläche sind über dem Hebel auf einer Breite von 18 mm offen.
- **Infrarot-LEDs bei V1.1 bis V1.3:** Der Deckel hat in der oberen Wand ein Fenster für die Infrarot-LEDs und den Infrarot-Empfänger. In der Deckelfläche hat er keine Löcher für Infrarot-LEDs. Der Deckel ist für Infrarot-LEDs ausgelegt, die liegend eingelötet sind und über die obere Platinenkante nach außen zeigen. So waren sie bei der Prüfung an der Platine V1.1 eingebaut.
- **Antennenanschlüsse bei V2.5:** Diese Anschlüsse haben einen Gewindeteil mit 17 mm Länge. Das Gewinde führt durch die Wand und wird außen mit einer Zahnscheibe und einer Mutter befestigt. Dieser Zusammenbau ist nicht erprobt.

## Drucken

- Material der geprüften Teile: ASA. Material der Probedrucke: PLA.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Die Tasterverlängerung und die Abstandshülse werden stehend gedruckt.
- Der Boden, die Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel gesteckt. Ihr Kragen verhindert, dass sie herausfällt.
3. Wenn der Blindstopfen verwendet wird, wird er von innen in die Öffnung des Deckels gesteckt. Sein Kragen liegt innen an der Wand an.
4. Der Deckel wird von oben über die Platine gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

## Bedienung bei montiertem Deckel

- Der Taster wird mit der Tasterverlängerung gedrückt.
- Der Deckel hat drei Löcher für einen Schraubendreher über den Schrauben der Relaisklemme.
- Der Deckel hat Löcher über den LEDs PWR, S1 und S2.
- Eine Wand hat eine Öffnung für ein Kabel zur Stiftleiste J4.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

## OpenSCAD-Quelldateien

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Diese Datei hat keinen eigenen Schalter für die Fassung der Platine. Die Variable `teil` am Anfang der Datei wählt das Teil, und der Name des Teils bestimmt die Fassung:

| Wert von `teil` | Teil | Fassung |
|---|---|---|
| `"boden"`, `"deckel"` | Boden, Deckel | V1.1 bis V1.3 |
| `"deckel_v2"`, `"led_huelse"` | Deckel, Abstandshülse | V2.0 |
| `"boden_v21"`, `"deckel_v21"` | Boden, Deckel | V2.5. Die Namen stammen aus einem früheren Stand der Datei. Im jetzigen Stand passen diese Teile nur zu V2.5. |
| `"stoessel"`, `"stopfen"` | Tasterverlängerung, Blindstopfen | alle |

Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Beispiel für die Kommandozeile:

```
openscad -o irrf_deckel.stl -D "teil=\"deckel\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

## Bekannte Grenzen

- Nur der Boden und der Deckel für V1.1 sind in ihrem jetzigen Stand durch einen Druck an einer Platine geprüft.
- Die Zuordnung zu V1.2 und V1.3 wurde nicht an einer Platine geprüft.
- Dieser Ordner enthält keine Druckdateien für V2.1 bis V2.4, V2.6 und V3 Pro.
- Die Maße der Teile für V2.0 und V2.5 stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels. Bei einem Probedruck in PLA brachen die Schraubdome (siehe „Probedrucke und Korrekturen für V1.1“).

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.
