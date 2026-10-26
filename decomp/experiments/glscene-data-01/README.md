# GLScene data objects: first bounded batch

27 October 2026. Exactly 50 selected native entries were audited. Full strict
source/native proofs accept 38 bodies / 1,968 indexed bytes; 12 refusals remain
explicit in proof.json. No outside-index bytes or denominator changes are added.
Selection and installation are separate; the next batch needs user confirmation.

See [module contract and editing](../../recovered/pascal-glscene-data-01/README.md).

## Reproduction

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-data-01/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-data-01/edit_demo.py --project .local/fresh-data01-edit
```

The fresh verifier stages a sparse copy of pinned sources, compiles all five
carriers and complete MAPs in ignored scratch directories, and repeats every
full proof and refusal. It checks the exact production whitelist, native byte
intervals, MAP source ownership, complete CFG, constructor envelopes, all address
patches and typed dependencies. It runs owned CPU fixtures and negative class
slot/size/attribution and compiler search-path escape tests.

## Evidence kept in Git

- selection.json: fixed 50-entry scope, source declarations/pins and survey inputs.
- native-evidence.json: complete native bytes/instructions, index and metadata pins.
- reference/*.json: compact old survey symbol/operand inputs and original DLL/MAP
  hashes; old executable probes are not runtime inputs to the verifier.
- proof.json: complete final accepted/rejected rows and ownership evidence.
- layer-*.json: exact installation whitelists, source inputs and replay proofs.
- native-adaptations.json: the explicit dynamic -> virtual declaration adaptation.
- ownership-anchors.json: an already accepted, full proved caller establishing
  the small TGLCoordinates.Equals identity; hash and ledger membership are checked.
- edit-demo.json: source edit, full EXE byte-diff and owned fixture result.
- inputs-sha256.json: frozen inputs for fresh reproduction.

Compiler DLLs/DCUs/MAPs, logs, copied dependency trees, earlier attempts and full
EXEs stay under ignored .local directories. Upstream source notices are retained.
Uninstalled methods, ASM, compiler identities, callbacks and dependencies earn no
source credit. The source denominator remains 2,997,258 bytes.

## Scope of behavior checks

Owned historical classes exercise coordinates, nodes/splines, typed container
growth and values, reference ownership and Boolean streams. New pointer/matrix
views check 40-byte widths, 4/64-byte item widths and buffer aliases. Negative
tests reject altered native slots, sizes, fake class attribution and search-path
escape. No engine process, owned asset snapshot, GL context or frame is started.

The edit demo changes TPtrList.GrowthDelta 16 -> 32 in a separate source/project
copy. Every other EXE byte must remain identical to the pinned baseline. It tests
the edited source in CPU fixtures; it does not claim execution of the edited EXE.

The fixed-image compiler accepts explicitly project-bounded search directories
so existing pinned sources/resources can be reused. Defaults are unchanged.
For edits outside the camera, untouched camera layers use normal frozen replay
proofs. The camera placement backend is selected only when camera source hashes
change; its checks and all graph/address/constructor checkers remain unchanged.
