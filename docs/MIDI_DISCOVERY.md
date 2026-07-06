# MIDI Discovery

Milestone 0.5 records what we still need to learn about the Maschine MK3 before implementing controller behavior.

## Pad Input

- Which MIDI notes do the 16 pads send?
- Which MIDI channel do the pads use?
- Do Note Off events arrive after pad release?
- Are pads momentary, toggle-like, or mode-dependent?
- How are velocities represented?
- Do velocity values need normalization before use?

## Buttons And Controls

- Which buttons send MIDI directly?
- Which buttons are reserved or handled by Ableton's script layer instead of raw MIDI?
- Which encoders, knobs, or transport controls send MIDI in the mode we will use?
- Do any controls change messages depending on Maschine mode or template?

## Logging And Verification

- How can incoming MIDI be logged reliably from the remote script?
- Does Ableton's `Log.txt` include raw incoming MIDI, or only script output?
- What is the safest minimal script for logging MIDI events?
- Needs investigation: reliable source or direct device testing before answering the above.
