# Source revision: the file-IO manager constructor with its mods/dlcs names as AnsiString typed constants

No byte credit. The accepted row 0x4C37DC (round 168, 289 B, `GB004C37DC.TX.Create`, IDR
`OSWApplicationFileIO.TOSWApplicationFileIO.Create`) moves into the revision layer
[pascal-game-template-bodies-OSWFileIODirs-20261204](../../recovered/pascal-game-template-bodies-OSWFileIODirs-20261204/README.md)
whose unit is OSWApplicationFileIO (unit and class names evidenced by RTTI/PACKAGEINFO). The round declared the four
strings as `dep_008F4D2C..dep_008F4D38` variables; the revision declares them as AnsiString typed constants
ModsDirectory = 'mods', ModsIniFile = 'mods.ini', DlcsDirectory = 'dlcs', DlcsIniFile = 'dlcs.ini' (owner decision
Q-DATA9-1: identifiers not evidenced - value, type and placement proved by the compile). The builder is round 315's
(as in the FastcodeVendor revision) with the names changed; verify.py is that revision's verifier with COUNT/BYTES 1/289.
Purpose: the AnsiString typed-constant pair route (initialized-globals-14 cells + compiled-literal-pools-7 literals).
Behavior and source-edit tests: pending.
