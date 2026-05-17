import Toybox.Application;
import Toybox.Application.Storage;
import Toybox.Background;
import Toybox.Lang;
import Toybox.System;
import Toybox.Time;
import Toybox.WatchUi;

class PacingApp extends Application.AppBase {

    // Set in onStart() when woken by the background HR alert.
    // Read by getInitialView() to choose the alert vs. normal view.
    var wokenByBackground as Boolean = false;

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Lang.Dictionary?) as Void {
        // Background service writes "hrAlert" to Storage before calling
        // requestApplicationWake — more reliable than reading state in SDK 9.x.
        var hrAlert = Storage.getValue("hrAlert");
        if (hrAlert instanceof Lang.Boolean && hrAlert as Lang.Boolean) {
            Storage.deleteValue("hrAlert");
            wokenByBackground = true;
        } else if (Background.getTemporalEventRegisteredTime() == null) {
            Background.registerForTemporalEvent(new Time.Duration(5 * 60));
        }
    }

    // (:typecheck(false)) suppresses background-context type errors for methods
    // that use foreground-only APIs (WatchUi, Timer, Attention). These methods
    // are never called in the background context at runtime.
    (:typecheck(false))
    function onStop(state as Lang.Dictionary?) as Void {
    }

    (:typecheck(false))
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [new PacingView(wokenByBackground), new PacingDelegate(wokenByBackground)];
    }

    // Base class declares an untyped Array return; (:typecheck(false)) avoids
    // the override-mismatch the strict checker would otherwise raise.
    (:typecheck(false))
    function getServiceDelegate() {
        return [new PacingBackgroundService()];
    }
}

function getApp() as PacingApp {
    return Application.getApp() as PacingApp;
}
