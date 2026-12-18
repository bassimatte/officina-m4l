# Plateau for Max for Live

A horizontal Max for Live audio effect based on Valley Audio's Plateau v2 source.
It uses the original Plateau `Dattorro` DSP classes and matches the current
VCV Rack module's control transforms, 10 V audio scaling, hold, clear, tuned
mode, input diffusion, input sensitivity, and optional output saturation.

## Install and use

Install `plateau~.mxo` into Max 9's package search path, then drag
`Plateau.amxd` onto a stereo audio track in Ableton Live. On this computer the
external is already installed at
`~/Documents/Max 9/Packages/Plateau M4L/externals/plateau~.mxo`.
The device was built for macOS Apple Silicon with Live 12 and Max 9. It opens
in Max with no console errors, and preset recall was verified in Live. If you
move it to another Mac, copy the external into the same Max Packages location
and restart Max/Live before opening the device.

All main controls are Live parameters. `Output` is an added trim control,
defaulting to -12 dB for headroom in Live. The Max wrapper does not hard clip
audio at 0 dBFS; Live's floating point bus can carry peaks above that level.
The original reverb tank and Plateau control curves are unchanged.
At extreme wet/decay settings, peaks can still exceed 0 dBFS; lower Output
further when the following device or master clips. Existing Live instances
may retain their saved Output setting rather than adopting the new default.
The `Hold toggle` switch changes Hold
between momentary and latching behavior. `Clear` fades the tank out, purges it,
and fades it back in. The two hidden Plateau menu options that affect audio
(`Input -18 dB` and `Soft drive`) are on the horizontal panel.

## Presets

The `Presets` folder contains six native Ableton Live `.adv` presets:
Small Room, Bright Plate, Dark Hall, Drum Bloom, Ambient Wash, and Tuned
Resonance. In Live's browser, open **Places → Max for Live → Plateau M4L →
Presets**, then drag a preset onto an audio track. You can also hot-swap an
existing Plateau instance. The presets use conservative Output settings, but
check your track and master meters with loud source material.

The presets were generated from a Plateau preset saved by Live 12.4.17.
Run `python3 source/build_presets.py` to rebuild them. The generator and its
Live-saved template are in `source`. Live was used to verify that Small Room
and Tuned Resonance recall their knob and switch settings.

The original Eurorack CV sockets and attenuverters are omitted by request;
automate or modulate the main controls in Live instead. The stereo signal
path otherwise follows the Plateau source. A compiled Max external is needed
for this build; the `.amxd` alone will not process audio.

## Source and license

Original Plateau source: <https://github.com/ValleyAudio/ValleyRackFree>
Source snapshot: commit `86f02e431136a7f5c96a872b99b7115b7e133e05`.

The copied DSP code under `source/Valley` is Copyright Valley Audio Soft,
Dale Johnson, and is distributed under GPL-3.0-or-later; see
`source/Valley/LICENSE.md` and `source/Valley/LICENSE-GPLv3.txt`. The port source
`source/plateau_tilde.cpp` is also
GPL-3.0-or-later. The Max SDK is **not** bundled.

Rebuild with the official [Max SDK base](https://github.com/Cycling74/max-sdk-base):

```sh
MAX_SDK_BASE=/path/to/max-sdk-base ./source/build_external.sh
python3 source/build_device.py
```

The build script signs the local `.mxo` ad hoc for macOS. No source from the
Max SDK is included in this package.
