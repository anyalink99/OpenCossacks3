# Source revision: two TSteamCallbacksManager routines in their real unit XDScriptSteamAPP

No byte credit. The accepted rows 0x70444C (round 270, 190 B) and 0x705024 (round 277, 712 B) move into one revision
layer whose unit is the real XDScriptSteamAPP: the unit of
[game-template-bodies-SteamAPP-20261130](../game-template-bodies-SteamAPP-20261130/README.md) (the real
TSteamCallbacksManager and its 145 callback adapters in slot order, compiled again but not installed here), followed
by the two routines in native order (see
[the unit README](../../recovered/pascal-game-template-bodies-XDScriptSteamAPP-20261202/README.md)). The builder is round
270's (round 277's is identical) with the names changed; verify.py is round 290's revision verifier with round 270's
Delphi 7.0 settings and COUNT/BYTES 2/902.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.148` (0x704420, the
`array of Pointer` argument list of 0x70444C) and `.149` (0x704FF8, the `array of PChar` tag list of 0x705024) with
the native names and unit, which compiled-typeinfo-tails-9-20261202 then owns through the bodies' patches. Rounds
270/277 declared one view unit per body and compiled `.1`/`.2` under GB unit names.

Ordinals (as the SteamAPP revision measured them): the class TSteamCallbacksManager takes `.1`, the implementation
section `.2`, the adapters' argument arrays `.3`..`.147` in slot order, then `.148` and `.149`. No other native
anonymous TypeInfo lies between the adapters and 0x705024.

Changes against the SteamAPP unit: the two routines are declared as public methods of TSteamCallbacksManager and
appended after the adapters; the script dispatcher (XDMScript 0x7059F0) is the dep_007059F0 boundary (SteamAPP named
its stub `Dispatch`; its builder bound the adapters' calls through the callback table); the debug log 0x8CEBEC is the
dep_008CEBEC boundary; ExtractFilePath is the stock SysUtils routine (round 277 declared it as dep_0040D0A4).
OSWModLibrary declares TOSWModDat (size 0x60) and TOSWModLib (size 0x20) with round 277's field layouts and read-only
properties; Save (0x892FA4) and the relative-path test (0x892740) stay dep_<VA> boundaries. The steam_api procedure
variables stay round 277's companion unit GC00705024_CL2 (imported-data cells bound by targets.json).

Full EXE checkpoint, source-edit and runtime stages are pending.
