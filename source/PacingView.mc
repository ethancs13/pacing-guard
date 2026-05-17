import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.Timer;
import Toybox.WatchUi;

class PacingView extends WatchUi.View {

    private var _isAlert as Boolean;
    private var _vibeTimer as Timer.Timer?;

    function initialize(isAlert as Boolean) {
        View.initialize();
        _isAlert = isAlert;
        _vibeTimer = null;
    }

    function onLayout(dc as Graphics.Dc) as Void {
    }

    function onShow() as Void {
        if (!_isAlert) {
            return;
        }
        _vibrate();
        // Repeat every 3 seconds until the user dismisses.
        _vibeTimer = new Timer.Timer();
        _vibeTimer.start(method(:_vibrate), 3000, true);
    }

    function _vibrate() as Void {
        if (Attention has :vibrate) {
            Attention.vibrate([
                new Attention.VibeProfile(100, 600),
                new Attention.VibeProfile(  0, 200),
                new Attention.VibeProfile(100, 600)
            ] as Array<Attention.VibeProfile>);
        }
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        var cx = dc.getWidth()  / 2;
        var cy = dc.getHeight() / 2;

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        if (_isAlert) {
            dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_BLACK);
            dc.drawText(cx, cy - 40, Graphics.FONT_LARGE,
                "HR ALERT",            Graphics.TEXT_JUSTIFY_CENTER);
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
            dc.drawText(cx, cy + 15, Graphics.FONT_SMALL,
                "Heart rate elevated!", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(cx, cy + 55, Graphics.FONT_TINY,
                "Tap or press to dismiss", Graphics.TEXT_JUSTIFY_CENTER);
        } else {
            dc.drawText(cx, cy - 35, Graphics.FONT_MEDIUM,
                "Pacing Guard",        Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(cx, cy +  5, Graphics.FONT_SMALL,
                "Active",              Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(cx, cy + 50, Graphics.FONT_TINY,
                "Hold Back to exit",   Graphics.TEXT_JUSTIFY_CENTER);
        }
    }

    function onHide() as Void {
        if (_vibeTimer != null) {
            _vibeTimer.stop();
            _vibeTimer = null;
        }
    }
}

class PacingDelegate extends WatchUi.BehaviorDelegate {

    private var _isAlert as Boolean;

    function initialize(isAlert as Boolean) {
        BehaviorDelegate.initialize();
        _isAlert = isAlert;
    }

    // Touch screen tap — dismiss alert or ignore on normal view.
    function onTap(evt as WatchUi.ClickEvent) as Boolean {
        if (_isAlert) {
            System.exit();
        }
        return true;
    }

    // Any hardware button — dismiss alert.
    function onKey(evt as WatchUi.KeyEvent) as Boolean {
        if (_isAlert) {
            System.exit();
        }
        return false;
    }

    function onBack() as Boolean {
        if (_isAlert) {
            System.exit();
        } else {
            WatchUi.popView(WatchUi.SLIDE_RIGHT);
        }
        return true;
    }
}
