# Game routines from shape templates

134 small game routines (1,668 bytes, all indexed) in units such as `XGameObject`,
`XBehaviours`, `XPlayer`, `XGui` and `XSound`. They were selected from unowned
single-chunk index entries of 8-96 bytes without relocations, indirect jumps or FPU
code (`candidates.py`), grouped by instruction shape, and written as Pascal by
`generator.py`. A template only writes the source; every body is compiled fresh and
proved by the strict `prove_body` and exact replay in `build.py`.

| Shape | Source form |
|---|---|
| load field, call | `dep_<VA>(PR(A)^.F)` over a padded record view |
| address of field, call | `dep_<VA>(A, @PR(A)^.F)` |
| chained field store | `PR(PR(A)^.F)^.F := V` |
| nil-checked call | method of a borrowed class view: `if FItem <> nil then ...` |
| string field getter | `Result := ...F` (calls `System.@LStrAsg`, bound by its unique IDR name) |

The original used record or class field access, not pointer arithmetic (which compiles to
`add eax,N`), and kept Self in a register for nil-checked calls, so those are methods.
Names, prototypes and field types are hypotheses that reproduce the code, not original
declarations. Calls into unrecovered code are 104 declared `dep_<VA>` boundaries; they get
no credit and are not installed. Class and record views are borrowed: never allocate or
free through them.

Not covered yet: the bounds-checked item getter (22 routines) and the two-field guard
(17) compile to a different register allocation from these templates.

    python decomp/experiments/game-template-bodies-20261123/verify.py

Source edits and runtime behavior are pending.
