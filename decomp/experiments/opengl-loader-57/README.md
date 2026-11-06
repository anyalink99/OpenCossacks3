# OpenGL loader57: full Pascal/CFG proof

117 new bodies /30,091 full /28,891 indexed /1,200 outside-index bytes.
The candidate pool was159 indexed entries /34,384 bytes; that pool is not coverage.
This delivery is the coherent30KB GL loader/coordinate/context-helper increment.

`build.py` freshly compiles the actual production sources. Named globals/imports,
original class layouts, complete CFG/SEH, decoded relocations and byte equality
are mandatory. `named_loader_bounds.py` is a separate exact grammar for the large
1,116-lookup loader: every export name including NUL, named callee, destination
slot, exact single forward fallback, ordered tail calls and final RET is checked.
It does not alter or raise limits in old graph/SEH parsers. Where a MAP upper bound
contains a string pool, the unchanged finally parser receives a narrower bound.

`verify.py` checks full body replay, original indexed callback-store/VMT ownership
for unindexed entries, no overlap/double credit, class widths/managed layouts and
installed virtual slots. Negative cases corrupt opcodes, size, bindings, class/
VMT slots, export literals/NUL/relocations, fallback grammar and call order.
All three executable proof scripts reject Python -O. Frozen historical evidence
and original build/checker code remain unchanged.

`GLChecks.dpr` runs6,938 owned CPU callback checks. `edit_demo.py` independently
rebuilds the complete baseline and performs an actual renderer-digit Pascal edit;
exactly one CMP immediate changes and revised fixtures pass. Two mandatory fresh
ledger obligations cover `proof.json` and `edit-demo.json` independently.

Production API, ownership and explicit retained native/GPU limits:
[pascal-opengl](../../recovered/pascal-opengl/README.md).
No game, Steam or real GPU process is executed by these checks. Compiled binaries,
compiler logs and temporary carriers are ignored local artifacts, not Git inputs.
