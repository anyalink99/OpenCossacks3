# Group contact queries, batch73

This increment resolves the saved XGroup query compiler mismatch, proves the
connected cached-contact family, and installs it in the main recovered project.
The native owner identity is TXGroup; ownership stays native. See the
[API, layouts, supported edit and boundaries](../../recovered/pascal-group-contacts-73/README.md).

`api.json` selects 23 new full bodies / 1,479 unique indexed and owned bytes.
`reused.json` selects the existing 47-byte friend-handle body for a fresh zero-credit
alias proof. Only the 23 new bodies are installed. All native input bounds,
reachable compiled CFGs, MAP symbols and address relocations are checked with
the existing strict checker. There are no SEH frames in these bodies; unexpected
FS registration is refused. Historical checkers and frozen evidence are unchanged.

`verify.py` runs fresh proofs, the independent finite-buffer source oracle and
negative cases for truncated bodies, opcodes, MAP cuts, wrong bindings, literal
payloads/relocations, foreign ownership, unexpected FS and Python optimization.
Its dedicated negative freshly compiles nested-if instead of the combined `and`
predicate: the complete 86-byte function must fail with non_address_bytes_differ.

`edit_demo.py` proves Pascal -> complete baseline/edited EXE -> behavior. It changes
the friend-distance fallback and checks exactly three changed EXE bytes. Both owned
relocated complete images run the actual installed contact functions. The fixture
has no entry patches, mocks or service models; Boolean results use AL, integer
results EAX, distances x87, with selector stack/FS/nonvolatile checks.
Reports are frozen once as `proof.json`, `inputs-sha256.json` and `edit-demo.json`.

The source and mapped oracles cover both table sides, empty/full bounded tables,
upper-bound defaults, cached indices, equal-distance tie ordering, inclusive limits,
low-byte quarter filtering and unchanged guard/data buffers. They exclude invalid
pointers, negative indices, inconsistent lane counts, nonfinite floating values,
native table production/geometry, allocation/free, concurrent mutation and the game.
The pure cached family is complete within those boundaries. Larger XGroup contact
producers, geometry and attack predicates need a separate representative pilot;
their volume is not counted here.
