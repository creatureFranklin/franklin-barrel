# FranklinBarrel

A small [Connect IQ Barrel](https://developer.garmin.com/connect-iq/core-topics/shareable-libraries/) (shareable library) of view-independent, device-agnostic helpers for Garmin Monkey C apps, extracted from [Brighty](https://github.com/creatureFranklin/Brighty-garmin-flashlight).

None of these modules depend on app-specific state (settings, resources, etc.) — that's the whole point of a barrel: drop it into any project and use it as-is.

## What's inside

| Module / Class | Purpose |
| --- | --- |
| `ArrayUtils` | Array helpers: `joinArray`, `concatenateArray`, `containsArray`, `indexOfArray`. |
| `MathUtils` | Numeric helpers: `min(a, b)`, `max(a, b)`. |
| `ResourceUtils` | `_t()` — a `WatchUi.loadResource()` shorthand. |
| `BacklightUtils` | `turnOnBacklight()` — safe fallback across old/new Attention APIs. |
| `UiUtils` | Display-shape/touch detection (`isRound`, `isTouch`) and label drawing helpers (fractional position, polar position, rect position, soft-key arc strip). |
| `UtilsColorCompat` | Detects low-color (8-color palette) devices and quantizes any RGB color down to the nearest palette entry. |
| `DeviceButtons` | Defensive detection of physical UP/DOWN buttons (`hasUpButton`, `hasDownButton`) that won't throw on touch-only devices. |
| `DonateHelper` / `QrDonateView` / `QrDonateDelegate` | A generic "QR code + heading" view for a donate/support-me screen. Ships **no resources of its own** — you pass in your own QR bitmaps and heading text/resource. |

Not included on purpose: an auto-off timer and a backlight-keep-alive helper that existed in Brighty were left out of this barrel because they were wired directly to Brighty's own settings class. If you want those too, copy them into your app and swap the settings lookups for your own.

## Installing

**Option A — VS Code (recommended)**
1. Command Palette → `Monkey C: Configure Monkey Barrel`.
2. Point it at this repo (or a local clone) and give it a barrel path/annotation name.
3. VS Code will add an entry to your `barrels.jungle` and a `<iq:depends>` entry to your `manifest.xml`.

**Option B — manual**

In your app's `manifest.xml`:
```xml
<iq:barrels>
    <iq:depends name="FranklinBarrel" version="0.1.0"/>
</iq:barrels>
```

In a `barrels.jungle` next to your `monkey.jungle` (or appended to `monkey.jungle` itself):
```
FranklinBarrel = ../FranklinBarrel
base.barrelPath = $(base.barrelPath);$(FranklinBarrel)
```

Then build with both jungle files, e.g. `monkeyc -f monkey.jungle;barrels.jungle ...` (VS Code's Monkey C extension does this for you automatically once the barrel is configured).

## Usage examples

All of the barrel's code lives inside the `Franklin_barrel` module (this is the
`module` name declared in the barrel's `manifest.xml`, and it's how Connect IQ
namespaces a barrel). In a consuming app, either fully qualify the calls
(`Franklin_barrel.Utils.min(...)`) or add a `using` alias at the top of your file:

```monkeyc
using Franklin_barrel as FB;

// Array + numeric helpers
var closest = FB.MathUtils.min(a, b);
var idx = FB.ArrayUtils.indexOfArray(colors, Graphics.COLOR_RED);

// Display helpers
if (FB.UiUtils.isRound(dc)) { ... }
FB.UiUtils.drawLabelFrac(dc, "Hold to toggle", Graphics.COLOR_WHITE, Graphics.FONT_XTINY, 0.5, 0.9);

// Color compatibility
var safeColor = FB.UtilsColorCompat.normalize(0x00AA00);

// Physical buttons
if (FB.DeviceButtons.hasUpButton()) { ... }

// Backlight (safe fallback across Attention API versions)
FB.BacklightUtils.turnOnBacklight(100.0, 2);

// Donate / support-me QR screen
FB.DonateHelper.showQrView([
    { :size => 256.0, :id => Rez.Drawables.img_qr_256 },
    { :size => 192.0, :id => Rez.Drawables.img_qr_192 },
    { :size => 96.0,  :id => Rez.Drawables.img_qr_096 },
], Rez.Strings.supportMe);
```

## Testing

`test/` contains unit tests for `ArrayUtils`, `MathUtils`, and `UtilsColorCompat`. Run them the same way as any Connect IQ unit-test build:

```
barreltest -f monkey.jungle -d <device> -o bin/test.prg -y <developer_key>
connectiq <device> -s bin/test.prg
```

(Barrels build with `barreltest` — the barrel manifest has no `iq:application`
tag, so plain `monkeyc` won't build it.)

## License

MIT — see [LICENSE](LICENSE).
