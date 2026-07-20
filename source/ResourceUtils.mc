using Toybox.WatchUi;
import Toybox.Lang;

module Franklin_barrel {
    module ResourceUtils {
        // Shorthand for WatchUi.loadResource().
        function _t(resource as Lang.ResourceId) {
            return WatchUi.loadResource(resource);
        }
    }
}
