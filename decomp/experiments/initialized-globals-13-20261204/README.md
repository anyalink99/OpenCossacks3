# Initialized DATA globals, batch 13 (IG9/IG11 route, versioned copy): GLScene LowResModes, the fountain/particle texture-coordinate tables, the FastCode vendor ID table, the DirectShow GUID table, four GLScene colour vectors and a byte swap table

Code: initialized-globals-11-20261203 unchanged except names (prefix `initialized_globals_13_01/`, cell-mode "both").
Run on the tree with the source revisions game-template-bodies-OSWFXTexCoords-20261204 (owner decision Q-DATA9-1:
typed constants with descriptive, not evidenced identifiers) and game-template-bodies-OSWScreenModes-20261204 (GLScene's
ReadVideoModes/LowResModes, evidenced names) and game-template-bodies-FastcodeVendor-20261204 (unit FastcodeCPUID,
typed constant VendorIDString, Q-DATA9-1) and game-template-bodies-XVideoPlayerGUIDs-20261204 (six TGUID typed constants
with their DirectShow SDK names, read through imported-data cells: cell-mode "both"), game-template-bodies-GLColorVectors-20261204 (clrTransparent, clrGray20,
clrWhite, clrYellow) and game-template-bodies-SwapTable-20261204 (PairSwapTable) installed. Its compile declares the tables as public
DATA typed constants; the two bodies read them through pinned patches, compiled bytes == native.

| Object | VA | Bytes | Layer |
| --- | --- | ---: | --- |
| FastcodeCPUID.VendorIDString | 0x8F2A3C | 143 | pascal-game-template-bodies-FastcodeVendor-20261204 |
| OSWScreen.LowResModes | 0x8F7024 | 75 | pascal-game-template-bodies-OSWScreenModes-20261204 |
| OSWFountainFX.FountainQuadTexCoords | 0x8FAEC0 | 32 | pascal-game-template-bodies-OSWFXTexCoords-20261204 |
| OSWFountainFX.FountainAtlasTexCoords | 0x8FAEE0 | 128 | same |
| OSWParticleFX.ParticleAtlasTexCoords | 0x8FAFD8 | 128 | same |
| GCDirectShow9.IID_IGraphBuilder, IID_IMediaControl, IID_IMediaPosition, IID_IVideoWindow, IID_IBasicVideo, CLSID_FilterGraph | 0x8FB8AC..0x8FB90B | 6 x 16 | pascal-game-template-bodies-XVideoPlayerGUIDs-20261204 |
| GC005A1CD0.clrTransparent, GC006D2EEC.clrGray20/clrWhite, GC00885538.clrYellow | 0x8F58BC, 0x8F58DC, 0x8F590C, 0x8F597C | 4 x 16 | pascal-game-template-bodies-GLColorVectors-20261204 |
| GB0050DAEC.PairSwapTable | 0x8F5D00 | 32 | pascal-game-template-bodies-SwapTable-20261204 |

(ParticleQuadTexCoords 0x8FAFB8 is already owned by initialized-globals.)
Discover on guarded inventory v6 5,605,731 (main 3b78b3e4e) + the DATA9/DATA10 revisions frozen in the clone (work/data10-chain):
`{"targets": 1222, "layers_compiled": 149, "objects": 16, "fields": 16, "bytes": 698, "pointers": 0, "layers": 6, "mismatch_bytes": 0}`.
The fill byte 0x8F706F (`90`, DCC32 code fill after LowResModes, reproduced by the compile) and 0x8F2ACB (`90` after VendorIDString) stay for the DATA fill rule.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
