# Game routines from shape templates, round 8: routines with relocations

201 routines (4,845 bytes, all indexed) that reference absolute addresses, which every
earlier round excluded. Candidates: unowned single-chunk 6–96 byte routines with
relocations, outside the stock RTL/VCL units and outside other contributors' claims.

| Shape | Source form |
|---|---|
| 115 string getters | `Result := 'Procedural Noise'` and similar: the literal text read from the EXE, written in the source |
| global object release | `if G <> nil then begin G.Free; G := nil end` |
| object creation through a class reference | `Result := TItem.Create; Add(Result)` on Self or a field |
| collection constructors | `inherited Create(TItemClass)` with the parent constructor bound to its native address |
| global string and string-table reads | `Result := G`, `Result := Table[V]`, `Result := PTable^[V]` |

**Globals and class references.** A native global is written as a unit variable named
`dep_<VA>`, typed as the code uses it. Its compiled address is bound to the native cell,
the same way `dep_<VA>` routines stand for native call targets. A class reference is a
`class of` variable at the native class-reference cell (VMT−76). These are declared
boundaries: no credit, not installed.

**String literals.** The source contains the literal itself. `build.py` binds the compiled
literal operand to the native literal at the same instruction field. It does so only after
checking that both literal records (refcount −1, length, characters and terminator) are
byte-identical; the bindings are listed in `proof.json` (`literal_bindings`). The literal
records stay owned where they were; installing a routine does not credit its literal's bytes.

`generator.py` writes the variants; `drive10.py` runs them over the pool and keeps the
first that proves. Every body is compiled fresh and proved by the strict `prove_body` and
exact replay.

Not covered: 25 calls through a procedural variable reached via a pointer
(`mov eax,[G]; cmp [eax],0; ...; mov eax,[G]; call [eax]`). The compiler caches the
pointer in a register; the original re-reads it.

    python decomp/experiments/game-template-bodies-8-20261123/verify.py

Source edits and runtime behavior are pending.
