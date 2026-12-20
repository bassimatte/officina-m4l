# Emberfield for Max for Live

Emberfield is a stereo spectral delay. The first repeat preserves the shape of the input, then the feedback path can spread its energy into neighboring frequencies. The heat map shows about two seconds of the wet spectrum, with low frequencies at the bottom and new energy entering from the right.

## Install

1. Download [Emberfield and its eight presets](../Emberfield-for-Max-for-Live.zip) and unzip the archive.
2. Copy the complete `Emberfield` folder into `Max for Live` inside your Ableton User Library. The presets look for `Max for Live/Emberfield/Emberfield.amxd` within that library.
3. Search for **Emberfield** in Live’s browser. Drag the device or one of its `.adv` presets onto an audio track.

You can also download the [frozen device on its own](../Emberfield.amxd) and drag it onto a track. It includes the DSP and display. The build targets Apple Silicon and Intel macOS and was tested with Live 12 and Max 9 on Apple Silicon.

## Controls

| Control | Effect |
| --- | --- |
| Time | Sets the delay from 40 to 1,000 ms before stereo spread. |
| Spread | Offsets the left and right repeat times. |
| Feedback | Sets how much energy returns on each repeat. |
| Crossfeed | Rotates feedback between the left and right channels. |
| Diffusion | Spreads the repeats into neighboring frequencies. |
| Tilt | Turn left to sustain the lows or right to sustain the highs. |
| Dry / Wet | Blends the input and spectral delay. Set it to 100% on a return track. |
| Freeze | Captures the current spectrum and holds it while it keeps moving. Press again to resume the delay. |

## Presets

| Preset | Sound |
| --- | --- |
| Factory | Balanced stereo repeats and moderate diffusion. |
| Warm Slap | A short, dark echo with a tight stereo image. |
| Wide Doubler | Close, offset repeats for widening leads and percussion. |
| Prism Echo | Bright, wide repeats that scatter into a spectral tail. |
| Deep Dub | A 375 ms echo with long, bass-weighted feedback. |
| Ash Bloom | Short repeats that blur quickly into a dense tail. |
| Freeze Pad | A soft, diffusion-heavy setting. Play a chord or hit, then press Freeze to capture it. |
| Air Return | A 100% wet, treble-weighted delay for return tracks. |
