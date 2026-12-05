# Source revision: TInterfacedObject QueryInterface/_AddRef/_Release from the Delphi System source

No byte credit. Three accepted template stubs are the stock System methods of TInterfacedObject:

| VA | Size | Accepted row (retired) | System method |
| --- | ---: | --- | --- |
| 0x4076C8 | 38 | game-template-bodies-87-20261123 `GB004076C8.TX.QI` | TInterfacedObject.QueryInterface |
| 0x4076F0 | 19 | game-template-bodies-94-20261123 `GB004076F0.sub_004076F0` | TInterfacedObject._AddRef |
| 0x407704 | 40 | game-template-bodies-258-20261123 `GB00407704_VRV1.TInterfacedObject._Release` (itself a revision) | TInterfacedObject._Release |

verify.py is a versioned copy of the accepted System builder
[delphi-system-editable-runtime-20261121](../delphi-system-editable-runtime-20261121/verify.py) (its SHA-256 is pinned
in revision-cases.json; source_owner.py copied unchanged). It compiles the pinned Delphi System source (byte copies in
[pascal-system-interfaced-object](../../recovered/pascal-system-interfaced-object/README.md), whose probe DPR retains
TInterfacedObject; d7-system-unit-source-v1), identifies each body by its detailed-MAP source lines and declaration, proves it with the
strict body proof and the fixed-slot replay, and installs a `delphi-system-interfaced-object-20261204-01` layer that
declares the retired rows in `source_revision` (schema 1).

Owner evidence (coordinator decision Q-REVS-1, 2026-12-04 21:53): the accepted builders require the independent IDR
name; IDR labels 0x4076C8 `TContainedObject.QueryInterface` (an identical body). Here each body must be the jump target
of the same IInterface IMT slot of TInterfacedObject in both images (slot 0/1/2; one interface entry, IID IInterface,
equal IOffset 8; adjustor thunks `add dword ptr [esp+4], -8; jmp rel32` at native 0x401229/0x401233/0x40123D). The
IDR name is recorded where it agrees (_AddRef, _Release). Ownership: the three VAs may overlap only the rows they
retire; every other index/ledger/layer overlap check of the base builder stays. The base builder's ledger/manifest
hash pins of its own install base are replaced by those dynamic checks.

Purpose: interface thunk operands that jump to these bodies (TWinHelpViewer thunk_14/15/16 and others) can then be
bound by compiled-thunk-targets binding rule v2, which accepts an editable System layer as the installing layer.

Remaining: TInterfacedObject.BeforeDestruction/NewInstance (0x4076A8/0x4076B8) are still template stubs of
game-template-bodies-151 (not needed by the thunks). Source-edit and runtime tests: pending.

Install (revision mode, coordinator decision Q-INTEG11-2, 2026-12-05): the guarded runner reserves the intervals of a
sibling `cases.json` and refuses accepted ones ("Cannot reserve native intervals at 004076C8", accepted_skip), so the
case file is `revision-cases.json` and the install flag is `--revise`; the batch runs like a game-template source
revision freeze under its resource claim:
`python tools/recovery.py run --claim <C> --maintenance -- python <ABSOLUTE ROOT>/decomp/experiments/delphi-system-interfaced-object-20261204/verify.py --revise`.
In place of the reservation, --revise requires every compiled body to be a retired accepted row whose ledger entry is
exactly [va, va+size) (all bytes already accepted; no credit). Everything else, including the byte comparison of every
body (strict proof + replay) and the frozen re-check of `verify.py`, is unchanged.

## Fresh-checkout re-check (publication route 17)

The frozen `inputs-sha256.json` was written in a Windows working tree where the three maps
`fast-script-98ad/98af/98ag/native-idr-evidence.map` carry CRLF; Git holds them with LF and `.gitattributes` has no
entry for them, so `verify.py` on a fresh checkout (the validator's detached worktree) refuses on line endings only.
The ledger's fresh verifier is `verify_checkpoint.py` (after `zlib-104/verify_checkpoint.py`): it requires each map to
be exactly the committed LF bytes (SHA-256 pinned) or their CRLF form and the frozen pin to be the SHA-256 of that CRLF
form, runs the unchanged `verify.py` in the same process on the CRLF form and writes the original bytes back byte for
byte. No check of `verify.py` changes.
