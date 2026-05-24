# Conversions – Reference Values and Examples

Functions in `src/conv/` cover the most common unit conversions in
aviation. All conversion factors are exact by international definition
unless noted otherwise.

---

## Volume – US gallons ↔ Litres

**1 US gal = 3.785 411 784 L** (exact)

| Function | Formula |
|----------|---------|
| `ConvUsgalToL(USGAL)` | L = USGAL × 3.785 411 784 |
| `ConvLToUsgal(L)` | USGAL = L / 3.785 411 784 |

### Examples

| US gal | Litres |
|--------|--------|
| 1 | 3.785 |
| 10 | 37.85 |
| 20 | 75.71 |
| 40 | 151.42 |

```
ConvUsgalToL(20)   → 75.708...
ConvLToUsgal(100)  → 26.417...
```

---

## Fuel mass – 100LL Avgas

Aviation gasoline 100LL (low-lead) has a standard planning density of
**0.720 kg/L** at +15 °C ISA sea level.  Actual density varies between
roughly 0.695 and 0.750 kg/L with temperature; the 0.720 value is used
for flight-plan fuel calculations.

| Function | Formula |
|----------|---------|
| `ConvAvgasLToKg(L)` | kg = L × 0.720 |
| `ConvAvgasUsgalToKg(USGAL)` | kg = USGAL × 3.785 411 784 × 0.720 |

### Derived constant

1 US gal of 100LL = 3.785 411 784 × 0.720 ≈ **2.726 kg**

### Examples

| Volume | Mass |
|--------|------|
| 50 L | 36.0 kg |
| 100 L | 72.0 kg |
| 10 US gal | 27.3 kg |
| 20 US gal | 54.5 kg |

```
ConvAvgasLToKg(100)         → 72.0
ConvAvgasUsgalToKg(20)      → 54.509...
```

---

## Altitude – Feet ↔ Metres

**1 ft = 0.3048 m** (exact)

| Function | Formula |
|----------|---------|
| `ConvFtToM(FT)` | m = ft × 0.3048 |
| `ConvMToFt(M)` | ft = m / 0.3048 |

### Common reference values

| Feet | Metres | Context |
|------|--------|---------|
| 1 000 ft | 304.8 m | |
| 5 000 ft | 1 524.0 m | |
| 10 000 ft | 3 048.0 m | standard transition level in many countries |
| 35 000 ft | 10 668.0 m | typical airliner cruise |
| 1 200 m | 3 937.0 ft | |

```
ConvFtToM(10000)   → 3048.0
ConvMToFt(1000)    → 3280.839...
```

---

## Distance – Nautical Miles ↔ Kilometres

**1 NM = 1.852 km** (exact)

| Function | Formula |
|----------|---------|
| `ConvNmToKm(NM)` | km = NM × 1.852 |
| `ConvKmToNm(KM)` | NM = km / 1.852 |

### Examples

| NM | km |
|----|-----|
| 1 | 1.852 |
| 10 | 18.52 |
| 100 | 185.2 |

```
ConvNmToKm(100)   → 185.2
ConvKmToNm(200)   → 107.991...
```

---

## Speed – Knots ↔ km/h

**1 kt = 1 NM/h = 1.852 km/h** (exact)

| Function | Formula |
|----------|---------|
| `ConvKtToKmh(KT)` | km/h = kt × 1.852 |
| `ConvKmhToKt(KMH)` | kt = km/h / 1.852 |

### Common reference values

| kt | km/h | Context |
|----|------|---------|
| 70 | 129.6 | typical light-aircraft approach speed |
| 100 | 185.2 | typical cruise speed |
| 120 | 222.2 | |
| 250 | 463.0 | speed limit below FL100 |

```
ConvKtToKmh(100)   → 185.2
ConvKmhToKt(300)   → 161.987...
```

---

## Pressure – hPa ↔ inHg (QNH)

**1 inHg = 33.863 886 67 hPa**  (derived from standard atmosphere)

Standard atmosphere: **1 013.25 hPa = 29.921 inHg**

| Function | Formula |
|----------|---------|
| `ConvHpaToInhg(HPA)` | inHg = hPa / 33.863 89 |
| `ConvInhgToHpa(INHG)` | hPa = inHg × 33.863 89 |

### Common QNH values

| hPa | inHg |
|-----|------|
| 980 | 28.94 |
| 1 000 | 29.53 |
| 1 013.25 | 29.92 (ISA standard) |
| 1 030 | 30.42 |

```
ConvHpaToInhg(1013.25)   → 29.921...
ConvInhgToHpa(29.92)     → 1013.07...
```
