using Toybox.System;
import Toybox.Lang;

module Franklin_barrel {
    module DeviceButtons {
        /**
         * Read inputButtons defensively. `inputButtons` is nullable and is absent
         * on some touch-first devices (e.g. vivoactive 5, Venu 3), where a bitwise
         * op against null throws UnexpectedTypeException. Returns null when unknown.
         */
        function _inputButtons() as Number? {
            try {
                var s = System.getDeviceSettings();
                if (s has :inputButtons) {
                    return s.inputButtons;
                }
            } catch (e) {}
            return null;
        }

        /**
         * Check if device has UP physical button
         */
        public function hasUpButton() as Boolean {
            var buttons = _inputButtons();
            if (buttons != null) {
                return (buttons & System.BUTTON_INPUT_UP) != 0;
            }
            // Unknown -> assume no physical up/down button (touch hint fallback).
            return false;
        }

        /**
         * Check if device has DOWN physical button
         */
        public function hasDownButton() as Boolean {
            var buttons = _inputButtons();
            if (buttons != null) {
                return (buttons & System.BUTTON_INPUT_DOWN) != 0;
            }
            return false;
        }
    }
}
