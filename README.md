# YSKY_WAREHOUSE

Kleines ABAP-Lernprojekt zur Vorbereitung auf das Praktikum bei IGZ (SAP Warehouse Automation).

Simuliert die Zuordnung von Lagerpaletten zu Gewichtszonen, inklusive Validierung und Exception Handling.

## Klassen

- `YCL_PALETTE` — Palettendaten, validiert ID und Gewicht
- `YCL_ZONE_CALCULATOR` — berechnet Zone anhand des Gewichts (Schwerlast-/Normal-/Leichtzone)
- `YCL_WAREHOUSE_MANAGER` — Testlauf mit mehreren Paletten (`TRY...CATCH`)
- `YCX_PALETTE_ERROR` — Exception bei ungültigen Paletten­daten