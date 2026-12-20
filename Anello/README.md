# Anello

Anello is a Max for Live instrument that plays a continuous Shepard–Risset glissando. Play it from a MIDI keyboard or clip, or switch to **Drone** for a free-running stereo tone.

## Install

Copy the **Anello** folder into **User Library → Max for Live**. Search for **Anello** in Live and load the device or a preset onto a MIDI track. The presets locate the instrument at `Max for Live/Anello/Anello.amxd` within the User Library.

Requires Ableton Live 12 with Max for Live and Max 9. Tested with Live 12.4.17 on macOS.

## Controls

| Control | Function |
| --- | --- |
| Register | Transposes MIDI notes. In Drone mode, zero centers the oscillator bank on A at 220 Hz. |
| Rate | Sets sweep speed in semitones per second. Positive values rise, negative values fall, and zero freezes the pitch. |
| Span | Sets the width of the amplitude window in octaves. |
| Color | Adds odd harmonics to the left of center and even harmonics to the right. |
| Spread | Sets stereo separation by register. Zero centers every partial. |
| Level | Adjusts stereo output level. |
| Play mode | Selects velocity-sensitive, last-note-priority MIDI or a free-running Drone. |

## Presets

| Preset | Mode | Sound |
| --- | --- | --- |
| Open Circle | MIDI | A smooth, rising sine spectrum. |
| Low Tide | MIDI | A narrow descending stack with strong odd harmonics. |
| Glass Harmonics | MIDI | A fixed high register with bright even harmonics. |
| Slow Aperture | Drone | A wide, slowly rising drone. |
| Redshift | Drone | A fast downward sweep with a hollow tone. |
| Still Halo | Drone | A wide, stationary spectrum. |

## Implementation

Twelve independent oscillator phases move through a circular register. Each voice enters and leaves a compact raised-cosine window at zero amplitude. The timbre control adds harmonics with a sample-rate-dependent rolloff. Stereo is mixed in mid/side, with spread proportional to each voice’s position within the window.

The oscillator design draws on the published perceptual effect described in Roger N. Shepard’s 1964 paper and the description of overlapping glissandi in *Music and Computers*. [Circularity in Judgments of Relative Pitch](https://doi.org/10.1121/1.1919362) · [Music and Computers](https://sites.music.columbia.edu/cmc/MusicAndComputers/chapter4/04_02.php)

The editable DSP and MIDI handler are embedded in the device and included in `source`. To regenerate the device from that source, run `python3 source/build.py .` from the Anello folder.

## License

Anello is distributed under the [MIT License](LICENSE).
