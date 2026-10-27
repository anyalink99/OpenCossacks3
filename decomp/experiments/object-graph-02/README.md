# Object graph stage 1, batch 02

Audit: 19 related candidates; accepted: 16 complete bodies / 2,116 Pascal bytes
(1,980 indexed + 136 independently bounded native handler/continuation bytes).
The accepted subset is one variation importer and 15 OSW tree/file/typed-property
operations. `selection.json` fixes the whitelist and explicitly records the three
unaccepted candidates. Their refusal list is historical audit context, not source
credit or a portable proof of unfinished attempts.

`build.py` compiles a separate carrier with the pinned toolchain and reuses the
previous frozen module without modifying it. `proof.json` archives full native and
compiler bytes, independent detailed MAP ownership, complete CFGs, instruction
sizes, address patches, native class/managed-field facts, named stock ABI spans,
retained boundaries and all acceptance results. The original byte linker, CFG,
constructor and finally checkers remain unchanged. Two already accepted Count
entries are reused and gain no new credit.

`verify.py` recompiles the 16 full bodies and runs 70 owned Delphi checks and 22
negative checks. Every accepted truncated body is rejected; wrong finally runtime,
frame count and return bounds are also rejected. Explicit source paths and final
evidence are pinned by `inputs-sha256.json`; compiler outputs and local research
are excluded. Source VMTs, native facades, callback implementations and identities
are not installed or counted as recovered bodies.

`baseline.json` records the exact main-project EXE. `edit-demo.json` records the
owned file-sharing edit, a one-byte EXE difference and revised fixture results.
The native lexer and converter semantics are supplied through explicit callbacks
in these tests; they are not claims about actual engine parsing or rendering.
See the [module guide](../../recovered/pascal-castle-import/README.md) for APIs,
ownership, native boundaries and guarded reproduction commands. `--freeze` is a
reviewed maintainer action for new evidence, not a verification shortcut.
