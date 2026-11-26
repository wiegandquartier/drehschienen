// ============================================================
// Drehschiene aus DXF-Kontur – OpenSCAD-Vorlage
// Alternative zur Browser-App, wenn die Kontur komplett im CAD
// (Fusion, FreeCAD, LibreCAD, Inkscape …) gezeichnet wird.
//
// DXF-Anforderungen: Einheit mm, geschlossene Polylinie(n),
// Ebene "KONTUR" = Außenkante (+ evtl. Innenkonturen = Löcher).
// Export aus der Browser-App funktioniert direkt.
// Danach: F6 (Render) → F7 (STL exportieren).
// ============================================================

datei        = "kontur.dxf";   // DXF im selben Ordner wie diese Datei
ebene        = "KONTUR";       // Layer mit der Kontur ("" = alle Layer)
dicke        = 5;              // Gesamtdicke in mm
fase_breite  = 2.5;            // 0 = keine Fase; Fase läuft rundum (auch an Löchern)
fase_rest    = 1.0;            // Restdicke ganz außen an der Kante
fase_stufen  = 12;             // Auflösung der Fase (mehr = glatter, langsamer)
loecher      = [               // zusätzliche Löcher: [x, y, Durchmesser]
  // [30, 50, 12],
];
spiegeln     = false;          // true = Linkshänder / andere Seite

module kontur() {
  mirror([spiegeln ? 1 : 0, 0, 0])
    difference() {
      if (ebene == "") import(datei); else import(datei, layer = ebene);
      for (l = loecher) translate([l[0], l[1]]) circle(d = l[2], $fn = 64);
    }
}

// Unterseite flach, Fase einseitig oben (druckt ohne Stützen)
union() {
  linear_extrude(height = fase_breite > 0 ? fase_rest : dicke) kontur();
  if (fase_breite > 0) {
    h = (dicke - fase_rest) / fase_stufen;
    for (i = [0 : fase_stufen - 1])
      translate([0, 0, fase_rest + i * h])
        linear_extrude(height = h + 0.001)
          offset(delta = -fase_breite * (i + 1) / fase_stufen) kontur();
  }
}
