import Toybox.Test;
import Toybox.Lang;
import Toybox.Graphics;

module Franklin_barrel {

// =============================================================================
// UtilsColorCompat.to8Color
//
// Nearest-neighbor quantization in RGB space (squared Euclidean distance).
// PALETTE8 = [BLACK, WHITE, RED, GREEN, BLUE, YELLOW, CYAN(0x00FFFF), PINK]
//
// Garmin color constants used below:
//   COLOR_BLACK  = 0x000000   (0,   0,   0)
//   COLOR_WHITE  = 0xFFFFFF   (255, 255, 255)
//   COLOR_RED    = 0xFF0000   (255, 0,   0)
//   COLOR_GREEN  = 0x00AA00   (0,   170, 0)
//   COLOR_BLUE   = 0x5555AA   (85,  85,  170)
//   COLOR_YELLOW = 0xFFAA00   (255, 170, 0)
//   COLOR_PINK   = 0xFF55AA   (255, 85,  170)
// =============================================================================

// --- Exact palette matches (d² = 0 → trivially correct) ---

(:test)
function testTo8ColorExactBlack(logger as Test.Logger) as Boolean {
    Test.assert(UtilsColorCompat.to8Color(0x000000) == Graphics.COLOR_BLACK);
    return true;
}

(:test)
function testTo8ColorExactWhite(logger as Test.Logger) as Boolean {
    Test.assert(UtilsColorCompat.to8Color(0xffffff) == Graphics.COLOR_WHITE);
    return true;
}

(:test)
function testTo8ColorExactRed(logger as Test.Logger) as Boolean {
    Test.assert(UtilsColorCompat.to8Color(0xff0000) == Graphics.COLOR_RED);
    return true;
}

(:test)
function testTo8ColorExactGreen(logger as Test.Logger) as Boolean {
    // Garmin COLOR_GREEN = 0x00AA00
    Test.assert(UtilsColorCompat.to8Color(Graphics.COLOR_GREEN) == Graphics.COLOR_GREEN);
    return true;
}

(:test)
function testTo8ColorExactCyan(logger as Test.Logger) as Boolean {
    // 0x00FFFF is in PALETTE8 directly
    Test.assert(UtilsColorCompat.to8Color(0x00ffff) == 0x00ffff);
    return true;
}

// --- Near-match: 1 unit away from a palette entry ---

(:test)
function testTo8ColorNearBlack(logger as Test.Logger) as Boolean {
    // 0x010101 — distance 3 to BLACK, all others much larger
    Test.assert(UtilsColorCompat.to8Color(0x010101) == Graphics.COLOR_BLACK);
    return true;
}

(:test)
function testTo8ColorNearRed(logger as Test.Logger) as Boolean {
    // 0xFF0001 — d²=1 to RED (255,0,0) vs d²≥49152 to WHITE → RED
    Test.assert(UtilsColorCompat.to8Color(0xff0001) == Graphics.COLOR_RED);
    return true;
}

(:test)
function testTo8ColorNearWhite(logger as Test.Logger) as Boolean {
    // 0xFFFFFE — d²=1 to WHITE, all others much larger
    Test.assert(UtilsColorCompat.to8Color(0xfffffe) == Graphics.COLOR_WHITE);
    return true;
}

// --- Interesting nearest-neighbor case ---

(:test)
function testTo8ColorMidGrayMapsToBlue(logger as Test.Logger) as Boolean {
    // 0x808080 = (128,128,128)
    // Squared distances to PALETTE8:
    //   BLACK  (0,0,0)       → 128²×3 = 49152
    //   WHITE  (255,255,255) → 127²×3 = 48387
    //   BLUE   (85,85,170)   → 43²+43²+42² = 5462  ← minimum
    //   others               → all larger
    // So mid-gray maps to BLUE despite the intuition that it would map to WHITE.
    Test.assert(UtilsColorCompat.to8Color(0x808080) == Graphics.COLOR_BLUE);
    return true;
}

(:test)
function testTo8ColorPureGreenMapsToGreen(logger as Test.Logger) as Boolean {
    // 0x00FF00 = (0,255,0)
    // Nearest palette entry is COLOR_GREEN (0,170,0): d²=85²=7225
    // All others are much larger.
    Test.assert(UtilsColorCompat.to8Color(0x00ff00) == Graphics.COLOR_GREEN);
    return true;
}

}

