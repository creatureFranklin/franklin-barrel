import Toybox.Attention;
import Toybox.Lang;

module Franklin_barrel {
    module BacklightUtils {
        // Function to turn on the backlight with a safe fallback
        function turnOnBacklight(maxPower as Float, level as Number) as Void {
            // Some devices (e.g. lower-end Edge models) have no backlight API.
            // Guard with `has` so the calls are only compiled in where supported.
            if (!(Attention has :backlight)) {
                return;
            }

            // Prepare three brightness levels
            var intensityArray = [
                maxPower / 3.0, // low intensity (1/3 power)
                (maxPower * 2.0) / 3.0, // medium intensity (2/3 power)
                maxPower, // high intensity (full power)
            ];

            var failed = false;

            // Try the "newer" method first (with brightness levels)
            try {
                // level is the index 0, 1, or 2 → pick intensity from array
                Attention.backlight(intensityArray[level]);
            } catch (e) {
                // If device doesn't support brightness values, mark as failed
                failed = true;
            }

            // If the first attempt failed → use the older method (just ON/OFF)
            if (failed) {
                try {
                    Attention.backlight(true); // turn on with default brightness
                } catch (e) {
                    // If this fails too, ignore it → app must not crash
                }
            }
        }
    }
}
