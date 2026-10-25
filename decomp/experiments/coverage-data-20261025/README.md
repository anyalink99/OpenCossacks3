# Data coverage batch, 25 October 2026

Actor: Niotid. Base main: `6569b6c`. Native claim:
`794b21ca-5211-4262-b9b7-a1534e9f1532`.

The bounded selection contains 26 previously unaccepted indexed entries of the
persistent object list. The saved Ghidra database was reused without reanalysis;
`evidence/` retains decompilation/CFG responses and `selection.json` retains the
complete indexed native bytes/instructions, ownership and preflight results.

The delivered source proves **24 complete bodies / 1,027 new unique indexed
bytes**, including Pack (110 bytes), QuickSort (129), overlap-safe range deletion
and movement, count/capacity growth, shallow append and explicit object lifetime.
IndexOf (71 bytes) is blocked by REPNE SCASD; AddNulls (56) compiled to a different
52-byte body. Neither receives source credit. Earlier candidate attempts are
preserved; no comparison rule was weakened to accept them.

`pass05/` is the final proposal checkpoint. `production-proof/` contains the full
installed-source carrier DLL/MAP/compiler log; `layer.json` contains all complete
link proofs and source/toolchain pins. `archive.json` records exact file hashes;
Git attributes preserve artifact bytes before staging. Compiler placeholders,
anchors, VMT data, RTL and stock DCUs earn no new credit.

The real Delphi executable fixture passed **54,789 checks** in 100 deterministic
randomized model rounds. It compares pointer-list operations against an independent
dynamic-array model, exercises shallow append and both move directions, stable
non-nil packing, sorting/duplicates, capacity shrink/zero-fill, actual object
destruction and reentrant Count changes. Only the unrecovered IndexOf boundary is
replaced by an explicitly identified linear scan. No engine helper or game run
is claimed. Full compiled fixture sources/EXE/MAP/log are retained.

Fresh verification recompiled/reproved all 24 bodies and reran the same fixture.
Local integration then rebuilt the entire mixed EXE with byte-exact SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`;
see `integration-baseline.json`. The production source is
[`recovered/pascal-coverage-data`](../../recovered/pascal-coverage-data/README.md).

```powershell
python decomp/experiments/coverage-data-20261025/integrate.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-data-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

`integrate.py` adds only this layer, refuses conflicting installed VAs and is
idempotent. The parent integration task merges other layers and updates the shared
manifest, ledger and progress documentation. The fixed incomplete denominator
2,997,258 and previous 694 outside-index bytes are unchanged.
