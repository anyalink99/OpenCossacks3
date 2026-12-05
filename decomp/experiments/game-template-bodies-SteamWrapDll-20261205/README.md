# Source revision: the Steam wrapper unit finalization with its library name as an initialized AnsiString

No byte credit. The accepted row 0x6F4168 (round 142, 74 B, `GB006F4168.Finalization`, IDR `_Unit404.Finalization`) moves into the revision
layer [pascal-game-template-bodies-SteamWrapDll-20261205](../../recovered/pascal-game-template-bodies-SteamWrapDll-20261205/README.md).
The round declared `dep_008FA4EC: AnsiString`; the revision declares the initialized variable SteamWrapLibName = 'steamwrap.dll'
(owner decision Q-DATA9-1: identifier not evidenced - value, type and placement proved by the compile; the unit name
stays the round's stand-in, the native unit is not identified). The builder is round 315's with the names changed;
verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/74. Purpose: the AnsiString pair route (cell 0x8FA4EC by an initialized-globals-14 copy, literal 0x6ED1C8 by a compiled-literal-pools-7 copy). Behavior and
source-edit tests: pending.
