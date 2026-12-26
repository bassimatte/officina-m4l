# Asteroidi 2.0 tutorial

[Download Asteroidi 2.0 for Max for Live](https://raw.githubusercontent.com/bassimatte/officina-m4l/main/Asteroidi-2.0-for-Max-for-Live.zip) · [Original device tutorial](https://github.com/bassimatte/officina-m4l/blob/main/docs/asteroidi-classic.md)

Asteroidi turns wall hits into MIDI notes. Try the steps below to turn a handful of bouncing particles into a four-bar part you can edit in Live.

![Asteroidi 2.0 Play tab with the Tidal Choir preset](asteroidi-2.png)

## 1. Start with a sparse melody

1. Unzip the package. In **Ableton Live 12 with Max for Live and Max 9**, drag **Asteroidi 2.0.amxd** onto a MIDI track before a piano, pluck or synth. The device generates MIDI only.
2. Select **Classic Sparse → Moonlit Keys** in the preset menu beside the title. Start Live’s transport. If the button beneath the field says **Play**, click it.
3. On **Play**, drag **Pitch** to C3 and **Spread** to ±7 semitones. Set **Root** to C and choose **Minor Pent.** from the Scale menu at the bottom right. The melody now stays within seven semitones of C3, filtered by the scale.
4. Choose **2 Walls**. Only the left and right edges trigger notes. Switch to **4 Walls** to hear the top and bottom contribute. Reduce Density if the pattern gets crowded.

## 2. Give the walls different roles

Click the left edge of the particle field to open **Walls**. Set its transposition to −12 st. Click the right edge and leave it at 0. Listen for a low answer to the higher notes. Try reducing the top wall’s chance to 25% or setting it to zero to mute it. Each wall also has a velocity multiplier, gate multiplier and MIDI channel. Transposition happens after scale selection.

Switch **Pitch Source** from Particle to Wall Position. In Particle mode the pitch travels with each dot. In Wall Position mode the point of impact chooses the note. Evolving lets a particle’s pitch drift over successive hits.

## 3. Bend the pattern

Click empty space in the field to add a planet and open **Planets**. Drag it off-centre, set Force to Attract and raise Gravity slowly. Try Repel, Orbit or Pulse on a second planet. Set Movement above zero and change Period to hear the orbit change over several bars. Right-click a planet to remove it. You can have up to 12.

On **Motion**, try Bounce, Exchange or Trigger. Trigger uses the left wall’s settings for particle collisions. Use Rescue after if the field goes quiet for too long.

## 4. Shape harmony and timing

- **Harmony** — Set Voices to Poly, choose Triad and enable Voice leading. Use Avoid repeats and Max leap to control the top-level melody. A zero leap limit disables the restriction. Click the small keyboard to make a custom scale.
- **Weights** — Lower the weight of an infrequent note or set it to zero to exclude it. Weights follow the root.
- **Timing** — Try 1/16 quantization at 75%, Swing at 55% and Human at 8 ms. Compare Grid and Beats for fixed lengths, then try Impact, Travel or Legato.
- **MIDI Input** — Ignore plays without a controller. Transpose shifts the pitch centre relative to C3. Hold to Play requires a held note. Chord Follow uses the pitch classes you hold.

## 5. Perform and save a variation

Click **Set A**. Try **Mutate** for a partial change or **Scatter** for a fresh field. Click **Set B** and drag the slider between A and B to blend the settings. Click **A** or **B** to return to a stored state. Use **Undo** and **Redo** to explore recent changes. Snapshots and history are temporary.

**Reverse** turns the particles around. **Burst** speeds them up for a beat, and **Pull** briefly strengthens gravity. **Freeze** pauses the field and releases notes. **Resume** continues from those positions. **Stop** also clears held input and pending notes. **Play** resumes the device using the selected clock without starting Live itself.

Star a factory preset to find it under **Library → Favourites**. The bank includes 22 Classic presets and 64 adapted from the native version. Use **Save preset** to keep your own settings and planets in a JSON file. Shift-click a tab parameter to pin it across preset changes. Use **Harmony → Lock seed** to preserve the seed while browsing. Pattern Lock and Restart let you replay a seeded field.

## 6. Capture the phrase

1. Open **Capture** and let a phrase develop for at least four bars. The piano roll shows the last eight beats.
2. Click **4 bars** to create a Session clip on the same track. For other lengths, select 1, 2, 4, 8 or 16 bars and click **Session clip**. Enable Full bars to leave out a partial ending.
3. To hear the clip on its own, copy it to another MIDI track with an instrument and stop Asteroidi. Edit the clip as you would any recorded part.
4. **Export .mid** writes a file with the current tempo and individual wall channels. Direct Session clips omit channel data. On macOS, keep the optional **asteroidi.drag.mxo** beside the device and click **Drag · macOS** to prepare a floating MIDI tile. The helper is locally signed and has not been notarized. If unavailable, use Export .mid.

## If you hear silence

Check the instrument after Asteroidi, Density, Hit Chance and the selected MIDI input mode. Try **Ignore** with **Moonlit Keys**. If the status says **Waiting for Live**, start Live or select **Timing → Clock → Internal**. If capture reports no empty clip slot, add an empty Session scene and try again.
