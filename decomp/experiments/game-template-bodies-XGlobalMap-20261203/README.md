# Source revision: TXGlobalMapGenerator.Create in its real unit XGlobalMap

No byte credit. The accepted row 0x71A0C8 (round 117, 1410 B, `GB0071A0C8.TX.Create`) moves into one revision layer
whose unit is the real XGlobalMap with its eighteen classes before TXGlobalMapGenerator in native order (see
[the unit README](../../recovered/pascal-game-template-bodies-XGlobalMap-20261203/README.md)). The builder is round
315's (as in the XMapGenerator revision) with the names changed; verify.py is the XMapGenerator revision's verifier
with COUNT/BYTES 1/1410.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.20`..`.37` (0x71887C..0x718B03:
TXGlobalMapGenerator's nine two-level grids, inner level first) with the native names and unit; the constructor's
SetLength calls reference the nine outer levels and reach the inner ones through the element witness. A
compiled-typeinfo-tails batch then owns them. Round 117 compiled the records under the GB unit with other numbers.

Ordinals: one per class declaration. The game image links six classes of the unit (VMTs 0x7183E0..0x7187E8); the
other twelve are dropped by the game's linker because no game routine uses them. Their names, order, parents,
instance sizes and managed fields come from the same unit in the Cossacks 3 editor (editor.exe of a GOG installation,
7,727,616 B, SHA-256 6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228, FileVersion 2.0.0.2843; another
build than the editor 1ff4020c... of the editor-published-schema experiments): RTTI unit XGlobalMap, the eighteen VMTs
0x87232C..0x872DE0 in this order, TXGlobalMapGenerator 0x873148 with the same 107 published properties, the same
InitTable and the same anonymous records `.20`..`.37` (0x872E78..0x8730DC) as the game; their fields come from that
build's item constructors and XML loaders (0x874400..0x875400). Real Warfare's editor.exe (6,406,656 B, a sibling
product of the same engine) has the same eighteen classes, sizes, InitTables and loaders (VMTs 0x7CF6F4..0x7D01A8,
code 0x7D17E0..0x7D2C1C). The editors' binaries are evidence for the declarations only: no byte of them enters this
layer or any output, and the compiled body equals the Cossacks 3 bytes (fresh compile, full proof). The use of a
separate build's RTTI as declaration evidence for classes the game does not link is owner question Q-ANONE-1 (wave 12).

Bindings: the eight constructors of other classes are dep_<VA> boundaries (targets.json: TPersistentObjectList
0x89DD0C, TXTileSmoothList 0x72D91C, TXTownTypeCollection 0x71BF28, TXGlobalTileList 0x72D588, TIntegerList
0x4AA4E4, TAffineVectorList 0x4A9B84, TXTrackNodeList 0x7E49BC, TXTileChallengeList 0x71A034; IDR names
`<unit>.<class>.Create`); TBitmap.Create binds by its stock IDR name; the fifteen class references bind through
d7-data-refs-v1 `class_ref` (equal real class names, unique among the native VMTs, equal class shapes).

Owner decisions used: B2 of 2026-12-02 (the players, XPlayer.TXPlayer, as TObject); V1 through the declared
OSWPersistentClasses (class-metadata-witness-9's declaration with TPersistentObjectList's constructor added as
dep_0089DD0C). V2/V4 are not used.

Full EXE checkpoint, source-edit and runtime stages are pending.
