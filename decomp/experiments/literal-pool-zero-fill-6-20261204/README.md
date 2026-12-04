# Literal-pool tail fill, batch 6: pool-end literal owned in pieces (rule v3, owner question Q-EXECD-1)

Same emitter, rule.py (v2 on the SHA-pinned v1), witness and storage adapter as literal-pool-zero-fill-5-20261204
(chunk prefix `literal_pool_fill_6_31/`). New: [literal.py](literal.py) and the discovery/inventory change of rule v3.

Delphi 7 emits a routine, its literal pool, then zero bytes up to the next four-byte procedure start (witness.py).
Versions 1/2 took the declared preceding literal [prev, gap) from the single owned item ending at the gap. The last
AnsiString literal of 56 pools is owned as several items by different accepted families (refcount `FF FF FF FF`,
length, payload such as `DirectLiterals[n].payload`, NUL terminator), so the item ending at the gap is only the
terminator and the reader's patch (to the payload) lies outside it. Version 3 declares prev = the start of the whole
literal object: the native bytes before the gap must be exactly one Delphi AnsiString literal (refcount -1, length L,
L non-NUL bytes, NUL; the decomposition is unique), the routine immediately before the gap must read it at the payload
start prev + 8 through a link-proof patch admitted by rule.py (round-DLL distance or pinned-symbol binding), and
`verify.py --inventory` requires every byte of [prev, gap) to be source-owned with an owned item starting at prev.
rule.py itself is unchanged (it already checks the patch target inside the declared [prev, gap)).

Base: main 082211925 (guarded inventory v6 5,605,743, INTEG10 inv-m10). `discover.py INV`:
`{"gaps": 56, "bytes": 126, "native_mismatch": 0, "readers": 56}`; tests.py 13 OK (literal structure incl. negatives,
inventory check with split/single/unowned/no-boundary/non-literal cases).

Proved in the scratch clone C:/Temp/w13-EXECD (wave 13 EXECD, no claim) after linker-alignment-fill-typed-7-20261204
(two chunks are shared, install typed-7 first): discover --check, tests, verify.py --install, verify.py and the project
manifest check passed. Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
