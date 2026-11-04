# 3DS lazy payload decoding

`C3Payload3DS.TFile3DSPayload.ReadChunkData` implements native `0054C79C`.
The class adds no fields to the 64-byte `TFile3DS` reader from batch47. Its
source VMT is a compile-time view and is not installed in the game. The native
reader, caches, allocation helpers and dispatch continue to use their existing
layout. `C3PayloadMemory.FreeChunkData` implements native `00547C2C`.
Together these two complete bodies prove 9,033 bytes, including 8,635 in the
fixed index and 398 separately owned case-table/finally bytes.

The decoder lazily reads scalar, RGB, string, mesh vertex/flag/face/UV/smoothing,
material group, matrix, box-map, light/camera, keyframe track and raw/XDATA
payloads. A nonnil cached payload suppresses further reads. `PARENT_NAME` is
generated state, not a string read from the wire. The source preserves the
original nontransactional short-read behavior: a partially populated allocated
payload can remain cached after an exception. This increment adds no input
validation or exception recovery policy.

`FreeChunkData` releases the original tag-dependent raw blocks. It does **not**
finalize managed string fields. Do not treat it as a general owning-record
finalizer. Fixtures explicitly finalize their own strings before raw release,
or adopt and release a deliberately observed stranded string reference.
This documents existing behavior; it does not repair the native memory policy.
No borrowed reader/chunk view may be allocated or copied as an owning object.

From the repository root, with its pinned Python environment:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-payload-48/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/3ds-payload-48/edit_demo.py
```

The edit demonstration changes the actual `MSH_BOXMAP` loop from six names to
five, rebuilds the complete EXE and checks the revised stream consumption and
decoded fields. The loop bound is an example of a supported same-shape source
edit. Class extents, managed frame cleanup, address bindings, branch/table
structure and canonical record-copy encodings remain pinned. More structural
edits need fresh proof; `--allow-changes` is not a general relocation compiler.

3,582 owned CPU assertions cover the source decoder and raw release, including
all ten track variants, flag combinations, a synthetic nested triangle mesh
through the parent reader's explicit `ReadChunkHook`, cache and short reads.
`DecodePayload` is that uninstalled test adapter; it earns no source credit.
Parent utilities/factory/destructors are explicit fixture models. Natural game
assets, rendering, malicious inputs, allocation failures and native lifetime
integration are not tested. The `0054F314` OSW3DS importer, mesh/material
conversion and native helper implementations remain separate work.

Historical GLScene provenance and complete CFG/SEH/address evidence are in
[batch48](../../experiments/3ds-payload-48/README.md). No exact upstream version
of the game's modified GLScene is inferred from these matches.
