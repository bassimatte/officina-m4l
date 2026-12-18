# Plateau for Max for Live

Plateau is a stereo reverb for Ableton Live, based on Valley Audio's Plateau
algorithm. This port uses the original Dattorro tank and places its main
controls in a compact horizontal Max for Live panel.

## Download and install

1. Download [the complete Plateau package](../Plateau-for-Max-for-Live.zip) and unzip it.
2. Copy `Plateau M4L/plateau~.mxo` to
   `~/Documents/Max 9/Packages/Plateau M4L/externals/plateau~.mxo`.
3. Restart Live and Max so they find the external.
4. Drag `Plateau M4L/Plateau.amxd` onto a stereo audio track in Live.

The compiled external in this package is for **macOS Apple Silicon** and
**Max 9**. The `.amxd` needs that external to process audio. The package also
contains the source code and six Live presets.

## Shape the space

- **Dry / Wet** balance the original and reverberated signal. For a return
  track, set Dry to zero and adjust the send level in Live.
- **PreD** delays the onset of the reverb by up to 500 ms. A short predelay
  keeps transients clear; a longer one separates the space from the source.
- **Input Low / High** filter the signal before it reaches the reverb tank.
- **Size** changes the tank's perceived dimensions. **Diffusion** controls
  how quickly reflections blend. **Decay** sets how long the tail persists.
- **Tank Low / High** change the tone of the reverberating tail.
- **Rate / Shape / Depth** add motion to the tank's delay modulation.
- **Output** trims the whole device after the mix. Start low with long tails
  or high Wet settings and watch Live's meters.

The performance switches expose Plateau's **Tuned**, **Diffuse input**,
**Input −18 dB**, and **Soft drive** modes. **Hold toggle** changes Hold from
momentary to latching. **Clear** fades out and empties the tank.

## Presets

The package includes Small Room, Bright Plate, Dark Hall, Drum Bloom,
Ambient Wash, and Tuned Resonance as Live `.adv` files. Drag a preset from
`Plateau M4L/Presets` into Live, or add that folder to Live's browser.

## Source and credits

Original Plateau by Valley Audio Soft / Dale Johnson. The DSP source is from
[ValleyRackFree](https://github.com/ValleyAudio/ValleyRackFree), commit
`86f02e431136a7f5c96a872b99b7115b7e133e05`. The copied DSP code and
this port are GPL-3.0-or-later; license files and build scripts are included
in the package and in the [browsable Plateau source](../Plateau).
