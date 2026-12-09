# Asteroidi tutorial

Asteroidi by bassimat is a Max for Live MIDI effect. Particles move inside a field; when they strike a wall, they can trigger a note. Choose two or four walls, bend their paths with movable gravity planets, and shape the result with a scale, rhythm grid, and pitch range.

## First patch

1. Download [Asteroidi.amxd](../Asteroidi.amxd) and place it **before an instrument** on a MIDI track in Ableton Live 12 with Max for Live and Max 9.
2. Start Live’s transport. Choose **Moonlit Keys** from the factory preset menu for a sparse introduction, or **Gravity Bass** to hear a preset with a planet. The preset menu groups sounds by musical use.
3. Set **Pitch** to the center note you want, such as **C3**. Set **Spread** to the range around it: **±7 st** permits notes up to seven semitones above or below the center, then the selected scale filters the notes.
4. Switch **Walls** between **2 Walls** and **4 Walls**. Two walls trigger on left and right strikes. Four walls add top and bottom strikes and diagonal motion.
5. Turn **Planet** on and raise **Gravity**. Left-click an empty point in the field to add a planet, drag a planet to move it, and right-click or Control-click it to remove it. Start with one planet so you can hear how its position bends the paths.
6. Click **Scatter** for a new arrangement of particle positions, pitch offsets, speeds, and velocities. When you find one you like, set **Pattern** to **Locked**; enter a **Seed** and use **Restart** to recall its starting cloud.

![Asteroidi in Ableton Live with four-wall mode and gravity enabled](asteroidi.png)

## Particles and pitch

| Control | What it does |
|---|---|
| Density | Sets the number of active particles. More particles usually mean more wall hits. |
| Pitch | Sets the center pitch, displayed as an Ableton note name such as C3. |
| Speed | Sets the base motion rate relative to Live’s tempo. Lower values leave more space between hits. |
| Spread | Sets a **bipolar** range in semitones around Pitch. Changing it also changes the particles’ vertical spread when vertical motion is active. |
| Root, Scale | Select the pitch classes allowed by the scale. The scale menu includes common modes, jazz, symmetric, regional, pentatonic, bebop, and Custom scales. |
| Scale Notes | Click keys to edit the allowed notes. The highlighted key marks the root; editing creates a custom scale. |
| Pitch Source | **Particle** gives each particle a pitch offset. **Wall Position** maps the strike point along a wall to a scale note within Spread. |
| Low, High | Set the ends of the MIDI velocity range. Particle accents place hits between them. |
| Hit Chance | Sets the probability that a wall strike produces a note. At zero, strikes are silent. |

The pitch is attached to a particle when **Pitch Source** is **Particle**. With **Wall Position**, the point of impact chooses the note instead. Both modes use Pitch, Spread, Root, and Scale.

## Motion and gravity

| Control | What it does |
|---|---|
| Walls | **2 Walls** uses left and right collisions. **4 Walls** adds top and bottom collisions. |
| Planet | Turns gravity planets on or off. If no planet is stored when you turn it on, Asteroidi adds one in the center. |
| Gravity | Sets attraction strength. At zero, planets do not bend particle paths. |
| Field | Left-click empty space to add a planet; drag a planet to move it; right-click or Control-click a planet to remove it. Removing the last planet turns Planet off. |
| Scatter | Immediately reshuffles particle positions, pitch offsets, speeds, and velocities. |
| Auto Scatter | Reshuffles every 1, 2, 4, 8, or 16 Live bars. **Off** disables it. The count restarts when playback starts, you scatter manually, or you change the interval. |

A planet can pull particles into new paths even in **2 Walls** mode; the left and right walls still define the note triggers there. If a gravity preset feels busy, reduce Gravity or Density, move its planet, or begin with a preset whose Planet switch is off.

## Timing, MIDI input, and voices

| Control | What it does |
|---|---|
| Quantize | Moves a wall hit to the next grid boundary. Options include **Off**, note divisions through 1/32, triplets, **1/2**, and **1–4 Bars**. |
| Note Length | Sets how long each generated note lasts, from 1/32 through one 4/4 bar. |
| Voices | **Poly** allows notes to overlap. **Mono** keeps one note at a time; when hits coincide, it chooses the highest velocity. |
| MIDI Input | **Ignore** leaves incoming keys out of the pitch calculation. **Transpose** shifts the center relative to MIDI note 60 (C3 in Live). **Hold to Play** adds that transposition and requires a held key for output. |

Asteroidi is a **MIDI effect**, so its output needs an instrument after it to make sound. Incoming MIDI keys can steer or gate the generated notes; they are not the sound source.

## Patterns and capturing MIDI

| Control | What it does |
|---|---|
| Pattern | **Unlocked** allows new random seeds when the cloud scatters. **Locked** makes the scatter sequence repeat from the stored seed. |
| Seed | Stores the pattern seed. Entering a value restarts the starting cloud for that seed. |
| Restart | Restores the starting cloud from the stored seed and resets Auto Scatter’s bar count. |
| Capture MIDI: 4 Bars / 8 Bars | Creates a MIDI clip from the latest generated notes in the **first empty Session clip slot on Asteroidi’s track**. |

To save a phrase, let Asteroidi play for at least four or eight bars, then click the matching **Capture MIDI** button. The button reports the destination scene. A captured clip contains MIDI notes for editing; the device continues generating notes, so stop or mute Asteroidi if you want to hear only the clip.

## If you hear silence

Check that Live’s transport is running, an instrument follows Asteroidi, **Hit Chance** is above zero, and **MIDI Input** is not set to **Hold to Play** without a held key. Use **Scatter** or a factory preset to start a fresh cloud. If **Capture MIDI** reports “No notes yet,” let the device generate some hits first. If it reports “No empty clip slot,” add an empty Session scene or free a clip slot on the same MIDI track.
