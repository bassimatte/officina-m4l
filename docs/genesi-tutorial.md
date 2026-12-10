# Genesi tutorial

Genesi by bassimat is a Max for Live MIDI effect. A grid of cells evolves with Brian’s Brain by default, and up to four independent voices read the firing cells as notes. Each voice has its own clock, movement rule, and rhythm.

## First patch

1. Download [Genesi.amxd](../Genesi.amxd) and drop it **before an instrument** on a MIDI track in Live 12 with Max for Live.
2. Start Live’s transport. A fresh device runs Brian’s Brain and plays quarter notes in C major pentatonic with Voice A. Voices B, C, and D start off.
3. Choose **Blinker** or **Glider** under **Starting Pattern**, then click **Load**. To explore your own pattern, click or drag on the grid to paint cells.
4. Click **Freeze** when you hear a pattern you like. The voices keep reading it. Click **Next Gen** to move the grid one generation at a time, or **Unfreeze** to resume automatic evolution.
5. Open **Voice A** to change its rhythm. For example, set **Rate** to **1/8** and **Loop Length** to **4**, then Shift-click step 3. You’ll hear note, note, rest, note while the grid supplies the pitches.

![Genesi’s Grid tab in Ableton Live with Conway selected](genesi.png)

## Grid

| Control | What it does |
|---|---|
| Grid cells | Click to toggle a cell, or drag to paint several cells. Painting saves the grid as the starting pattern. Sage cells can play notes, outlined cells are cooling, and orange marks a firing root note. Small rings mark the voices’ last selected cells and can remain visible during a rest. |
| Generation history | The bars beneath the grid show the number of firing cells in the last 16 generations. Orange marks the latest generation. Freeze pauses automatic updates. Next Gen adds one bar, and Restart clears the history. |
| Root, Octave, Span, Scale | Set the root note, transpose the grid by octaves, choose how many octaves it covers, and select the scale. |
| Evolve Every | Sets the interval between automatic generations, independent of each voice’s Rate. **D** means dotted, **T** triplet, and **G** golden-ratio timing. |
| Rule | Chooses how cells evolve. **Conway** uses the classic birth and survival rules. **HighLife** adds births at six neighbors. **Seeds** births cells at two neighbors and keeps them alive for one generation. **Brian’s Brain** is the default for new instances. A resting cell fires when it has exactly two firing neighbors. Firing cells can play notes, then spend one generation cooling, shown with a dim outline. Grid edges wrap. Saved devices keep their selected rule. |
| Starting Pattern and Load | Select a preset to preview it. **Load** replaces the grid and saves it as the starting pattern. Large presets can switch to 16×16. |
| Freeze / Unfreeze | Pauses or resumes automatic evolution. Playback continues from the current grid while frozen. |
| Randomize | Generates a random grid and saves it as the starting pattern. |
| Restart | Restores the saved starting pattern and resets the generation count. |
| Next Gen | Advances the grid one generation, including while frozen. Auto Seed still applies. |
| Clear | Empties the grid and saves the empty grid as the starting pattern. Freeze first if you want to draw without the next automatic update. |
| Auto Seed | Reseeds the active grid when it dies out or stays unchanged for four generations. Restart still recalls your saved starting pattern. |
| Grid Size | Switches between 8×8 and 16×16 and saves the resized pattern. Shrinking crops cells outside the smaller grid. |

## Voice A–D

Click a Voice tab to edit that voice. Shift-click the tab to toggle it without changing pages. The colored status dot indicates whether the voice is enabled.

| Control | What it does |
|---|---|
| Voice on / off | Enables or mutes the selected voice. |
| Rate | Sets the interval between the voice’s steps. At 1/4, one step takes one quarter note. |
| Motion | Selects how the voice picks living cells. **Up** and **Down** scan in opposite directions. **UpDown** and **DownUp** bounce between the ends. **First** and **Last** select an endpoint. **Random** picks any living cell, **Walk** moves locally, and **Rise** and **Fall** alternate moves in an overall ascending or descending direction. |
| Gate | Sets the normal note duration as a percentage of the step or ratchet subdivision. |
| Pitch, Vel, Ch | Set the voice’s semitone offset, base velocity, and MIDI channel. Use the Voice Receiver to split voices onto different Live tracks. |
| Loop Length | Sets how many of the 16 rhythm steps repeat. The grid supplies the pitches. |
| Step pads | Click a numbered pad to edit its options. Shift-click to toggle note or rest. A dot marks an in-loop rest. |
| Step / Rest | Switches the selected step between sounding and silent. |
| Articulation | **Normal** uses Gate. **Hold** extends the gate to the full subdivision. **Tie** continues an already sounding note. |
| Accent | Subtracts or adds 18 velocity units, or leaves velocity unchanged. |
| Ratchet | Subdivides the step into one to four repeated hits. |
| Chance | Sets the probability of playing the step, provided its condition passes. |
| Condition | **Always** plays on every eligible pass. **2:2**, **3:3**, and **4:4** play on the last pass of each group. **Once** plays on the first pass only. **Skip 1st** skips that pass. **Fill** and **No fill** follow the Fill button. |
| Fill | Temporarily enables Fill steps and suppresses No fill steps. |

Hold Shift on a **− / +** control to change it by five increments.

## MIDI CC

Pick a source, turn **CC on**, and configure the receiving instrument to respond to the same controller number. **Density**, **Births**, **Deaths**, and **Survival** follow the simulation. **Voice A–D** produce a fresh random value when that voice chooses a cell. **Cooling** reports the fraction of cells cooling down in Brian’s Brain.

| Control | What it does |
|---|---|
| CC on / off | Enables or mutes the selected CC source. |
| CC #, Ch | Set controller number and MIDI channel. |
| From, To | Set the two endpoints of the output range. Reverse them to invert the response. |
| Smooth | Blends successive output values. The meter displays the underlying source value. |

## Settings and separate instruments

**Play with Live** enables Genesi’s playback while Live’s transport runs. Turning it off releases notes. Use **Freeze** when you want notes to keep playing from a fixed grid.

**Voice Output** defaults to **This Track**, which sends the voices together to the instrument after Genesi. To use different instruments:

1. Choose a **Bus** in Genesi’s **Settings** tab.
2. On each destination MIDI track, place a [Genesi Voice Receiver](../Genesi%20Voice%20Receiver.amxd) before the instrument.
3. Match the **Source bus** to Genesi and select the desired **Voice**. Enable that voice in Genesi.
4. If you have more than one Genesi in the Set, assign a different bus to each source. MIDI CC stays on the source track.

## If you hear silence

Check Live’s transport, **Play with Live**, and the voice’s on/off button. If the grid is empty, load a pattern or paint a cell. For an uninterrupted test, freeze a populated grid and use one voice with a one-step loop, **Normal** articulation, **100%** chance, and **Always**. If Voice Output is set to a bus, check the receiver’s bus and voice.
