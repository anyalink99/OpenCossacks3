# Initialized DATA globals, batch 16: resourcestring import cells of repeated texts, named by the accepted descriptor binding

Batch 16 is [initialized-globals-6-20261202](../initialized-globals-6-20261202/README.md)'s code (copied and versioned:
chunk prefix `initialized_globals_16_01/globals_`, unit
[InitializedGlobals16.pas](../../recovered/source-initialized-data/InitializedGlobals16.pas), own adapter), rerun in wave 13
after [linked-resource-descriptors-2-20261204](../linked-resource-descriptors-2-20261204/README.md) (Q-TINFO-3) owned the
24 TResStringRec descriptors whose texts repeat in the string table. Every batch-4/6 gate is kept.

One change (COORDINATOR Q-MAP-1, extension of V6 + Q-TINFO-3; `.local/wave13/MAP/QUESTIONS.md`):
* **discover.resstr_bindings**: a descriptor whose text has more than one native string resource is no longer refused
  when linked-resource-descriptors-2's pinned `selection.json` binds that descriptor (same site, identifier and text) to
  `Unit.Name`, that name is a declaration of the text (stock reference source), and, with an inventory, every descriptor
  byte is owned by that family's proof. `name_rule` = `accepted descriptor binding (linked-resource-descriptors-2)`;
  verify.py pins that selection.json.
* **compile.py**: a compiled cell is matched to a selected descriptor by its compiled symbol first (`@Unit.Name`), then by
  unique text as before; texts can no longer tell 'OK' (SOKButton) from 'OK' (SMsgDlgOK).
* **verify.py demonstration edit**: the first Pointer cell is pointed at the selected descriptor of another text.

## Selection (guarded inventory inv-pack-A, main 5f538019d; base of this commit 65409d153): 23 cells, 92 B
Consts (17): SRetryButton, SMsgDlgHelp, SOKButton, SIgnoreButton, SMsgDlgCancel, SMsgDlgNo, SAllButton, SYesButton,
SMsgDlgRetry, SMsgDlgOK, SMsgDlgIgnore, SHelpButton, SMsgDlgAll, SMsgDlgError, SCancelButton, SNoButton, SMsgDlgYes,
SmkcSpace; SysConst SShortMonthNameMay, SLongMonthNameMay; RTLConsts SInvalidProperty, SInvalidPropertyValue; ZLibConst sError.
Refused: 0x8A2D94 SynEditStrConst.SYNS_AttrSpace ('Space' declared by a layer source; not loaded for a text whose stock
declaration is unique).
Pending: full EXE checkpoint (integrator), source-edit/runtime stages.
