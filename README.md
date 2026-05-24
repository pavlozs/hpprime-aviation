# hpprime-aviation

Aviation calculation function library for the **HP Prime** calculator.

## Repository layout

```
src/
├── nav/    ← navigation calculations
├── conv/   ← unit conversions
└── wx/     ← weather / atmosphere

docs/
├── formulas/   ← mathematical background and references
└── usage/      ← how-to guides for the calculator

build/
└── aviation.hpprgm   ← pre-built binary, tracked in the repo
```

Naming convention: the prefix indicates the domain (`Nav`, `Conv`, `Wx`).

## Requirements

| Requirement | Notes |
|-------------|-------|
| **Python 3.10+** | Must be on `PATH` as `python` |
| **[hpprime-pplcompile](https://github.com/pavlozs/hpprime-pplcompile)** | Cloned alongside this repo (see layout below) |
| **GNU Make** *(optional)* | Only needed if you use `make` — see alternatives below |

### Directory layout

```
hpprime/
├── hpprime-aviation/
└── hpprime-pplcompile/
```

## Build

### Windows

```cmd
build.cmd         builds build\aviation.hpprgm
build.cmd clean   removes build\
```

You can also right-click `aviation.json` and choose **Compile HP Prime (.hpprgm)**
if the context menu entry is registered (see [hpprime-pplcompile](https://github.com/pavlozs/hpprime-pplcompile) docs).

### macOS / Linux

```bash
make          # builds build/aviation.hpprgm
make clean    # removes build/
```

---

The build is driven by `aviation.json` (project definition file). To add a new
program, add its `.ppl` file under `src/` and list it in `aviation.json`.

## Installing on the calculator

The file `build/aviation.hpprgm` is already compiled and included in the repository —
**no build step is required** to load it onto the calculator.

1. Open **HP Connectivity Kit**.
2. Drag `build/aviation.hpprgm` onto the calculator icon in the Connectivity Kit window.
3. The programs are now available on the HP Prime under the **Program** catalog.

> To rebuild from source, run `build.cmd` (Windows) or `make` (macOS / Linux).

HP Connectivity Kit and the HP Prime Virtual Calculator (emulator) can be downloaded from:
**https://updates.moravia-consulting.com/**

---

## Functions – nav

Navigation and flight planning. See [docs/formulas/nav.md](docs/formulas/nav.md) for formulas and examples.

| Function | Input | Output | Description |
|----------|-------|--------|-------------|
| `NavTas(IAS, ALT)` | IAS [kt], ALT [ft] | TAS [kt] | True Airspeed from IAS and altitude |
| `NavWca(WD, WS, TRK, TAS)` | WD [°], WS [kt], TRK [°], TAS [kt] | WCA [°] | Wind Correction Angle |
| `NavWind(WD, WS, HDG)` | WD [°], WS [kt], HDG [°] | {HW, XW} [kt] | Headwind and crosswind components |
| `NavFuel(DIST, GS, FF)` | DIST [NM], GS [kt], FF [unit/h] | fuel [unit] | Fuel burn for a leg |
| `NavTopD(ALT_NOW, ALT_TGT, ANGLE)` | ALT [ft], ALT [ft], ANGLE [°] | DIST [NM] | Top-of-descent distance |

## Functions – conv

Unit conversions. See [docs/formulas/conv.md](docs/formulas/conv.md) for reference values and examples.

| Function | Input | Output | Description |
|----------|-------|--------|-------------|
| `ConvUsgalToL(USGAL)` | US gal | L | US gallons → litres |
| `ConvLToUsgal(L)` | L | US gal | Litres → US gallons |
| `ConvAvgasLToKg(L)` | L | kg | Litres of 100LL avgas → kg |
| `ConvAvgasUsgalToKg(USGAL)` | US gal | kg | US gal of 100LL avgas → kg |
| `ConvFtToM(FT)` | ft | m | Feet → metres |
| `ConvMToFt(M)` | m | ft | Metres → feet |
| `ConvNmToKm(NM)` | NM | km | Nautical miles → kilometres |
| `ConvKmToNm(KM)` | km | NM | Kilometres → nautical miles |
| `ConvKtToKmh(KT)` | kt | km/h | Knots → km/h |
| `ConvKmhToKt(KMH)` | km/h | kt | km/h → knots |
| `ConvHpaToInhg(HPA)` | hPa | inHg | Hectopascals → inches of mercury (QNH) |
| `ConvInhgToHpa(INHG)` | inHg | hPa | Inches of mercury → hectopascals |

## Functions – wx

Atmosphere and weather calculations. See [docs/formulas/wx.md](docs/formulas/wx.md) for formulas and examples.

| Function | Input | Output | Description |
|----------|-------|--------|-------------|
| `WxDa(PA, OAT)` | PA [ft], OAT [°C] | DA [ft] | Density Altitude |
| `WxOat(ALT)` | ALT [ft] | OAT [°C] | ISA temperature at altitude |
