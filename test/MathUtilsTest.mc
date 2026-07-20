import Toybox.Test;
import Toybox.Lang;

module Franklin_barrel {

// =============================================================================
// MathUtils.min
// =============================================================================

(:test)
function testMinReturnsFirstWhenSmaller(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.min(3, 5) == 3);
    return true;
}

(:test)
function testMinReturnsSecondWhenSmaller(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.min(5, 3) == 3);
    return true;
}

(:test)
function testMinReturnsValueWhenEqual(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.min(4, 4) == 4);
    return true;
}

(:test)
function testMinNegativeNumbers(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.min(-10, -3) == -10);
    return true;
}

(:test)
function testMinNegativeAndPositive(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.min(-1, 1) == -1);
    return true;
}

(:test)
function testMinZeroAndPositive(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.min(0, 7) == 0);
    return true;
}

// =============================================================================
// MathUtils.max
// =============================================================================

(:test)
function testMaxReturnsFirstWhenLarger(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.max(5, 3) == 5);
    return true;
}

(:test)
function testMaxReturnsSecondWhenLarger(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.max(3, 5) == 5);
    return true;
}

(:test)
function testMaxReturnsValueWhenEqual(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.max(4, 4) == 4);
    return true;
}

(:test)
function testMaxNegativeNumbers(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.max(-10, -3) == -3);
    return true;
}

(:test)
function testMaxNegativeAndPositive(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.max(-1, 1) == 1);
    return true;
}

(:test)
function testMaxZeroAndNegative(logger as Test.Logger) as Boolean {
    Test.assert(MathUtils.max(0, -7) == 0);
    return true;
}

}
