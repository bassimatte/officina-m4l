# Packaging the original Officina devices

[Return to Officina](../README.md#licenses)

For future releases of Asteroidi, Genesi (including Voice Receiver), and Emberfield, include an unchanged copy of [LICENSE-BASSIMAT.md](../LICENSE-BASSIMAT.md) at the root of each ZIP, next to the `.amxd` device(s), intended presets and the relevant installation guide. Include any third-party license notices, sources or other required materials for that release. A standalone `.amxd` redistributed outside this repository must be accompanied by the applicable license and notices.

## Release contents

| Package | Include |
| --- | --- |
| Asteroidi | `Asteroidi.amxd`, any included presets, tutorial, Bassimat license and applicable notices |
| Genesi | `Genesi.amxd`, `Genesi Voice Receiver.amxd` where included, any presets, tutorial, Bassimat license and applicable notices |
| Emberfield | `Emberfield.amxd`, intended Live presets, installation guide, Bassimat license and applicable notices |

## Before publishing

1. Prepare a clean staging folder for the device and its intended release files. Copy `LICENSE-BASSIMAT.md` from the repository root into the staging folder without modifying it.
2. Add any required third-party notices and verify that the license scope matches the files being distributed.
3. ZIP the contents of the staging folder (with the license at the archive root), extract the candidate into a scratch directory, and check that the devices, presets, guide, license and notices are present.
4. Open the packaged device in Ableton Live/Max for Live on a supported system and test its intended workflow before publishing. Do not silently overwrite old versioned downloads.

Plateau (GPL-3.0-or-later) and Anello (MIT) must retain their own license files and their applicable distribution requirements. Do not include the Bassimat license as a replacement for either of those. This guidance does not establish that all third-party requirements have been met.
