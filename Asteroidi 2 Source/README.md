# Asteroidi 2.0 by bassimat

MIDI-only Max for Live device for Live 12 with Max 9. Keep Asteroidi.amxd for existing sets. Add **Asteroidi 2.0.amxd** before a MIDI instrument on the same track. Start Live and choose a Classic preset. Hold notes for Hold to Play or Chord Follow patches. All nine tabs are inside the device.

**Stop** releases active notes, cancels scheduled notes and clears held input. **Play** resumes from the same particle positions. Play follows the selected clock and leaves Live’s transport alone. If the device says Waiting for Live, start Live or choose Internal on the Timing tab. Play the input notes again for chord-dependent patches.

The buttons below the field work on every tab. Freeze pauses the field and retains held input. Click Resume to continue. Click the percentage above the field to cycle between three field widths within the fixed device panel.

## Playing

- **Play** — Drag numbers vertically. Click two-way choices to toggle. Other choices open an inline list. Shift-click a parameter to pin it across preset changes and morphing. Use Lock seed on Harmony to browse without changing it. Pattern Lock controls replay. Restart rebuilds the seeded field. Scatter replaces it and Mutate changes a fraction of the particles.
- **Harmony** — Pitch is the centre note and Spread extends above and below it in semitones. Choose Particle, wall position or Evolving as the pitch source. Use Poly for chords. Try Triad with Voice leading and Avoid repeats. A maximum leap of zero disables the limit. Use the Harmony keyboard for custom scales.
- **Weights** — Lower a pitch class to make it less likely. Zero excludes it. Weights follow the root. Wall transposition happens after scale selection.
- **Timing** — Set quantization strength, swing, humanization and note length. Internal clock can run with Live stopped. Clock, BPM, Motion and capture options survive preset browsing.
- **Motion** — Bounce, exchange or trigger on collisions. Trigger uses the left wall settings. Rescue after helps break long silences. Burst and Pull last one beat. Freeze releases notes and pauses trajectories. Reverse changes direction.
- **Planets** — Click the field to add, drag to move and right-click to remove. Select a numbered planet to edit force, strength, radius, movement and period. Up to 12 planets can attract, repel, orbit or pulse independently.
- **Walls** — Click an edge or use the wall buttons. Set offset, probability, velocity, duration and channel separately. Two walls enables left and right.
- **Library** — 22 Classic presets and 64 adapted native patches. The star beside the preset menu marks the selected factory preset. Save and load 2.0 presets as JSON. Set A and Set B store two states. A and B restore them, including particle positions. Drag the slider between A and B to interpolate settings. Undo and Redo cover control changes and pattern variations with up to 32 snapshots. History and A/B are temporary.
- **Capture** — Choose 1, 2, 4, 8 or 16 bars. Full bars waits for completed bars. Session clip uses the selected length. The 4 bars and 8 bars shortcuts create clips immediately. Export .mid writes a file instead. For macOS drag, keep asteroidi.drag.mxo beside the device, click Drag · macOS and drag from the floating tile. Use file export to preserve wall channel data. Direct clip capture omits channel data. The buffer holds up to 8192 completed notes plus active notes. MIDI export uses the current tempo, not a tempo map.

## Timing and testing

The physics engine advances 480 steps per beat. Live output uses Max scheduler polling at a nominal 5 ms, so timing can vary under load. File resolution is 960 ticks per quarter note. Native and Classic presets are adapted to the new engine and may produce different sequences from earlier versions.

The optional macOS drag helper is locally signed and has not been notarized. The embedded engine and tabbed controls run independently of it. Test in an empty Live set before using on stage.

## Source

From this source directory, run `node build.cjs` to rebuild from the original ../Asteroidi.amxd and the included bank.json. Run `node test.cjs` to verify the generated patch, MIDI events, clock changes, capture and editor. bank.cpp extracts the native presets using the JUCE project's Source/Bank.h. The optional helper uses drag.mm, drag.plist, the Max SDK headers, Cocoa and ARC. Use a universal macOS bundle named asteroidi.drag.mxo with executable asteroidi.drag.
