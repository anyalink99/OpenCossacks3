# Source revision: a display adapter query with its vendor table and flags as typed constants and initialized variables

No byte credit. The accepted row 0x8D2FCC (round 120, 701 B, `GB008D2FCC.sub_008D2FCC`, IDR `sub_008D2FCC`) moves into the
revision layer [pascal-game-template-bodies-GPUVendors-20261205](../../recovered/pascal-game-template-bodies-GPUVendors-20261205/README.md).
The round declared `dep_008FC34C, dep_008FC368: PBool` and `dep_008FC998: PA8` (the native imported-data cells
0x8FC34C, 0x8FC368, 0x8FC998 modelled as pointer variables); the revision reads and writes AdapterQueried and
AdapterVendorKnown (Boolean = False) and scans KnownAdapterVendors: array[0..7] of Integer = ($10DE, $1002, $163C,
$8086, $5333, $3D3D, $102B, $1039) (PCI vendor IDs of NVIDIA, ATI, Intel, S3, 3Dlabs, Matrox, SiS), all declared in the
companion unit GC008D2FCC and reached through their imported-data cells (identifiers not evidenced, owner decision
Q-DATA9-1). Native objects 0x8F4CD4 / 0x8F4CD8 (1 B + 3 B DCC32 fill each), 0x8F4C94 (32 B) and their cells 0x8FC34C,
0x8FC368, 0x8FC998 (12 B). The other cells of the unit (BSS pointees) stay `dep_<VA>`.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/701. Purpose: the table, the two flags and their cells (52 B) through an initialized-globals copy (cell mode 'both': the object and its imported-data cell).
Behavior and source-edit tests: pending.
