# Source revision: the Mapi finalization in the real VCL unit Mapi

No byte credit. The accepted row 0x44A6E0 (round 87, 78 B, `GB0044A6E0.Finalization`, IDR `_Unit69.Finalization`)
moves into the revision layer
[pascal-game-template-bodies-MapiDll-20261204](../../recovered/pascal-game-template-bodies-MapiDll-20261204/README.md)
whose unit is Mapi with the Delphi 7 names of `Source/Rtl/Win/Mapi.pas` (decomp/reference/delphi7): the initialized
interface variable `MAPIDLL: string = 'MAPI32.DLL'` (0x8F3880) and the implementation variable `MAPIModule: HModule = 0`
(0x8F3884), freed by the finalization `if MAPIModule <> 0 then FreeLibrary(MAPIModule)`. The builder is round 315's with
the names changed; verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/78. Purpose: the AnsiString
pair route (initialized-globals-14 + compiled-literal-pools-7). Behavior and source-edit tests: pending.
