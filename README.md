# Pacing Guard

A Garmin Connect IQ watch app that monitors heart rate in the background and alerts you when it exceeds a threshold. Designed for anyone who needs to stay below a target HR — pacing during rehab, aerobic base training, or managing a cardiac condition.

## How it works

- Runs a background service that checks heart rate every 5 minutes via `SensorHistory`
- If HR exceeds the threshold (default: 110 BPM), the app wakes itself to the foreground
- Shows a red alert screen and vibrates repeatedly until you tap or press to dismiss
- Otherwise stays completely invisible — no battery drain, no screen interruption

## Documentation

- [Connect IQ Developer Docs](https://developer.garmin.com/connect-iq/overview/)
- [Monkey C Language Reference](https://developer.garmin.com/connect-iq/reference-guides/monkey-c-reference/)
- [Connect IQ API Reference](https://developer.garmin.com/connect-iq/api-docs/)
- [Background Services Guide](https://developer.garmin.com/connect-iq/core-topics/background-processes/)
- [SensorHistory API](https://developer.garmin.com/connect-iq/api-docs/Toybox/SensorHistory.html)

## Setup

1. Install the [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) (tested on SDK 9.1.0)
2. Install the [VS Code Monkey C extension](https://marketplace.visualstudio.com/items?itemName=garmin.monkey-c)
3. Open this folder in VS Code — `.vscode/settings.json` points to the SDK path (update if yours differs)
4. `Ctrl+Shift+P` → `Monkey C: Build and Run for Simulator` to test

## Changing the HR threshold

Edit `HR_THRESHOLD` in [source/PacingBackgroundService.mc](source/PacingBackgroundService.mc):

```monkeyc
private static const HR_THRESHOLD as Number = 110;
```

## Supported devices

Fenix 5/5S/5X, 6/6S/6X Pro, 7/7S/7X, Forerunner 245/245M/945/955/265/965, Vivoactive 4/4S, Venu 2/2S
