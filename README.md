# LiveMaschine

LiveMaschine is a custom Ableton Live Remote Script for the Native Instruments Maschine MK3.

The long-term goal is to build a performance-focused Ableton controller centered around Session View rather than recreating Push.

## Philosophy

LiveMaschine is intended to be:

- Session-first
- Simple
- Predictable
- Performance-oriented
- Built incrementally

## Current Milestone

This repository currently contains only the minimum Remote Script skeleton required for Ableton Live to discover and load `LiveMaschine`.

At this stage, the script only logs a clear load message to Ableton's `Log.txt`.

There is no MIDI handling, controller mapping, clip launching, LED control, or performance functionality yet.

## Installation

Copy the `src/LiveMaschine` folder into Ableton Live's Remote Scripts directory.

Placeholder install locations:

- Windows: `[Ableton install or user Remote Scripts path]/LiveMaschine`
- macOS: `[Ableton app or user Remote Scripts path]/LiveMaschine`

After copying the folder, restart Ableton Live and select `LiveMaschine` as a Control Surface in Ableton's preferences.

## Testing

After Ableton loads the script, open Ableton's `Log.txt` and look for:

```text
LiveMaschine loaded
```

