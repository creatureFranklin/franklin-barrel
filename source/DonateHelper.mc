using Toybox.WatchUi as Ui;
using Toybox.Graphics as Gfx;
using Toybox.System as Sys;
import Toybox.Lang;

module Franklin_barrel {
    //! Generic "QR code + heading" view, typically used for a donation / support-me
    //! screen. This barrel ships no resources of its own - the consuming app
    //! supplies its own QR bitmaps and heading text/resource.
    class QrDonateView extends Ui.View {
        private var _sizeOptions as Array;
        private var _title;
        private var _bmp;
        private var _bmpSize as Float;
        private var _x as Float;
        private var _y as Float;

        private const TOP_PAD = 24;
        private const BOTTOM_PAD = 24;

        //! sizeOptions: Array of { :size => Float, :id => ResourceId }, describing
        //!              the app's QR bitmap resources, ordered from LARGEST to
        //!              smallest, e.g.:
        //!                [ { :size => 256.0, :id => Rez.Drawables.img_qr_256 },
        //!                  { :size => 192.0, :id => Rez.Drawables.img_qr_192 }, ... ]
        //! title:       Either an already-resolved Lang.String, or a
        //!              Lang.ResourceId (e.g. Rez.Strings.supportMe) that will be
        //!              resolved via WatchUi.loadResource().
        function initialize(sizeOptions as Array, title) {
            View.initialize();
            _sizeOptions = sizeOptions;
            _title = title;
            _bmpSize = 0.0;
            _x = 0.0;
            _y = 0.0;
        }

        //! Picks the largest bitmap that still fits within maxSize.
        //! Falls back to the smallest option if none fit.
        function pickQrId(maxSize as Lang.Float) {
            for (var i = 0; i < _sizeOptions.size(); i += 1) {
                if (_sizeOptions[i][:size] <= maxSize) {
                    _bmpSize = _sizeOptions[i][:size];
                    return _sizeOptions[i][:id];
                }
            }
            var last = _sizeOptions[_sizeOptions.size() - 1];
            _bmpSize = last[:size];
            return last[:id];
        }

        function onLayout(dc as Gfx.Dc) {
            var w = dc.getWidth();
            var h = dc.getHeight();

            var availH = h - TOP_PAD - BOTTOM_PAD;

            var candidate = (w < availH ? w : availH) * 0.88;

            var ds = Sys.getDeviceSettings();
            if (ds has :screenShape && ds.screenShape == Sys.SCREEN_SHAPE_ROUND) {
                candidate *= 0.94;
            }

            var qrId = pickQrId(candidate);

            _bmp = Ui.loadResource(qrId);

            _x = (w - _bmpSize) / 2.0;
            _y = TOP_PAD + (availH - _bmpSize) / 2.0;
        }

        function onUpdate(dc as Gfx.Dc) {
            var w = dc.getWidth();
            dc.setColor(Gfx.COLOR_WHITE, Gfx.COLOR_BLACK);
            dc.clear();

            var titleText = (_title instanceof Lang.String) ? _title : ResourceUtils._t(_title);
            dc.drawText(w / 2, 16, Gfx.FONT_XTINY, titleText, Gfx.TEXT_JUSTIFY_CENTER);

            dc.drawBitmap(_x, _y, _bmp);
        }
    }

    // Behavior-aware delegate so the on-screen back (←) and menu (⋮) buttons
    // on touch devices (e.g. Edge) can dismiss the QR view. A plain InputDelegate
    // never receives these behavior callbacks, leaving the user stuck on the screen.
    class QrDonateDelegate extends Ui.BehaviorDelegate {
        function initialize() {
            Ui.BehaviorDelegate.initialize();
        }

        function onBack() as Lang.Boolean {
            Ui.popView(Ui.SLIDE_RIGHT);
            return true;
        }

        function onMenu() as Lang.Boolean {
            Ui.popView(Ui.SLIDE_RIGHT);
            return true;
        }
    }

    //! Convenience wrapper for pushing a QrDonateView + QrDonateDelegate pair.
    module DonateHelper {
        //! sizeOptions: Array of { :size => Float, :id => ResourceId }, largest first.
        //! title:       Lang.String or Lang.ResourceId for the on-screen heading.
        //!
        //! Example (from the consuming app):
        //!   DonateHelper.showQrView([
        //!       { :size => 256.0, :id => Rez.Drawables.img_bmc_qr_256 },
        //!       { :size => 192.0, :id => Rez.Drawables.img_bmc_qr_192 },
        //!       { :size => 96.0,  :id => Rez.Drawables.img_bmc_qr_096 },
        //!   ], Rez.Strings.supportMe);
        function showQrView(sizeOptions as Array, title) as Void {
            Ui.pushView(new QrDonateView(sizeOptions, title), new QrDonateDelegate(), Ui.SLIDE_LEFT);
        }
    }
}
