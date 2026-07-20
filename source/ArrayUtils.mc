import Toybox.Lang;

module Franklin_barrel {
    module ArrayUtils {
        function joinArray(arr as Array?, sep as Lang.String) as String {
            var out = "";
            if (arr == null) {
                return out;
            }

            for (var i = 0; i < arr.size(); i += 1) {
                if (i > 0) {
                    out += sep;
                }
                out += arr[i];
            }
            return out;
        }

        function concatenateArray(arrays as Array<Array?>?) as Array {
            var result = [] as Array;

            if (arrays == null) {
                return result;
            }

            for (var i = 0; i < arrays.size(); i += 1) {
                var arr = arrays[i];
                if (arr != null) {
                    for (var j = 0; j < arr.size(); j += 1) {
                        result.add(arr[j]);
                    }
                }
            }

            return result;
        }

        function containsArray(arr as Array?, value as Number) as Boolean {
            if (arr == null) {
                return false;
            }
            for (var i = 0; i < arr.size(); i += 1) {
                if (arr[i] == value) {
                    return true;
                }
            }
            return false;
        }

        function indexOfArray(arr as Array?, value as Number) as Number {
            if (arr == null) {
                return -1;
            }
            for (var i = 0; i < arr.size(); i += 1) {
                var v = arr[i];
                if (v == value) {
                    return i;
                }
            }
            return -1;
        }
    }
}
