import Toybox.Application.Storage;
import Toybox.Background;
import Toybox.Lang;
import Toybox.SensorHistory;
import Toybox.System;

(:background)
class PacingBackgroundService extends System.ServiceDelegate {

    private static const HR_THRESHOLD as Number = 110;

    function initialize() {
        ServiceDelegate.initialize();
    }

    function onTemporalEvent() as Void {
        var hr = _latestHeartRate();
        if (hr != null && hr >= HR_THRESHOLD) {
            // Write the flag to persistent storage BEFORE requesting wake.
            // onStart() reads this because state is unreliable in SDK 9.x.
            Application.Storage.setValue("hrAlert", true as Lang.Boolean);
            Background.requestApplicationWake("HR Alert! Heart rate elevated.");
        }
        Background.exit(null);
    }

    // Returns the most recent HR reading from the last 60 seconds, or null.
    private function _latestHeartRate() as Number? {
        if (!(SensorHistory has :getHeartRateHistory)) {
            return null;
        }
        // Default order is ORDER_NEWEST_FIRST, so first next() is the latest sample.
        var iter = SensorHistory.getHeartRateHistory({:period => 1});
        var sample = iter.next() as SensorHistory.SensorSample?;
        if (sample == null || sample.data == null) {
            return null;
        }
        return sample.data as Number;
    }
}
