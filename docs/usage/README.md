# Návody k použití

## Přenos do HP Prime

1. Otevři **HP Connectivity Kit**
2. Připoj kalkulátor přes USB
3. Přetáhni `.hpprgm` soubory ze `src/` přímo do HP Prime

Soubory `.hpprgm` jsou zároveň zdrojáky i přenosový formát – žádný build krok neexistuje.

## Příklad použití na kalkulátoru

```
NavTas(120; 8000)     → TAS při IAS 120 kt ve výšce 8000 ft
NavWca(270; 15; 360; 140)  → WCA pro vítr 270°/15kt, track 360°, TAS 140kt
NavTopD(8000; 2000; 3)     → TOD vzdálenost pro klesání z FL080 na 2000 ft
```
