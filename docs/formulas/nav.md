# Navigation – Formulas and Background

Functions in `src/nav/` covering the most common en-route navigation
calculations for VFR and IFR flight planning.

---

## NavTas – True Airspeed

### Background

An aircraft's airspeed indicator reads **Indicated Airspeed (IAS)**: the
dynamic pressure of the airflow, calibrated for sea-level ISA density.
As altitude increases, air density decreases, so the same IAS corresponds
to a higher actual speed through the air — **True Airspeed (TAS)**.

### Formula

Rule-of-thumb approximation (±2 % up to ~25 000 ft):

```
TAS = IAS × (1 + (ALT / 1 000) × 0.02)
```

| Symbol | Description | Unit |
|--------|-------------|------|
| IAS | Indicated Airspeed | kt |
| ALT | Pressure altitude | ft |
| TAS | True Airspeed | kt |

### Examples

| IAS | ALT | TAS |
|-----|-----|-----|
| 100 kt | 0 ft (sea level) | 100 kt |
| 100 kt | 5 000 ft | 110 kt |
| 120 kt | 8 000 ft | 139.2 kt |
| 150 kt | 10 000 ft | 180 kt |

### Usage on HP Prime

```
NavTas(120, 8000)   → 139.2
NavTas(150, 10000)  → 180
```

### Limitations

The 2 %/1 000 ft rule assumes standard ISA temperature. In non-standard
conditions (hot or cold day) the error grows. For precise calculations
above FL250, use the full density-altitude formula incorporating
outside air temperature.

---

## NavWca – Wind Correction Angle

### Background

When a crosswind blows across the intended track, the aircraft must
point its nose into the wind — applying a **Wind Correction Angle (WCA)**
— so that the resulting ground track matches the desired course.

### Wind Triangle

```
        N
        ↑
        |  WD (wind from)
        |↗
   TRK ←●← HDG = TRK + WCA
        |
```

The wind vector, TAS vector, and groundspeed vector form a triangle.
Applying the sine rule:

```
sin(WCA) / WS = sin(WA) / TAS
WCA = arcsin( sin(WA) × WS / TAS )
where WA = WD − TRK
```

| Symbol | Description | Unit |
|--------|-------------|------|
| WD | Wind direction (from which wind blows) | °true |
| WS | Wind speed | kt |
| TRK | Desired track over the ground | °true |
| TAS | True Airspeed | kt |
| WCA | Wind Correction Angle (result) | ° |

**Sign convention:** positive WCA = turn right of track; negative = turn left.

### Examples

| WD | WS | TRK | TAS | WCA | Meaning |
|----|----|-----|-----|-----|---------|
| 270° | 20 kt | 360° | 100 kt | −11.5° | West wind → correct left |
| 090° | 20 kt | 360° | 100 kt | +11.5° | East wind → correct right |
| 360° | 30 kt | 360° | 150 kt | 0° | Direct headwind, no correction |
| 180° | 30 kt | 360° | 150 kt | 0° | Direct tailwind, no correction |

### Usage on HP Prime

```
NavWca(270, 20, 360, 100)   → -11.536...
NavWca(90,  20, 360, 100)   → +11.536...
```

To get the required heading:
```
HDG = TRK + NavWca(WD, WS, TRK, TAS)
```

---

## NavWind – Headwind and Crosswind Components

### Background

Runway operations and performance calculations require the wind
to be resolved into two components relative to the runway heading:

- **Headwind (HW):** the component opposing forward motion — reduces
  take-off and landing roll.
- **Crosswind (XW):** the component perpendicular to the runway — must
  remain within the aircraft's crosswind limit.

### Formula

```
angle = WD − HDG
HW    = WS × cos(angle)
XW    = WS × sin(angle)
```

| Symbol | Description | Unit |
|--------|-------------|------|
| WD | Wind direction (from) | °true |
| WS | Wind speed | kt |
| HDG | Runway heading or track axis | °true |
| HW | Headwind component (result) | kt |
| XW | Crosswind component (result) | kt |

**Sign convention:**
- HW > 0 → headwind; HW < 0 → tailwind
- XW > 0 → wind from the right; XW < 0 → wind from the left

### Examples

Wind 270°/15 kt, runway 27 (270°):

```
angle = 270 − 270 = 0°
HW = 15 × cos(0°) = 15 kt   (pure headwind)
XW = 15 × sin(0°) =  0 kt   (no crosswind)
```

Wind 310°/20 kt, runway 27 (270°):

```
angle = 310 − 270 = 40°
HW = 20 × cos(40°) ≈ 15.3 kt
XW = 20 × sin(40°) ≈ 12.9 kt  (from the right)
```

### Usage on HP Prime

```
NavWind(270, 15, 270)    → {15, 0}
NavWind(310, 20, 270)    → {15.321..., 12.855...}
```

---

## NavFuel – Fuel Burn for a Leg

### Background

Fuel planning is based on three quantities: the distance to fly, the
groundspeed (which determines flight time), and the engine's fuel flow
rate. The fuel unit (kg, litres, US gallons) is whatever unit is used
for fuel flow; no conversion is performed.

### Formula

```
time   = DIST / GS     [h]
fuel   = FF × time
```

| Symbol | Description | Unit |
|--------|-------------|------|
| DIST | Leg distance | NM |
| GS | Ground Speed | kt (= NM/h) |
| FF | Fuel Flow rate | any unit/h |
| fuel | Fuel required (result) | same unit as FF × h |

### Examples

| DIST | GS | FF | Fuel |
|------|----|----|------|
| 120 NM | 120 kt | 30 L/h | 30 L |
| 250 NM | 100 kt | 25 L/h | 62.5 L |
| 60 NM | 90 kt | 20 kg/h | 13.3 kg |

### Usage on HP Prime

```
NavFuel(120, 120, 30)   → 30
NavFuel(250, 100, 25)   → 62.5
NavFuel(60,   90, 20)   → 13.333...
```

### Note

`GS` is the **groundspeed**, not TAS. Always correct for wind before
passing GS into this function (GS = TAS ± headwind component).

---

## NavTopD – Top of Descent Distance

### Background

On approach or prior to descent, the pilot needs to know **when to
begin descending** so as to arrive at the target altitude exactly over
the intended fix. The **Top of Descent (TOD)** is the point along
the route where the descent must start.

### Formula

```
alt_diff  = ALT_NOW − ALT_TGT      [ft]
dist_ft   = alt_diff / tan(ANGLE)  [ft]
dist_NM   = dist_ft / 6 076.12     [NM]
```

The conversion factor 6 076.12 ft/NM is the standard international
definition (1 NM = 1 852 m = 6 076.115 ft).

| Symbol | Description | Unit |
|--------|-------------|------|
| ALT_NOW | Current (cruise) altitude | ft |
| ALT_TGT | Target altitude at the fix | ft |
| ANGLE | Desired descent path angle | ° |
| dist_NM | TOD distance from the target fix (result) | NM |

### Standard 3° descent gradient

At 3° the rule of thumb is approximately **300 ft per NM**
(or 3 NM per 1 000 ft). `NavTopD` calculates the precise value.

### Examples

| ALT_NOW | ALT_TGT | ANGLE | TOD distance |
|---------|---------|-------|-------------|
| 10 000 ft | 2 000 ft | 3° | 26.4 NM |
| 8 000 ft | 0 ft | 3° | 25.3 NM |
| 5 000 ft | 1 000 ft | 3° | 13.9 NM |
| 8 000 ft | 0 ft | 2.5° | 30.3 NM |

### Usage on HP Prime

```
NavTopD(10000, 2000, 3)   → 26.396...
NavTopD(8000,     0, 3)   → 25.305...
NavTopD(8000,     0, 2.5) → 30.348...
```

### Typical workflow

1. Determine current cruise altitude and target altitude at the fix.
2. Decide on the descent angle (3° is standard for most light aircraft).
3. Calculate TOD distance: `NavTopD(ALT_NOW, ALT_TGT, 3)`.
4. Start descending when the distance to the fix equals the TOD distance.
