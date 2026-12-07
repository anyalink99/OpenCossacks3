# Class-witness route scripts with result-preserving speedups (PERF15, wave 14)

`run_cached.py ROUTE SCRIPT [arguments]` runs a class-witness route's own `discover.py`, `tests.py` or `verify.py`
unchanged (as `__main__`, its own arguments), after three bindings in the route's `witness` and `evidence` modules:

1. `witness.Image.typeinfo_cells` memoised by content (image bytes and relocation set compared in full; a fresh copy
   per call).
2. `re.findall` of `evidence` memoised for texts of 1 MiB or more (the IDR map): key = pattern, flags and the text
   itself (identity, else full comparison); a new list per call.
3. A content-addressed DCC32 cache for `witness.compile_group` (`.local/class-witness-compile-cache/`): key = every
   file of the compiler directory and the library search directories, the normalised command line, and the name and
   bytes of every work and unit file; successful compiles only (a failing compile always runs fresh); a hit re-checks
   the entry's key and its outputs' SHA-256 and is otherwise refused and recompiled. `C3_WITNESS_CACHE=off` disables
   it, `=read-only` stores nothing.

Usage, e.g. INTEG15's precheck of a witness route:

    python decomp/experiments/class-witness-compile-cache-20261208/run_cached.py decomp/experiments/class-metadata-witness-45-20261207 discover.py --inventory INV --check --workers 2
    python decomp/experiments/class-witness-compile-cache-20261208/run_cached.py decomp/experiments/class-metadata-witness-45-20261207 tests.py

## Profile (route 45, 1 process, outside slots, 2026-12-08, inventory C:/Temp/integ15/inv-pack-1)

* `discover.py --check --workers 1`: 197 s in total. compile_group took 81 s (383 DCC32 compiles: DCC32 26 s,
  check_provenance 41 s), declared_fields 72 s and candidate_groups 21 s. The "40 minutes" is not discover itself:
  INTEG15's witness precheck runs discover and tests.py (w36-pre: 856 s), and the clone-side run waited for a slot.
* `tests.py`: 1,356 s. Each negative test reruns `evidence.declared_fields`, which is 169 s per pass without
  `typeinfo_cells_cache`: `typeinfo_cells` was called 1,784 times (164 s). With the cache set the pass takes 46 s, of
  which 34 s are 2,470 `re.findall` scans of the same IDR map.

## Equivalence

* `test_cache.py` (26 tests, a few real DCC32 runs). It covers:
  * DCC32 determinism: identical DLL bytes for equal inputs. The MAP and stdout differ only in the random temp file
    names of "Bound resource files" and in the timing figure, and `witness.Image` reads neither.
  * Hits that equal fresh compiles.
  * Negatives: a changed unit or dpr, a tampered output, an entry under another key, a failing compile (never
    stored), a changed image or relocation set, and an edited text of the same length.
  * Mutation isolation and the bypass paths.
* Full scale on route 45 (clone `C:/Temp/w14-META15W`, base main 2ce57f068):

| run | plain | run_cached |
|---|---|---|
| `tests.py` | 1,356 s (contended machine), 176/176 | 996 s (memo 1 + 3), then 445 s (all three); 176/176, every result line identical |
| `discover.py --check --workers 1` | 114 s | cold 141 s (364 compiles stored), warm 92 s / 111 s (380 hits); stdout identical, --check passed (selection, groups, bindings, targets and witness dprs byte-identical) |

## Not changed

Route files, proofs, checkers and the frozen inputs are untouched. The cache lives outside the tree and is never
committed. Remaining time in `tests.py` and discover is the route's own per-class work (sibling_units,
detached_class_units, compare), left as is.
