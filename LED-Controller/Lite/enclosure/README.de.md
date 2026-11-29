# Gehäuse für den LED-Controller Lite

*English version: [README.md](README.md)*

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [LED-Controller Lite](../README.de.md). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

Bis zum 25.11.2026 hieß die Platine „Light“. Die Dateinamen in diesem Ordner verwenden noch diesen Namen.

**Prototyp, Work in Progress.** Keine Datei in diesem Ordner ist in ihrem jetzigen Stand gedruckt. Ein früherer Stand des Bodens und der beiden Deckel wurde einmal in ASA gedruckt. Die gebaute Platine V2.0 wurde am 19.11.2026 in dieses frühere Gehäuse eingesetzt. Danach wurden die Dateien geändert. Die Änderungen stehen unten. Sie sind nicht durch einen neuen Druck geprüft. Die Dateien für V2.4 und V2.5 gehören zu Fassungen der Platine, die nicht gebaut sind.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel (einer von beiden) | Wahlweise |
|---|---|---|---|
| V2.0, V2.1, V2.2, V2.3 | `light_boden.stl` | `light_deckel_flach.stl` oder `light_deckel_luefter.stl` | `light_stopfen.stl` |
| V2.4 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.4.stl` oder `light_deckel_luefter_platine_V2.4.stl` | `light_stopfen.stl` |
| V2.5 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.5.stl` oder `light_deckel_luefter_platine_V2.5.stl` | `light_stopfen.stl` |
| Lite S3 | noch kein Gehäuse | | |

In den Dateinamen bedeutet `deckel_flach` den flachen Deckel, `deckel_luefter` den Deckel für einen Lüfter und `stopfen` den Blindstopfen.

- **Flacher Deckel:** Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze.
- **Deckel für einen Lüfter:** Dieser Deckel ist 10 mm höher als der flache Deckel. An der Innenseite des Deckels befindet sich ein Rahmen für einen Lüfter mit den Maßen 40 × 40 × 10 mm. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt. Er bläst Luft in das Gehäuse.
- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J11 in der Wand, wenn J11 nicht benutzt wird. Diese Öffnung hat in allen Deckeln dieselben Maße.

Die drei Dateisätze unterscheiden sich in folgenden Punkten:

- **V2.0 bis V2.3:** Die Vorderseiten des XT60-Anschlusses und der DC-Buchse liegen 1,6 mm und 1,4 mm außerhalb der Platinenkante. Diese Stelle liegt innerhalb der Gehäusewand. Die Stecker reichen deshalb in die Wand hinein. Die Öffnungen für diese beiden Anschlüsse sind größer als die Anschlüsse.
- **V2.4:** Beide Anschlüsse sind nach außen versetzt. Ihre Vorderseiten liegen 2,65 mm außerhalb der Platinenkante. Das sind 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses. Die Öffnungen sind nur so groß wie die Anschlüsse.
- **V2.5:** Der Boden ist derselbe wie für V2.4. Die Mikrofonanschlüsse der Platine sind um 3,43 mm versetzt. Die Schallöffnung des flachen Deckels ist um dieselbe Strecke versetzt. Die Schallöffnung des Deckels für einen Lüfter ist nicht versetzt, weil sonst der Rahmen des Lüfters direkt darunter läge. In beiden Deckeln ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 36,6 mm mit dem flachen Deckel und 46,6 mm mit dem Deckel für einen Lüfter.

## Druckstand

| Datei | Druckstand |
|---|---|
| `light_boden.stl` | Im jetzigen Stand nicht gedruckt. Ein früherer Stand wurde einmal in ASA gedruckt. |
| `light_deckel_flach.stl` | Im jetzigen Stand nicht gedruckt. Ein früherer Stand wurde einmal in ASA gedruckt. |
| `light_deckel_luefter.stl` | Im jetzigen Stand nicht gedruckt. Ein früherer Stand wurde einmal in ASA gedruckt. |
| `light_stopfen.stl` | Nicht gedruckt. |
| `light_boden_platine_V2.4.stl` | Nicht gedruckt. |
| `light_deckel_flach_platine_V2.4.stl`, `light_deckel_luefter_platine_V2.4.stl` | Nicht gedruckt. |
| `light_deckel_flach_platine_V2.5.stl`, `light_deckel_luefter_platine_V2.5.stl` | Nicht gedruckt. |

Der frühere Stand ist der Stand vom 02.11.2026. Die gebaute Platine V2.0 wurde am 19.11.2026 in das gedruckte Gehäuse dieses Stands eingesetzt. Danach wurde Folgendes geändert:

1. **Boden, 19.11.2026:** Auf dem Boden wurden Mauern unter allen Öffnungen des Deckels ergänzt. Sie enden 0,3 mm unter der Oberseite der Platine. Sie verdecken die Unterseite der Platine und die Lötstellen, die vorher durch die Öffnungen sichtbar waren. Am selben Tag wurde der Blindstopfen für die Öffnung von J11 ergänzt.
2. **Boden, 20.11.2026:** Der Boden hat jetzt Senkungen für Zylinderkopfschrauben M3 mit Innensechskant (ISO 4762). Der frühere Stand war für Senkkopfschrauben ausgelegt.
3. **Deckel, 21.11.2026:** Der Schriftzug auf dem Deckel wurde entfernt.
4. **Deckel, 22.11.2026:** Stützrippen wurden ergänzt. Zwei Rippen reichen vom Deckel bis auf den XT60-Anschluss, zwei Rippen bis auf die DC-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand 0,2 mm über dem XT60-Anschluss und 0,15 mm über der DC-Buchse.
5. **Deckel, 22.11.2026:** Die Schraubdome des Deckels liegen jetzt auf der Platine auf. Vorher endeten sie 0,2 mm über der Platine. Die Wand des Deckels endet jetzt 0,2 mm über dem Boden. Der Grund für diese Änderung zeigte sich am Gehäuse des IR-RF-Controllers: Dort hob sich der Boden beim Anziehen der Schrauben an einer Ecke ab.
6. **22.11.2026 und 26.11.2026:** Die Dateien für V2.4 und für V2.5 wurden ergänzt.

Der frühere Stand hat zur gebauten Platine gepasst. Das belegt nicht, dass die jetzigen Dateien ohne Nacharbeit passen. Die jetzigen Dateien enthalten die Korrekturen, sind aber nicht durch einen Druck belegt.

## Drucken

- Der frühere Stand wurde in ASA gedruckt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Der Boden, die Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine auf die vier Abstandshalter des Bodens legen.
2. Wenn der Blindstopfen verwendet wird: den Blindstopfen von innen in die Öffnung des Deckels stecken. Sein Kragen liegt innen an der Wand an.
3. Den Deckel von oben über die Platine setzen.
4. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) von unten durch den Boden und die Platine in die Schraubdome des Deckels drehen. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
5. Das zusammengebaute Gehäuse mit den vier Laschen des Bodens an der Wand befestigen. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Ausgangsklemmen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

## Bedienung bei montiertem Deckel

- Der Schiebeschalter, der Taster und der Infrarot-Empfänger befinden sich in einer Öffnung der oberen Wand. Bei der gebauten V2.0 ragen der Hebel des Schiebeschalters und der Taster etwa 2 bis 4 mm aus der Wand heraus. Dieser Wert ist aus einem Foto geschätzt.
- Der Deckel hat zwölf Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen.
- Der Deckel hat Löcher über den sieben LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Eine Wand hat eine Öffnung für das Kabel zur Stiftleiste J11.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

## OpenSCAD-Quelldateien

`light_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Zwei Variablen am Anfang von `light_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `platine` | Fassung der Platine: `"V2.0"` (Vorgabe, gilt für V2.0 bis V2.3), `"V2.4"` oder `"V2.5"` |
| `teil` | Teil: `"boden"`, `"deckel_flach"`, `"deckel_luefter"`, `"stopfen"`. Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |

Beispiel für die Kommandozeile:

```
openscad -o light_boden_platine_V2.4.stl -D "teil=\"boden\"" -D "platine=\"V2.4\"" light_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält weitere Teile. Für sie enthält dieser Ordner keine Druckdateien:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter_flach`, `lichtleiter_luefter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm, und die Löcher im Deckel haben einen Durchmesser von 2,6 mm. Die Lichtleiter sind nicht gedruckt.
- **Entwurf eines Deckels mit geschlossener Bedienseite** (`deckel_flach_v2`, `boden_v2`, `schieber`, `knopf`). Ein gedruckter Schieber und ein gedruckter Druckknopf betätigen den Schiebeschalter und den Taster der Platine. Zwei Maße dieses Entwurfs sind angenommen und nicht gemessen. Der Entwurf ist nicht gedruckt.
- **Boden-Variante für die Montage hinter dem Abdeckrahmen einer Unterputz-Steckdose** (`boden_steckdose`). Ihre Maße gelten für einen bestimmten Abdeckrahmen. Der jetzige Stand ist nicht gedruckt.

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist in ihrem jetzigen Stand gedruckt (siehe „Druckstand“).
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen. Das gilt besonders für die Dateien für V2.4 und V2.5, weil diese Platinen nicht gebaut sind.
- In den Deckeln für V2.5 ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht. Im Modell vergrößert das den Abstand zwischen dem Schraubdom und einem Stecker auf Pin 1 von J11 von 0,30 mm auf 0,80 mm. Die Deckel für V2.0 bis V2.4 haben diese Änderung nicht.
- Für den Deckel für einen Lüfter mit eingebautem Lüfter sind keine Testergebnisse festgehalten.
- Für die Variante Lite S3 gibt es noch kein Gehäuse.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.
