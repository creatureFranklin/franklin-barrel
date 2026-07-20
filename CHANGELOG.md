# Changelog

## 0.1.0 - 2026-07-20

Initial extraction from [Brighty](https://github.com/creatureFranklin/Brighty-garmin-flashlight).

All barrel code lives under the `Franklin_barrel` module (matching the manifest's
`module` attribute). Supported product list mirrors Brighty's.

- `ArrayUtils` — array helpers (`joinArray`, `concatenateArray`, `containsArray`, `indexOfArray`)
- `MathUtils` — numeric helpers (`min`)
- `ResourceUtils` — `_t()` resource-loading shorthand
- `BacklightUtils` — safe `turnOnBacklight()` fallback across old/new Attention APIs
- `UiUtils` — display shape/touch detection, label drawing helpers
- `UtilsColorCompat` — low-color device detection and palette quantization
- `DeviceButtons` — safe physical button detection
- `DonateHelper` / `QrDonateView` / `QrDonateDelegate` — generic QR/donate view,
  refactored to take resource ids as parameters instead of hardcoding them
