# Save/replay batch 01

Frozen scope: **66 candidates / 11,500 indexed bytes**. Accepted: **60 full Pascal
bodies / 4,543 indexed bytes + 172 independently owned handler bytes**.
All 66 dispositions are recorded; six candidates remain native. This does
not complete the map/game-state format or its serializers.

The accepted whitelist is installed in `recovered/project.json`.
See the [module contract](../../recovered/pascal-save-replay/README.md) and
[format evidence](../../recovered/pascal-save-replay/FORMAT.md).

`selection.json` fixes the original addresses. `bindings.json` names typed native
call/slot boundaries; their compiler facades and class VMTs are never installed.
`proof.json` preserves complete code bytes, hashes, detailed MAP bounds,
address operands, native ownership and finally-tail evidence for accepted bodies,
as well as the exact refusals and uncompleted native intervals. The installed
whitelist is in `recovered/project.json`; its generated layer copy stays local.
`inputs-sha256.json` pins the source and evidence.

Reproduction, from the repository root with the configured pinned Python:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-01/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-01/edit_demo.py --project .local/OWNED_FRESH_EDIT
```

The verifier builds DLL/MAP output in an owned short temporary directory,
repeats every full-body proof and runs 27,436 CPU/callback checks and fourteen
negative proof tests. It separately checks the native RTL Trim/SameText/
CompareText/ExtractFilePath identities. CompareText's stock REP CMPSB is verified by the existing
reference-free RTL CFG and literal whole-body equality; the Pascal recovery
checker is unchanged and that helper receives no source credit.

The generic address and graph checkers remain byte-for-byte unchanged. The
separate versioned `nested_save_link.py` profile recognizes only empty-except
inside managed-finally with exactly three string temporaries. Its stock runtime
span identities preserve all non-address bytes, internal targets and address
operand layout, require a unique native correspondence and verify the specific
handler+5 and DoneExcept return ABI. They are named ABI identities, not callee
source proofs, and earn no coverage. Source bodies require full exact linking
and complete CFG under that strict profile; the proof records both frame graphs.
The main builder's additive dispatch uses that profile only when named in a proof.
The preserved legacy audit explains the generic linker's unreachable-continuation
refusal; no earlier frozen reports or checker files were rewritten.

`edit-demo.json` records an intentional WriteInt24 byte-count edit in an owned
copy, a full rebuilt EXE with a single changed operand and an edited owned CPU
fixture. Engine replay/save/load, real file IO, worker threads and network
compatibility are separate from these tests.

Generated DLL/EXE/DCU/MAP, compiler logs and failed attempts stay in ignored
local directories or owned temporary directories. No stored compiler output is
needed to reproduce this batch.
