# Initialized DATA globals, batch 25 (IG23 code + owned-pointee indirection cells): SysUtils.HexDisplayPrefix import cell

Code: initialized-globals-23-20261205 with its own prefix `initialized_globals_25_01/` (cell-mode "both") and one rule
(COORDINATOR Q-MAP2-1, extension of DATA7 Q1 (a)/(b); `.local/wave13/MAP2/QUESTIONS.md`), the IG25 branch of the
indirection-cell block in plan.derive:

* a linker indirection cell C (native DATA, relocated) that is wholly unowned and whose pointee T = [C] is the **start of
  an object that a proved family already owns whole** is owned as the cell only (`owned` placement), when an installed
  reader layer's pinned patch binds C to a relocated, non-public compiled cell C' whose value is the start of a public,
  non-`dep_` DATA object `Ident` of that layer's detailed MAP, and the owner record's symbol names the same identifier
  (`Ident`, `Unit.Ident` or `data.Ident@<T>+0`, plan.owned_name). Before, the cell block only paired unowned objects
  (`t not in targets`), so such cells stayed native.
* The owner record (va, size, symbol, evidence) is kept in the placement; physical.pins requires its evidence proof to be
  pinned; verify.py re-derives the binding with the recorded owners and, with --inventory, requires every recorded owner
  to be a row of the guarded inventory and repeats the derivation with all inventory owners (the Q1 (a) code path).
  The object itself is not modelled or claimed; the cell is emitted as `dd` of T (relocated) and compared with the
  native bytes. Every IG23 rule, gate and pin is kept.

Negative checks (lab `C:/Temp/w13-MAP2-lab/dry25.py`, plan.derive on the two reader layers' compiles): an owner symbol
renamed to another identifier, an owner row not starting at T, and an unowned pointee each leave the cell unbound.

## Selection (guarded inventory C:/Temp/integ12/inv-pack-E 5,613,378, main e50791db9): 1 cell, 4 B
| Cell | Pointee (owner) | Reader layers |
| --- | --- | --- |
| 0x8FCBA8 `import_HexDisplayPrefix` | 0x8F2858 SysUtils.HexDisplayPrefix (delphi-sysutils-pe-initial-state-20261124) | pascal-fast-rtl-123 (GetEnumName), pascal-fast-script-98af (VarTypeAsText, TranslateResult) |

Not bound (no named compiled pointee): 0x8FBF50 (CustomDirectory), 0x8FCCEC (EmptyHmgMatrix) - read only through
`NativeSlot_*` stand-ins of pascal-script-values or unnamed cells of template bodies; 0x8FC028 / 0x8FC5D4
(PatternFileExt / PatternDirectory) - the compiled cell of pascal-scene-resource-parameters points outside the layer's
DATA publics.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
