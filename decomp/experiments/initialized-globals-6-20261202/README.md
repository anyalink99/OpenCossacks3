# Initialized DATA globals, batch 6: resourcestring pointers named from layer sources and by native neighbours

Batch 6 of [initialized-globals-4-20261201](../initialized-globals-4-20261201/README.md) (its code copied and
versioned: chunk prefix `initialized_globals_6_01/globals_`, unit
[InitializedGlobals6.pas](../../recovered/source-initialized-data/InitializedGlobals6.pas), own adapter). It takes
the DATA pointer cells to owned `TResStringRec` descriptors that batch 4 refused because the descriptor's text has no
unique stock declaration (owner decision 2026-12-02, second round, V6). Every batch-4 gate is kept; the
resourcestring names come from two more sources, both re-derived by `verify.py` (discover.resstr_bindings):

1. **Layer-source resourcestrings.** An interface resourcestring of a unit that a recovered layer compiles from its
   own source (layer origin `recovered_pascal`, the file pinned by its sha256 in the layer's sources, e.g.
   `pascal-network-indy-20261115/IdResourceStrings.pas`) is a declaration when the layer's fresh compile (accepted
   carrier compiler, `compile_layer_map`) links the unit: its detailed MAP has code publics of the unit's own segment.
   Delphi 7 MAPs list no resourcestring publics (measured on the Indy layer fast-script-98ab: only
   `IdResourceStrings.IdResourceStrings` and `IdResourceStrings.Finalization`), so the MAP proves the unit link and
   the text plus the name-choice rule below fix the identifier. The witness compile reads the unit from that layer source (unit closure) and checks that the
   compiled descriptor at `@Unit.Ident` names a DLL string resource with exactly the native descriptor's text
   (compile.py, as in batch 4).
2. **Name choice for duplicate texts** (deterministic). Delphi emits a unit's resourcestring descriptors in
   declaration order (unreferenced ones are dropped). For each declaration (Unit, Ident) of the target's text, the
   nearest native descriptors before and after the target (inside its contiguous run of descriptors, at most 8
   steps away) whose texts are declared exactly once in Unit are the anchors; the declaration must lie between the
   two anchor declarations in Unit's order and be the only declaration of the target's text between them. Exactly
   one declaration over all candidate units must satisfy this, otherwise the cell stays refused (`name_rule` in
   selection.json records `unique declaration` or `neighbour anchors`).

Targets of batch 4's refusals: the Indy status texts (`IdStati`-like table of 6 descriptor pointers: 'Resolving
hostname %s.', 'Connecting to %s.', 'Connected.', 'Disconnecting.', 'Disconnected.', '%s'; 'Connected.' and
'Disconnected.' are also RSLogConnected/RSLogDisconnected) and 'Confirm' (Consts.SMsgDlgConfirm vs
VDBConsts.SConfirmCaption, chosen by its Consts neighbours 'Information' and '&Yes').

The selection, the evidence and the byte counts are in selection.json / summary.json; the scratch proof and the
negative tests (batch 4's plus a duplicate-text cell named by the other declaration) are in
`.local/wave10/META4/evidence/ig5/`. Full EXE checkpoint, source-edit build and runtime are pending.
