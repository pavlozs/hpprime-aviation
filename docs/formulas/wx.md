# Weather / Atmosphere – Formulas and Background

Functions in `src/wx/` cover standard atmosphere calculations that are
independent of any specific aircraft type.

---

## WxDa – Density Altitude

### Background

**Density Altitude (DA)** is the altitude in the International Standard
Atmosphere (ISA) that corresponds to the actual air density at a given
location.  It is the single most important performance parameter:

- **High DA** → thin air → reduced engine power, reduced lift, longer
  take-off roll, reduced climb rate.
- **Low DA** → dense air → better performance.

DA equals pressure altitude only when the temperature is exactly ISA
standard.  On a hot day, DA is higher than PA; on a cold day, lower.

### Formula

```
OAT_ISA = 15 − (PA / 1 000) × 2      [°C]   ISA temp at pressure altitude
ΔT      = OAT − OAT_ISA              [°C]   temp deviation from ISA
DA      = PA + 120 × ΔT              [ft]
```

| Symbol | Description | Unit |
|--------|-------------|------|
| PA | Pressure Altitude (altimeter set to 1013.25 hPa) | ft |
| OAT | Actual Outside Air Temperature | °C |
| DA | Density Altitude (result) | ft |

The factor **120 ft/°C** is the FAA approximation.  The precise ICAO
formula differs by less than 1 % below FL200.

### Examples

| PA | OAT | ISA temp | ΔT | DA |
|----|-----|----------|-----|-----|
| 0 ft | +15 °C | +15 °C | 0 °C | 0 ft (standard day) |
| 0 ft | +30 °C | +15 °C | +15 °C | +1 800 ft |
| 5 000 ft | +25 °C | +5 °C | +20 °C | 7 400 ft |
| 5 000 ft | −5 °C | +5 °C | −10 °C | 3 800 ft |
| 8 000 ft | +20 °C | −1 °C | +21 °C | 10 520 ft |

### Usage on HP Prime

```
WxDa(0,    15)   → 0         (ISA standard sea level)
WxDa(0,    30)   → 1800      (hot day at sea level)
WxDa(5000, 25)   → 7400
WxDa(8000, 20)   → 10520
```

### Practical significance

A light aircraft with a published sea-level take-off distance of 400 m
may require **600–700 m** at DA = 5 000 ft on a hot summer day.
Always check DA before departure from high-altitude or hot airfields.

---

## WxOat – ISA Temperature at Altitude

### Background

The **International Standard Atmosphere (ISA)** defines a standard
temperature profile used as a reference for all aviation performance
data and altimetry.

### Formula

```
Below tropopause (ALT ≤ 36 089 ft):
  OAT_ISA = 15 − (ALT / 1 000) × 2     [°C]
  Lapse rate: 2 °C per 1 000 ft (= 6.5 °C/km)

At and above tropopause (ALT > 36 089 ft):
  OAT_ISA = −56.5 °C  (isothermal — temperature constant in lower stratosphere)
```

| Symbol | Description | Unit |
|--------|-------------|------|
| ALT | Pressure altitude | ft |
| OAT_ISA | ISA standard temperature (result) | °C |

### Reference values

| Altitude | ISA temperature |
|----------|----------------|
| 0 ft (MSL) | +15.0 °C |
| 2 000 ft | +11.0 °C |
| 5 000 ft | +5.0 °C |
| 8 000 ft | −1.0 °C |
| 10 000 ft | −5.0 °C |
| 14 000 ft | −13.0 °C |
| 18 000 ft | −21.0 °C |
| 36 089 ft (tropopause) | −56.5 °C |
| 40 000 ft | −56.5 °C |

### Usage on HP Prime

```
WxOat(0)      → 15.0
WxOat(5000)   → 5.0
WxOat(10000)  → -5.0
WxOat(40000)  → -56.5
```

### ISA deviation

The difference between actual OAT and ISA temperature is called
**ISA deviation** (also written ISA+N or ISA−N):

```
ISA deviation = OAT − WxOat(ALT)
```

A day with OAT = +20 °C at 5 000 ft is described as **ISA+15**
(since ISA at 5 000 ft is +5 °C).  This notation appears in weather
reports, NOTAMs, and aircraft performance tables.
