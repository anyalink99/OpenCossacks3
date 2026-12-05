# Source revision: the Steam bridge unit finalization with its library name as an initialized AnsiString

No byte credit. The accepted row 0x6ED138 (round 87, 84 B, `GB006ED138.Finalization`, IDR `sub_006ED138`) moves into the revision
layer [pascal-game-template-bodies-SteamAppDll-20261205](../../recovered/pascal-game-template-bodies-SteamAppDll-20261205/README.md).
The round declared `dep_008FA4E4: AnsiString`; the revision declares the initialized variable SteamAppLibName = 'steamapp.dll'
(owner decision Q-DATA9-1: identifier not evidenced - value, type and placement proved by the compile; the unit name
stays the round's stand-in, the native unit is not identified). The builder is round 315's with the names changed;
verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/84. Purpose: the AnsiString pair route (cell 0x8FA4E4 by an initialized-globals-14 copy, literal 0x6ECC80 by a compiled-literal-pools-7 copy). Behavior and
source-edit tests: pending.
