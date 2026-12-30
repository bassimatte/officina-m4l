# Officina — Max for Live Devices

A collection of creative Max for Live devices by bassimat. Each device has its own licensing terms; see [Licenses](#licenses).

## Asteroidi 2.0

![Asteroidi 2.0 with the Tidal Choir preset on the Play tab](docs/asteroidi-2.png)

Turn bouncing particles into MIDI melodies and chords. Give each wall its own pitch and rhythm, move planets to bend the paths, and capture up to 16 bars as a Session clip or MIDI file. Explore 86 presets and nine tabs directly in Live.

Requires Ableton Live 12 with Max for Live and Max 9. Unzip the package and place **Asteroidi 2.0.amxd** before an instrument on a MIDI track. The optional macOS helper adds MIDI drag and drop.

- [Download Asteroidi 2.0 (.zip)](https://raw.githubusercontent.com/bassimatte/officina-m4l/main/Asteroidi-2.0-bsl-1.1.zip)
- [Read the tutorial](docs/asteroidi-tutorial.md) · [Source and build notes](Asteroidi%202%20Source/README.md) · [Bassimat Software License](LICENSE-BASSIMAT.md)
- [Original Asteroidi package with license](Asteroidi-classic-bsl-1.1.zip) · [Original Asteroidi for existing sets](Asteroidi.amxd) · [Original tutorial](docs/asteroidi-classic.md)

## Genesi

![Genesi in Ableton Live showing the Grid tab](docs/genesi.png)

Genesi is a generative MIDI sequencer that turns a grid of evolving cells into music. Draw a starting pattern, choose a scale and an evolution rule, and give each of the four voices its own rate and motion. The voices can play one instrument together or drive separate tracks with the optional Voice Receiver.

Use Genesi with Ableton Live 12 and Max for Live. Place it before an instrument on a MIDI track and start Live’s transport. A fresh instance starts with Brian’s Brain driving the grid and Voice A playing quarter notes in C major pentatonic.

- [Download Genesi, Voice Receiver, guide and license](Genesi-bsl-1.1.zip)
- [Download Genesi.amxd](https://raw.githubusercontent.com/bassimatte/officina-m4l/main/Genesi.amxd)
- [Download Genesi Voice Receiver.amxd](https://raw.githubusercontent.com/bassimatte/officina-m4l/main/Genesi%20Voice%20Receiver.amxd)
- [Read the Genesi tutorial](docs/genesi-tutorial.md)
- [Bassimat Software License (Genesi and Voice Receiver)](LICENSE-BASSIMAT.md)

## Plateau

![Illustration of the horizontal Plateau panel](docs/plateau.svg)

Plateau is a stereo reverb based on Valley Audio's Plateau algorithm. This Max for Live port includes the original Dattorro tank, a compact horizontal panel, and six Live presets.

- [Download the complete Plateau package](Plateau-for-Max-for-Live.zip) for macOS Apple Silicon and Max 9
- [Read the installation and controls guide](docs/plateau-guide.md)
- [Browse the source and license files](Plateau)

Install the included `plateau~.mxo` external before opening the device. The `.amxd` alone cannot process audio.

## Emberfield

![Emberfield’s stereo delay controls and frequency heat map](docs/emberfield.png)

Emberfield is a stereo spectral delay that lets repeats spread into neighboring frequencies. Shape the tail with Diffusion and Tilt, sweep feedback across the stereo field, or freeze the spectrum into a moving texture. The live heat map shows the frequency content of the repeats as they evolve.

- [Download Emberfield and eight Live presets](Emberfield-bsl-1.1.zip)
- [Download Emberfield.amxd](Emberfield.amxd)
- [Read the installation and controls guide](docs/emberfield-guide.md)
- [Bassimat Software License](LICENSE-BASSIMAT.md)

Requires Ableton Live 12 with Max for Live and Max 9 on macOS. The frozen device includes the DSP and display in a single file.

## Anello

![Anello in Ableton Live showing the spectrum and waveform in Drone mode](docs/anello.png)

Anello is a stereo Shepard–Risset instrument that creates the illusion of a continuously rising or falling pitch. Play it from a MIDI track or use Drone mode for a continuous sweep. Set Rate to zero for a static octave stack.

- [Download Anello with six presets](Anello-for-Max-for-Live.zip)
- [Read the installation and controls guide](Anello/README.md)
- [Browse the source](Anello/source) and [MIT license](Anello/LICENSE)

Requires Ableton Live 12 with Max for Live and Max 9.

## Licenses

Officina is a multi-license collection. The following terms apply to each device, not to the repository as a whole.

| Device | Software license |
| --- | --- |
| Asteroidi | [Bassimat Software License](LICENSE-BASSIMAT.md) |
| Genesi (including Voice Receiver) | [Bassimat Software License](LICENSE-BASSIMAT.md) |
| Emberfield | [Bassimat Software License](LICENSE-BASSIMAT.md) |
| Plateau | [GPL-3.0-or-later](Plateau/README.md#source-and-license) |
| Anello | [MIT](Anello/LICENSE) |

Asteroidi, Genesi and Emberfield can be used free of charge for personal and professional creative work, including commercial use of your own original musical output without royalties or mandatory attribution. Non-commercial redistribution of the covered software requires attribution and preservation of the license and notices; commercial redistribution or incorporation into a commercial software product or service requires prior written permission. The respective licenses of other devices, third-party components and separately licensed assets remain unaffected. Previously granted rights are preserved.

The bsl-1.1 ZIPs include the updated license and unchanged device files. [Verify the checksums](SHA256SUMS). For future releases include `LICENSE-BASSIMAT.md` and any applicable third-party notices alongside the devices and presets. See [packaging guidance](docs/packaging.md). Previous packages remain available under their original terms.

## Listening guides and FAQs

- [Asteroidi 2.0 · Max for Live](https://bassimatte.github.io/guides/asteroidi/)
- [Genesi · Max for Live](https://bassimatte.github.io/guides/genesi/)
- [Anello · Max for Live](https://bassimatte.github.io/guides/anello/)
- [Plateau for Live · Max for Live](https://bassimatte.github.io/guides/plateau-live/)
- [Emberfield for Live · Max for Live](https://bassimatte.github.io/guides/emberfield-live/)
