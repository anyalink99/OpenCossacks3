# Initialized DATA globals, batch 17 (IG15 route + same-compile direct-reference witness): BSS-pointee import cells

Code: [initialized-globals-15-20261204](../initialized-globals-15-20261204/README.md) with its own prefix
`initialized_globals_17_01/` and one addition in plan.py (`direct_witness`, COORDINATOR Q-PROP-2, extends Q-DATA10-1):

* IG15 binds a linker import cell C whose pinned patch pairs it with a compiled import cell C' holding a public,
  non-`dep_` BSS variable of the layer's MAP when, per (layer, declaring module), native pointee - compiled pointee is
  one constant over at least two cells. IG17 additionally binds a cell of a group that fails this witness (a single
  cell of its module in that compile) when the **same layer compile references the variable directly**: one of the
  layer's pinned link_proof patches binds the compiled pointee address itself (an operand of a body of this compile,
  compared by that body's accepted proof) to exactly the native address the cell holds (`tails.address_map` drops
  addresses bound to two native addresses). Cells whose variable is referenced directly only by another layer are not
  bound.

Every rule, gate and test of IG15 is kept; old routes are unchanged. The cell is emitted as `dd` of the native pointee
(relocated) and compared with the native bytes; the BSS variables themselves (no initialized bytes) are not claimed.

## Selection

See selection.json / recovery-targets.json (discover on C:/Temp/integ11/inv-pack-C, cache of compiled layers).
Expected (lab derive): System ErrorProc, ExceptionClass, ExceptClsProc (pascal-fast-rtl-123, IG15 delta witness:
the three cells were not yet targets when IG15 ran), TntForms.TntApplication (pascal-fast-tnt-112, direct witness),
Controls.NewStyleControls (pascal-vcl-142, direct witness: THintWindow.CreateParams).

Not bound: GlobalNameSpace (0x8FCD40) and PopupList (0x8FC604) - direct references only in other layers;
TntSysUtils._SettingChangeTime (0x8FBF18), IdStack.GSocketListClass (0x8FC138) - no witness;
0x8FBCF0 - compiled pointee is a `dep_` stand-in; the five 0x9059DC..0x9059EC cells - read through code-section
operands of pascal-game-template-bodies-9 (no compiled DATA import cell).

Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
