# API Notes

Concise reference for Milestone 1. This is not exhaustive documentation.

## Ableton Remote Script Classes

- `ControlSurface`
  - Base class for an Ableton MIDI Remote Script.
  - Expected to own setup, teardown, components, and control elements.
  - Needs investigation: exact lifecycle hooks available in the Live version we target.

- `ControlElement`
  - Base class for physical or logical controls exposed to the script.
  - Useful as the shared concept behind buttons, pads, and other inputs.
  - Needs investigation: the specific constructor and listener APIs available in our Ableton Python environment.

- `ButtonElement`
  - Represents a button-like MIDI control.
  - Immediately relevant for mapping Maschine MK3 pads/buttons to script actions.
  - Needs investigation: correct setup for MIDI note input, channel, momentary behavior, and value listeners.

- `SessionComponent`
  - Represents Ableton's Session View control layer.
  - Relevant for selecting and launching clip slots in tracks/scenes.
  - Needs investigation: minimal setup needed for a session-first controller.

- `ClipSlotComponent`
  - Represents one clip slot in a session grid.
  - Relevant for triggering or stopping the clip slot assigned to a pad.
  - Needs investigation: how much component machinery is needed versus direct `song()` access.

## Live Object Model

- `song()`
  - Entry point from the control surface into the current Live Set.
  - Immediately relevant for accessing tracks and clip slots.

- `tracks`
  - Collection of tracks in the current song.
  - Needs investigation: how return tracks, master track, and visible tracks should be handled for Milestone 1.

- `clip_slots`
  - Collection of clip slots on a track.
  - Immediately relevant for mapping a 16-pad grid to session clip positions.

- `clip_slot.fire()`
  - Starts or triggers a clip slot.
  - Needs investigation: behavior for empty slots, stopped slots, recording slots, and launch quantization.

- `clip_slot.stop()`
  - Stops playback for a clip slot or associated track slot context.
  - Needs investigation: exact behavior in empty slots and already-stopped slots.
