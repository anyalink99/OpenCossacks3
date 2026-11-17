# Deferred TX64 argument-resolution probe

**Zero accepted bodies or bytes.** This experiment is not installed in the
recovered project or accepted ledger.

Native `0052E454` walks commands backwards and each pair of 25-byte arguments.
Inspected paths resolve symbol values, arithmetic fixups, program frame/argument
sizes and stack offsets with symbol flags/type checks. These are static findings.

An initial Pascal hardcast failed compilation and became an explicit borrowed
pointer view. The first byte probe produced 371 versus native 368 bytes. One
targeted correction to the established global immediate-setter ABI reached 368
bytes but still failed `non_address_bytes_differ`; pointer/counter allocation
differs. No further probe without new facts; no register-order search.

`drafts/` holds the final rejected source/DPR. `deferred.json` pins their hashes
and records final compiled/native bytes and disassembly. DLL/MAP/log archives
remain in `.local/tx64-resolver-20261117/`. `build.py` reproduces a rejected
probe under a shared claim and is not an acceptance verifier. Source-edit,
runtime and source equivalence remain pending. The original resolver remains
native. No library-origin search was repeated.
