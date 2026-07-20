import Toybox.Lang;

module Franklin_barrel {
    module MathUtils {
        function min(a as Number, b as Number) {
            return a < b ? a : b;
        }

        function max(a as Number, b as Number) {
            return a > b ? a : b;
        }
    }
}
