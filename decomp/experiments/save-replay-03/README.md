# Full map loader proof, stage 03

This stage accepts the complete Pascal body at `00714940`, closing the remaining
root from the original 66-entry save/replay candidate set. The six additional
direct dependencies were accepted by stage 02. Child serializers and natural
engine loading/rendering remain separate work.

- Full native and compiled body: **5,317 bytes**, four ordinary finally frames.
- Fixed index: **3,984 bytes**; independently owned outside-index code: **1,333
  bytes**. No overlap with another indexed owner. Fixed denominator unchanged.
- Full baseline EXE: **5,768,048 bytes**, SHA-256
  `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
- **659 owned checks**, **13 negative checks**, **11 named stock ABI identities**.
  Retained callees and stock identities earn no source credit.
- Owned source edit DPI 96 to 120: one changed EXE byte at file offset
  **3,229,961** / native VA **00715509**; all other EXE bytes unchanged;
  **659 changed golden checks**. Edited SHA-256:
  `bd679e176c6d922a6fb50bb6ea1976bfd1df43c3e4d35392e1bf6cbf65a04e28`.
- Local source union: **1,274 bodies / 74,820 indexed bytes = 2.496281601%**;
  **2,372 outside-index bytes** tracked separately.

`build.py` compiles the real Pascal with the pinned Delphi 7 snapshot. The frozen
stage-02 ordinary-finally bounds profile independently bounds the complete
native body and compiled MAP/CFG. The unchanged `prove_body` checks every
non-address byte, address layout, complete closed CFG and symbol/literal binding.
The proof is installed in the main project; no checker, CFG gate, compiler option,
old source or frozen report is weakened or rewritten. The large native EH
continuations omitted by both the frozen index and decompiler are included.

`verify.py` recomputes the proof, native overlap audit, literal/runtime identities,
fixtures and installed whitelist. It rejects changed wire widths, wrong frame
counts, wrong handler identity, missing cleanup returns in each of four frames,
a truncated body, changed baseline bytes and retargeted native calls.

`LoaderChecks.dpr` executes synthetic owned graphs, memory streams, explicit
callbacks and offscreen VCL bitmap objects. It exercises nil stream, normal map
and saved-state loading, fast same-map reuse, missing map marker, legacy missing
identity, version parsing/default, unsupported header behavior, profile selection
and fallback, absent render buffer, cache loops, GUI progress and exception
cleanup. These are compiler fixtures, not engine execution, real file
interoperability or natural rendered frames. Assets, profile, mods and Steam
files are untouched.

Facades, hooks, synthetic VMTs and initialization are never installed. Only the
complete loader is installed and counted; all child serializers and native graph
objects remain explicit boundaries. See the [API and ownership guide](../../recovered/pascal-map-loader/README.md).

Reproduce from a configured checkout under an owned active claim:

```text
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-03/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-03/edit_demo.py --project .local/loader-edit-01
python tools/recovery.py ledger --check
```

Choose a fresh owned edit directory per demo; existing ones are preserved.
Final evidence: `proof.json`, `baseline.json`, `edit-demo.json`. Source/tool inputs
are pinned in `inputs-sha256.json`. DLL/DCU/MAP/EXE, compiler logs and intermediate
attempts stay local and are excluded from the commit.
