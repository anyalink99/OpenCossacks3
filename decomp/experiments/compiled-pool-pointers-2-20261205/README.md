# Literal-pool pointer tables, batch 2: cells left by batch 1, resourcestring import cells of repeated texts

Batch 2 is [compiled-pool-pointers-20261202](../compiled-pool-pointers-20261202/README.md)'s code (copied and versioned:
chunk prefix `compiled_pool_pointers_2_32/`, own adapter and pins) with two additions (COORDINATOR Q-MAP-2,
`.local/wave13/MAP/QUESTIONS.md`; extension of B6 + Q-TINFO-3 + Q-MAP-1; no check of batch 1 relaxed):

* **Pieces of batch 1.** The bytes batch 1 left unowned inside its pieces (cells it could not bind) are candidate pieces
  anchored by batch 1's recorded piece and anchor read (its bindings.json and selection.json are pinned). verify.py
  checks the anchor read, the distance and the piece exactly as for batch 1's rows.
* **Repeated-text descriptors.** A compiled descriptor C and a native descriptor T of one text that is repeated
  ('OK' = Consts.SOKButton / SMsgDlgOK, 'May', 'Cancel', ...) pair when T is owned by
  [linked-resource-descriptors-2-20261204](../linked-resource-descriptors-2-20261204/README.md) as
  `Resource N Unit.Name module`, C lies in the compiled MAP module segment `Unit`, both images hold the same number of
  descriptors of that text in `Unit` (every native one named so), and C and T have the same address rank among them
  (DCC32 links a unit's referenced resourcestrings in declaration order). Their import cells (owned by
  [initialized-globals-16-20261205](../initialized-globals-16-20261205/README.md)) then bind as `resstring_cell`.

## Selection (guarded inventory of the IG16 proved state, 5,610,228): 16 cells, 64 B, all `resstring_cell`
SysUtils `_InitResStrings` table (0x412EAC, 0x412F3C), Dialogs (0x440FA4..0x440FF8, 5 cells), Buttons (0x448F78..0x448FE4,
8 cells), Menus (0x486054). Refused (report): 0x445E78 (descriptor 0x445D58 not named by LRD2), 0x47DE14/18 and 0x8921F0
(targets not owned), 0x441000 (cell crosses batch 1's piece).
Needs initialized-globals-16-20261205 installed first (its proof.json is pinned evidence).
Pending: full EXE checkpoint (integrator), source-edit/runtime stages.
