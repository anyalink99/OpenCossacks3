# Source revision: the editor's line painter compiled from SynEdit 2.0.3

No byte credit. The accepted row 0x8AF904 (library-synedit-paint-text-20261121, 735 B,
`SynEdit.TCustomSynEdit.PaintTextLines`, compiled from SynEdit 2.0.6) moves into one revision layer compiled from
byte copies of the SynEdit 2.0.3 units (see [the unit README](../../recovered/pascal-game-template-bodies-SynEdit-20261206/README.md)).
The old layer keeps no row (as round 203 after the OSWSoundFileObjects revision). The builder is the XCollisionMask
revision's (round 315's) with the names changed; verify.py is that revision's with COUNT/BYTES 1/735 and the layer sources extended to the include file SynEdit.inc and the resource SynEdit.res (as the synedit79 layers list them). Dry build:
1 fn `d7-frames-bounds-v3 full_pascal_exact`.

Purpose: the body's local inline record TokenAccu is SynEdit's anonymous `.9` (0x8AE430..0x8AE447, unowned: the
2.0.6 compile names it `.7`); the 2.0.3 compile emits it with the native name, and a compiled-typeinfo-tails batch
pairs it through the body's TypeInfo patches (InitializeRecord/FinalizeRecord). Behavior and source-edit tests:
pending.
