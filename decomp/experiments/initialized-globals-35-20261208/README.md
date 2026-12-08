# Initialized DATA globals, batch 35 (IG26 code, IG15 layout witness counting every layout point)

Code: [initialized-globals-26-20261205](../initialized-globals-26-20261205/README.md) unchanged except names (prefix
`initialized_globals_35_01/`, scratch path) and the layout witness of the IG15 rule (owner question Q-DATA10-1: import
cells whose pointee is a public BSS variable of the layer's compile). Wave 14 POOL17, coordinator item 2: library-read
import cells. Extension decided by POOL17 and logged in `.local/wave13/POOL17/status.md`.

The IG15 rule asked for at least two candidate cells of one declaring module with a single delta (native pointee
minus compiled pointee). Candidates are unowned target cells, so a module whose other cells were already owned by
earlier batches never reached two. `plan.layout_witness` counts every layout point of the module in the same compile:
(a) every import cell of the compile that holds a public of the module, owned or not, a target or not; (b) every
pinned patch whose compiled target is a BSS public of the module (a direct access by the module's own code). The
module qualifies with at least two points and one single delta over the points and the candidates.

Compiler oracle (Delphi 7.1): unit U2 reading unit U1's uninitialized `GV` compiles to `mov eax, [cell];
mov eax, [eax]`. The cell is a DATA dword outside every unit's MAP data block and holds GV's BSS address. The library
cells are therefore import cells, not the globals' own storage.

Selection (inventory C:/Temp/integ15/inv-pack-7; worktree of main 73cfad2cb + POOL17's queued batches; reservations:
every active claim): `{"targets": 142, "layers_compiled": 98, "pointer_bytes_by_rule": {"bss": 8}, "objects": 2,
"fields": 2, "bytes": 8, "pointers": 8, "layers": 2, "mismatch_bytes": 0}`.

| Cell | Pointee | Layer | Layout points (delta) |
| --- | --- | --- | --- |
| 0x8FBF18 | TntSysUtils._SettingChangeTime (0x905F78) | fast-tnt-112 | cells 0x8FBCB4, 0x8FBF18, 0x8FC4E8 + direct Win32PlatformIsUnicode (4702320) |
| 0x8FC138 | IdStack.GSocketListClass (0x90430C) | network-indy | cell 0x8FC138 + direct `.6` 0x904310 (5130420) |

Not paired (one layout point only): 0x8FC604 Menus.PopupList (fast-tnt-112), 0x8FCD40 Classes.GlobalNameSpace
(fast-vcl-109, vcl-142). tests.py: 6 witness tests. Claim 1f9a3476. Pending: source-edit/runtime stages; full-EXE
checkpoint.
