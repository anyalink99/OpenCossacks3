# Initialized DATA globals, batch 9: objects bound through the linker's indirection cells

Owner decision DATA7 Q1, 2026-12-03 (relayed by the wave-12 coordinator): **YES for (a) and (b)** - a DATA object
of a declaring layer may be bound through the pinned indirection cell ("import cell") that an installed body reads;
in (b) the batch also owns the cell. `cell-mode.json` = `"both"` (pinned; `"owned"` = (a) only).

Code: initialized-globals-5-20261202's compiled-data-values route (versioned copy, as batch 7: no `object` / `class`
bindings), with one new pairing (plan.py, docstring): an installed body reads the native DATA cell C (relocated)
through a pinned link_proof patch whose compiled target C' is an unnamed relocated dword of the compiled DATA section
(the cell DCC32/the linker emits for a variable of another unit); the compiled value of C' is the start of a public
DATA object `Ident` of the layer's detailed MAP (never a `dep_<VA>` stand-in). The native object is T = [C]; its
value is the compiled one (data.model), selected only where equal to the native bytes.
* (a) C owned by a proved family: its owner record (va, 4, symbol, evidence proof) is kept in pairings.json, its
  evidence proof is pinned, and verify.py re-checks it against the guarded inventory (as batch 5's `object`).
  Here: DefaultWhite 0x8F4AF4, NullHmgVector 0x8F4B04, DefObjMat3DS 0x8F61D8 (cells of initialized-globals-20261130).
* (b) C wholly unowned: the batch owns C as `import_<Ident>`, value = the address of the paired native object
  (`addr` model of the object's placement).

## What this batch owns (proof base 01cf06bab, guarded inventory inv0 5,596,182)

**369 B** = 249 B in 33 objects + 120 B in 30 cells, 63 fields, 40 chunk rows, 11 layers:

| Layer | Bytes | Objects |
| --- | ---: | --- |
| pascal-lwo-model | 112 | NullHmgVector (a); POLS_TYPE_FACE..BONE, VMAP_TYPE_WGHT..SPOT, PTAG_TYPE_SURF..SMGP (0x8F6278, 48 B) + 12 cells |
| pascal-3ds-support / -mesh / -import | 125 | DefPoint3DS..NodeTags (0x8F6190, 96 B; DefObjMat3DS via (a)), vGLVectorFileObjectsAllocateMaterials + cells |
| pascal-vcl-142 | 48 | AddDataModule, RemoveDataModule, ApplicationHandleException, ApplicationShowException (0x8F3190, 32 B) + 4 cells |
| pascal-fast-rtl-123 | 24 | VarToLStrProc, VarToWStrProc, HeapAllocFlags + 3 cells |
| pascal-fast-vcl-109 | 20 | CLSID_AutoComplete (16 B) + cell |
| pascal-game-template-bodies-HdrTone | 16 | DefaultWhite (a) |
| pascal-script-services-91, pascal-fast-script-98ab, pascal-network-indy | 24 | LaunchGravity, GStack, GServeFileProc + cells |

Exact rows: selection.json (field, role, width, model, layer), pairings.json (via: `['cell', layer, function,
compiled cell, native cell, owner record or null]`), placements.json.

Not covered: objects whose compiled value differs, objects reached only through `dep_` stand-ins, and cells whose
pointee another family already owns partially. Source-edit and runtime stages are pending; full-EXE checkpoint
pending (integrator).
