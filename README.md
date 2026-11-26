# Drehschienen-Werkstatt

Drehschienen (Profilschienen für die Töpferscheibe) im Browser konstruieren und als STL für den 3D-Druck exportieren.

**▶ Online nutzen: [wiegandquartier.github.io/drehschienen](https://wiegandquartier.github.io/drehschienen/)**
Offline: `index.html` herunterladen und per Doppelklick im Browser öffnen. Es wird nichts installiert und nichts hochgeladen.

- Arbeitskante aus Bausteinen: Gerade, Schräge, Bogen (Radius, Bauch/Kehle), Wellen, Freihand-Kurve
- Freiform-Schienen mit Punkten (Ecken oder gerundet)
- Fußfreiraum, Rückenform, Griffmulde, Eckenradien, Löcher
- Kantenfase oder -rundung, ein- oder beidseitig, läuft sauber bis zu den Nachbarkanten durch
- Foto oder Scan unterlegen, kalibrieren und abpausen, Messwerkzeug
- Topf-Silhouette zur Kontrolle
- Import: DXF (als ganze Kontur oder nur als Profilkante)
- Export: STL (geschlossenes Netz), DXF, SVG, OpenSCAD, Projektdatei (JSON)

```
Vorbild (Schiene, Topf, Skizze)
   │  abnehmen: Scan / Foto + Kalibrierung / Konturlehre / Messen
   ▼
Kontur  ──►  Drehschienen-Werkstatt  ◄── DXF aus CAD (optional)
   │  Export
   ├──► STL  → Slicer → Drucker
   ├──► DXF / SVG  → CAD, Laser, Archiv
   └──► SCAD → OpenSCAD
```

## Inhalt

| Datei | Zweck |
|---|---|
| `index.html` | Die App, eine einzige Datei ohne Abhängigkeiten |
| `vorlagen/` | Beispiel-Schienen als `.stl` (druckfertig), `.dxf` (2D) und `.drehschiene.json` (in der App öffnen und anpassen) |
| `openscad/` | Alternative: DXF aus beliebigem CAD → OpenSCAD → STL (`kontur.dxf` ist ein Beispiel) |

---

## Schienentypen

| Typ | Prinzip | in der App |
|---|---|---|
| **Profilschiene** | Die Arbeitskante ist das Negativ des Gefäßprofils. Die Unterkante steht auf Scheibe oder Bat, die Schiene wird außen angelegt und zieht die Form. | Bauart *Profilschiene* |
| **Formschiene** | Freie Außenkontur mit konvexen, konkaven und geraden Abschnitten, mehrere Arbeitskanten an einem Teil | Bauart *Formschiene* |
| **Weiche Schiene** | Nierenform, flexibel, zum Glätten und Verdichten | Formschiene, in **TPU** drucken |
| **Bordüren-Schiene** | Kleine Profile an beiden Längskanten, für Ränder und Zierlinien | Profilschiene, Rücken = *zweites Profil* |

### Bausteine der Arbeitskante

| Baustein | Parameter | erzeugt am Gefäß |
|---|---|---|
| Gerade | Höhe | senkrechte Wand |
| Schräge | Höhe, Versatz x | Fußfase, Konus |
| Bogen „Bauch“ | Höhe, Versatz, Radius | konvexe Wölbung (Schüssel) |
| Bogen „Kehle“ | Höhe, Versatz, Radius | eingezogene Taille, Hals |
| Wellen | Anzahl, Wellenhöhe, Tiefe, Form (Kreisbogen, Sinus, Zickzack) | Wülste oder Rillen |
| Freihand | Punkte | alles andere, z. B. abgepauste Profile |
| Fußfreiraum | Höhe, Rücksprung, Stufe/Schräge | Platz für den Fuß, die Schiene steht trotzdem auf |

### Bausteine des Körpers

| Feature | Varianten | Hinweis |
|---|---|---|
| Rücken | gerade, parallel zur Kante (gebogener Streifen), zweites Profil | Streifenform spart Material und liegt gut in der Hand |
| Griff | Fingerloch (10–14 mm), Griffmulde, Aufhängeloch (5–6 mm) | Loch nicht näher als ca. 5 mm an der Kante |
| Ecken | Radien hinten oben/unten, Kopf der Arbeitskante | |
| Dicke | 4–6 mm | |
| Kante | gerade, Fase ein-/beidseitig, gerundet | eine einseitige Fase druckt am saubersten (nach oben zeigend) |

---

## Vorbilder abnehmen

**Flachbettscanner (am genauesten):** Schiene auflegen und mit 300 dpi scannen. Der Maßstab ist dann exakt `25,4 / 300 = 0,0847 mm/px`. In der App unter *Bildvorlage → Bild laden* den Maßstab eintragen (oder kalibrieren) und Punkte setzen.

**Foto:** Die Schiene auf Karopapier oder neben ein Lineal legen und **senkrecht von oben** aus etwas Abstand fotografieren. In der App auf *Bild kalibrieren* klicken, zwei Linealstriche anklicken und den echten Abstand eingeben.

**Profil direkt vom Gefäß:** Ein Gefäß halbieren (lederhart oder Bruchstück) oder das Profil mit einer **Konturlehre** abnehmen und dann wie beim Foto vorgehen. Die Außenkante des Gefäßes ist direkt die Arbeitskante der Schiene.

**Aus Maßen:** Höhe, Radius und Tiefe direkt als Bogen-Abschnitt eingeben.

**CAD/Zeichnung:** Die Kontur in Inkscape, LibreCAD, FreeCAD oder Fusion zeichnen, als DXF (mm) speichern und in der App mit *DXF importieren* laden.
- *Als komplette Kontur:* geschlossene Außenlinie; innere geschlossene Linien werden zu Löchern.
- *Als Arbeitskante:* eine offene Linie ist nur das Profil, Rücken, Fase und Löcher ergänzt die App.

Inkscape: *Speichern unter → Desktop Cutting Plotter (AutoCAD DXF R14)*, Einheit mm.

## Bedienung

1. Vorlage wählen (oben links) oder *Neu*.
2. Die Arbeitskante aus Abschnitten aufbauen, von unten (Auflage, y = 0) nach oben. Im Bild:
   - Kreis = Abschnittsende, Ziehen ändert Höhe und Versatz
   - Raute = Bogenmitte, Ziehen ändert den Radius
   - Kreuz = Lochmitte
   - Schalter **Topf** zeigt die entstehende Gefäß-Silhouette
3. **Körper:** Breite, Rückenform, Ecken, Griffmulde.
4. **Material & Kante:** Dicke und Kantenform. Die gestrichelte Linie zeigt die Innenkante der Fase.
5. **Löcher** setzen und verschieben.
6. In der Statusleiste stehen Maße, Volumen und Gewicht sowie „Netz geschlossen ✓“. Rote Hinweise beachten.
7. **Export:** STL für den Slicer, DXF oder SVG für CAD und Laser, *Speichern* als `.json` zum Weiterarbeiten. *Als Vorlage merken* legt das Modell im Browser unter „Eigene“ ab.

Maus und Tastatur:
- Mausrad = zoomen
- rechte Maustaste oder Leertaste + Ziehen = verschieben
- Strg/Cmd + Z = rückgängig
- Esc = Messen oder Kalibrieren beenden
- Freiform: Doppelklick = Punkt einfügen, Alt + Klick = löschen, Shift + Klick = Ecke ↔ rund

## Slicer & Druck

| Einstellung | Empfehlung | Grund |
|---|---|---|
| Material | **PETG** (wasserfest, zäh) oder **PLA** (steifer, max. ca. 45 °C) | Schienen sind ständig nass |
| Weich (Nieren) | **TPU 95A** | flexibel wie eine Gummischiene |
| Lage | flach, Fase/Rundung nach **oben** | keine Stützen, Unterseite plan |
| Schichthöhe | 0,12–0,16 mm | feinere Stufen an der Fase |
| Wände | 4–6 Perimeter | die Kante besteht aus vollen Bahnen |
| Füllung | 100 % (oder 40 % Gyroid ab 6 mm Dicke) | kein Wasser in Hohlräumen, steif |
| Oberseite | „Ironing“ (Bügeln) an | glatte Gleitfläche |
| Kantendicke | ≥ 0,6 mm | dünner wird ausgefranst gedruckt |
| Nacharbeit | Arbeitskante mit Nassschleifpapier 400–800 abziehen | glatte Oberfläche am Ton |

## OpenSCAD

`openscad/drehschiene_aus_dxf.scad` liest eine DXF, extrudiert sie, setzt optional Löcher und eine **umlaufende** Fase. Für eine Fase nur an der Arbeitskante ist die App besser geeignet.

## Lizenz

[MIT](LICENSE) © 2026 Wiegand Quartier. Das gilt für App, Vorlagen und Dokumentation.
