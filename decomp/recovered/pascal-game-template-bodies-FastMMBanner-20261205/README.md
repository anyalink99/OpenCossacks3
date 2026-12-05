# FastMM4 unit finalization (source revision, no byte credit)

`FastMM4.pas` is the round-11 unit GB0040AB5C with the unit name FastMM4 (PACKAGEINFO lists FastMM4; IDR `_Unit6`
holds FastGetMem 0x409A38, round 309) and the AnsiString global as the initialized variable FastMMBanner with the native
copyright text (identifier not evidenced, owner decision Q-DATA9-1). The finalization calls the native routine 0x40AB18
(round 89; a declared boundary) and releases the banner as natively. Eliminated dependency: the `dep_008F20D4` data
stand-in. Behavior and source-edit tests: pending.
