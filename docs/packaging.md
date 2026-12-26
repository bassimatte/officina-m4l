# Packaging the original Officina devices

[Return to Officina](../README.md#licenses)

For future releases of Asteroidi, Genesi (including Voice Receiver), and Emberfield, include an unchanged copy of [LICENSE-BASSIMAT.md](../LICENSE-BASSIMAT.md) at the root of each ZIP, next to the `.amxd` device(s), intended presets and the relevant installation guide. Include any third-party license notices, sources or other required materials for that release. A standalone `.amxd` redistributed outside this repository must be accompanied by the applicable license and notices.

The downloads labeled bsl-1.1 update the accompanying terms and guides only. The original device bytes are unchanged. Keep the legacy archives intact. See [SHA-256 checksums](../SHA256SUMS).

## Release contents

| Package | Include |
| --- | --- |
| Asteroidi | `Asteroidi 2.0.amxd` or the original `Asteroidi.amxd`, any included presets, tutorial, Bassimat license and applicable notices |
| Genesi | `Genesi.amxd`, `Genesi Voice Receiver.amxd` where included, any presets, tutorial, Bassimat license and applicable notices |
| Emberfield | `Emberfield.amxd`, intended Live presets, installation guide, Bassimat license and applicable notices |

## Before publishing

1. Prepare a clean staging folder for the device and its intended release files. Copy `LICENSE-BASSIMAT.md` from the repository root into the staging folder without modifying it.
2. Add any required third-party notices and verify that the license scope matches the files being distributed.
3. ZIP the contents of the staging folder (with the license at the archive root), extract the candidate into a scratch directory, and check that the devices, presets, guide, license and notices are present.
4. Open the packaged device in Ableton Live/Max for Live on a supported system and test its intended workflow before publishing. Do not silently overwrite old versioned downloads.

Plateau (GPL-3.0-or-later) and Anello (MIT) must retain their own license files and their applicable distribution requirements. Do not include the Bassimat license as a replacement for either of those. This guidance does not establish that all third-party requirements have been met.

## Device-specific distribution checks (all Officina releases)

- **Asteroidi / Genesi / Emberfield:** include the unchanged scoped Bassimat license, any applicable attribution or notices, the complete intended device(s), presets and guide. Inspect the frozen device's embedded externals, scripts, artwork and audio for third-party materials; the scoped license does not license those materials. Do not bundle Ableton Live, Max, SDKs or vendor-owned runtime assets unless their terms permit redistribution. For standalone .amxd downloads, keep the license and notices adjacent to the file in the release/download listing; prefer the complete ZIP as the distribution artifact.
- **Anello:** include the unchanged `Anello/LICENSE` (MIT) at the root of the Anello package, source/credits and relevant guide. Keep the existing MIT grant and notices; do not substitute the Bassimat license.
- **Plateau:** retain the [Valley GPL license texts and notices](../Plateau/source/Valley), including the exact original source snapshot and the modified port source and build scripts matching the shipped binary. For a compiled `plateau~.mxo`, verify the chosen GPL distribution method supplies the complete corresponding source required for that binary; include the matching source in the archive or provide equivalent access as allowed by GPL. Retain modification notices and license terms. The [Cycling '74 Max SDK base](https://github.com/Cycling74/max-sdk-base) is not part of the current source package; do not redistribute it unless permitted and review the license/compatibility of the exact SDK version used to build the external. Verify GPL obligations before releasing a new binary; a generic upstream URL is not sufficient proof. Keep the required user-installation materials and tested source rebuild instructions.

Record the version/commit, the artifact checksum, license/notice inventory, source location for copyleft binaries, asset rights and test result for **each** release. Extract the final ZIP in an empty directory and compare it with the staging inventory. Do not replace existing binaries or ZIPs just to update their documentation. This checklist is for new, verified builds; it is not a certification of historic archives.
