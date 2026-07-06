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

## Development Workflow

During development, the repository should remain the single source of truth.

Instead of manually copying files into Ableton after every change, use a Windows directory junction. The junction creates an Ableton-side `LiveMaschine` folder entry that points directly to this repository's Remote Script source folder:

```text
C:\ProgramData\Ableton\Live 12 Suite\Resources\MIDI Remote Scripts\LiveMaschine
```

points to:

```text
C:\Users\beake\LiveMaschine\src\LiveMaschine
```

To install the development junction, run:

```bat
tools\install-dev-link.bat
```

If Windows blocks access to Ableton's installation folder, run the script as Administrator.

To remove the development junction, run:

```bat
tools\remove-dev-link.bat
```

The remove script only removes the junction inside Ableton's Remote Scripts folder. It does not delete the repository or the source files.

During development, edit files in this repository only. Do not edit the Ableton installation folder directly.

## Testing

After Ableton loads the script, open Ableton's `Log.txt` and look for:

```text
LiveMaschine loaded
```
## Development Philosophy

- Use small milestones with clear pass/fail checkpoints.
- Prefer test-driven development where practical.
- Build a session-first controller before broader features.
- Treat this repository as the source of truth for decisions and notes.
- Keep architecture simple until real needs appear.
- Avoid implementing features before they are needed.
