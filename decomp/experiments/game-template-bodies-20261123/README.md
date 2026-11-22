# Game routines from shape templates

212 small game routines (4,299 bytes, all indexed) in units such as `XGameObject`,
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
| bounds-checked item getter | method returning a class: `if (I > -1) and (I < FCount) then Result := TObject(Get(I))` |
| list getter via `Count`/`Get` | the same, with `Count` a static method of the view |
| `Result := Method` | method returning a class through a static method |
| `M2(M1(B))` | static methods of the view |
| constructor | `inherited Create`, optionally clearing one field; D7 constructor frame bounds |

The original used record or class field access, not pointer arithmetic (which compiles to
`add eax,N`). Methods that keep Self and the index in `ebx`/`esi` only reproduce when the
result is a class type and the callee is a static method of the same class.
Names, prototypes and field types are hypotheses that reproduce the code, not original
declarations. Calls into unrecovered code are 207 declared boundaries (`dep_<VA>` routines and methods,
parent constructors); they get
no credit and are not installed. Class and record views are borrowed: never allocate or
free through them.

Not covered yet: the two-field guard (17 routines) re-reads its fields where every tried
source form reuses the loaded value.

    python decomp/experiments/game-template-bodies-20261123/verify.py

Source edits and runtime behavior are pending.
