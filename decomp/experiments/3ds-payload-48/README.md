# 3DS payloads, batch48

Production API and ownership: [pascal-3ds-payload](../../recovered/pascal-3ds-payload/README.md).
Two complete bodies (`0054C79C`, `00547C2C`) cover 9,033 bytes: 8,635 indexed
and 398 outside the fixed index. Only these bodies receive new source credit.
The parent support sources are reused unchanged, not counted again.

`build.py` compiles the real Pascal with the pinned D7 carrier, independently
bounds native/index/MAP ranges and proves every reachable instruction, inline
table cell, relocation and finally continuation. The release helper uses the
unchanged `d7_case_link` checker. The decoder uses the separate
`d7_case_copy_link` profile: the existing strict batch19 case/finally envelope
plus only canonical `A5` and `F3 A5` copies. Address-normalized prologue, stack
zero initialization and GC cleanup bytes remain pinned during source edits.
No old checker or frozen proof is modified.

`compatibility.py` audits AST equivalence of the new backend's old dispatch,
build and main paths, and the old strict case checker except its explicit
copy additions and pinned envelope path. Negative controls reject weakened
guards and changes to legacy paths. The compiler function is the same object.
`contracts.py` verifies the 64-byte reader view and inherited managed field,
248-byte zeroed frame, two scalar strings and the 15-string array cleanup.
The original raw release calls only the memory service, without managed
finalization. `verify.py` adds corrupted-evidence and optimized-Python refusal
tests to 3,582 owned CPU assertions.

`edit_demo.py` compiles baseline and revised full EXEs. An actual box-map loop
bound changes one immediate byte from six to five; revised fixtures check the
five names and resulting stream position. No game process is started.

The versioned CLI dispatch makes old frozen verifiers incompatible with the
new manifest. `archive.py` therefore materializes the exact batch47 commit
`b006cfd2ba396e0118cadf86a5710b352dd87c50`, verifies preservation of all its
inputs and layers, and executes every old standalone ledger verifier freshly
in that historical project. Its original validation DAG checks older frozen
obligations. No historical source, `__file__`, expected hash or checker is
patched. A fresh local Git metadata directory supplies read-only access to
historical objects; shared refs are not changed. Old report routes use this
archive, while current full-EXE, source proof and source edit tests run against
the new project separately. Previous run results are not reused.

The remaining OSW3DS importer/conversion, native services, natural assets and
rendering are outside this increment. This is not completion of all3DS import.
