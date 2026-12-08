# Initialized DATA globals, data revision 1: IG26 code + the SignIndices supersession

Drafted by DATA14W (wave 13/14, 2026-12-07); taken over and finished by POOL17 (wave 14, coordinator order
2026-12-08: "take over the paused DATA14W's remaining scope").

Code: IG26 (initialized-globals-26, IG25 code) unchanged except names (prefix `initialized_globals_rev_01/`, scratch
path) and the data-revision view in [physical.py](physical.py), [discover.py](discover.py) and [verify.py](verify.py):

* superseded.json retires one frozen owner, IG-1's `InitializedGlobals.G008FA722` (6 B at 0x8FA722,
  `array[0..5] of Byte = (2, 3, 4, 141, 64, 0)`). That row covered the tail of the typed constant
  `SignIndices: array[-2..2] of Byte = (0, 1, 2, 3, 4)` at 0x8FA720 (read by 0x8312D0 as `[reg + 0x8FA722]`) and the
  `8D 40 00` dcc32 fill after it. The source revision
  [game-template-bodies-SignIndices-20261207](../game-template-bodies-SignIndices-20261207/README.md) declares the real
  object in its reader's unit; this batch owns it from that compile. Scope 0x8FA720..0x8FA728.
* `without_superseded` removes exactly the superseded rows from the manifest view (each installed exactly once) and
  gives their indices; `prior_manifest` removes exactly this batch's rows and puts the superseded rows back at their
  indices, so earlier adapters see the manifest they proved; `retain` drops exactly the superseded owner records.
  The registration (`.local/wave13/POOL17/registration-igrev1.py.txt`) composes the earlier adapters with `retain`.
* cell-mode.json "both": the IG15 rule (owner question Q-DATA10-1: import cells whose pointee is a public BSS
  variable of the layer's compile, with a per-module constant-delta layout witness) and the IG25 rule (Q-MAP2-1: the
  pointee is owned whole by a proved object of that name) both apply.

Stacked on the source revision
[game-template-bodies-ScriptGlobalCells-20261208](../game-template-bodies-ScriptGlobalCells-20261208/README.md)
(POOL17), which declares the five script globals 0x9059DC..0x9059EC in `GC0060F254` and makes their ten accessors read
them through the import cells 0x8FC8B0 / 0x8FC200 / 0x8FC2A8 / 0x8FBC60 / 0x8FCB54 (IG15 rule).

POOL17 additions (logged in `.local/wave13/POOL17/status.md`):

* **negative low bound** (extension of IG22 / Q-DATA12-1, block after IG22's in `plan.derive`): dcc32 addresses
  `X[i]` of `X: array[L..H] of T` with L < 0 as `[reg + @X[0]]`, inside the array, so SignIndices' reader 0x8312D0
  patches 0x8FA722, not the object start. A pinned patch ct -> nt pairs the object when all of these hold: the last
  compiled public at or below ct is X at cs; d = ct - cs > 0 lies inside its extent; the layer's source revision
  declares `X: array[L..H] of T` once with L < 0, scalar T and d = -L * SizeOf(T) (`negative_low_bound`); exactly one
  targets.json name of that revision experiment binds X to nt - d (`revision_targets`, proof module checked).
  The via record is IG22's `lowbound` with a negative offset.
* fixes to the draft: `manifest_view` shadowed the module `physical` (the discover had never run); scratch moved to
  POOL17's lab; superseded.json and every family file are now pinned (inputs-sha256.json, 825 pins).

Discover (inventory C:/Temp/integ15/inv-pack-7 = 5,618,642, worktree of main 73cfad2cb + the ScriptGlobalCells
revision frozen in the clone, 8ac60193b; reservations = every active claim of `recovery.py status`, POOL17's IG33
claims included): `{"targets": 262, "layers_compiled": 166, "pointer_bytes_by_rule": {"bss": 20, "owned": 4},
"objects": 7, "fields": 7, "bytes": 29, "pointers": 24, "layers": 3, "mismatch_bytes": 0}`.

| Object | Bytes | Rule | Layer |
| --- | ---: | --- | --- |
| GB008312D0.SignIndices `(0, 1, 2, 3, 4)` at 0x8FA720 | 5 | negative low bound | game-template-bodies-SignIndices |
| import cell 0x8FBC60 -> GC0060F254.G009059E8 | 4 | IG15 bss | ScriptGlobalCells |
| import cell 0x8FC200 -> G009059E0 | 4 | IG15 bss | ScriptGlobalCells |
| import cell 0x8FC2A8 -> G009059E4 | 4 | IG15 bss | ScriptGlobalCells |
| import cell 0x8FC8B0 -> G009059DC | 4 | IG15 bss | ScriptGlobalCells |
| import cell 0x8FCB54 -> G009059EC | 4 | IG15 bss | ScriptGlobalCells |
| import cell 0x8FCCEC -> EmptyHmgMatrix (owned 0x8F4B84) | 4 | IG25 owned | EmptyHmgMatrixCell |

Net bytes: +29 installed, -6 superseded (IG-1 `G008FA722`, 0x8FA722..0x8FA727) = +23 B. The two 3-byte dcc32 fills
`8D 40 00` at 0x8FA71D (after the 5-byte array at 0x8FA718) and 0x8FA725 (after SignIndices) stay unowned. The
second one leaves IG-1's row with this supersession, so it is the family's job: a data-alignment-fill batch
(Q-DATA9-2) on the next inventory. Not selected (no pairing in this code): the library import cells 0x8FBF18
(TntForms), 0x8FC138 (Indy), 0x8FC604 (TntMenus), 0x8FCD40 (Forms). Claim 6f06364a.

Tests: [tests.py](tests.py). Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
