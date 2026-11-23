# Game routines from shape templates, round 2

155 more small game routines (3,741 bytes, all indexed) in units such as `XGameObject`,
`XBehaviours`, `XSound`, `XPlayer`, `XGui`, `XCover` and `XDScriptSteamAPP`. They come
from the same candidate list as the first round
([game-template-bodies-20261123](../game-template-bodies-20261123/README.md)):
unowned single-chunk index entries of 8-96 bytes without relocations. `generator.py`
writes each shape in up to five source variants; the first variant that proves is kept.
A template only writes the source; every body is compiled fresh and proved by the strict
`prove_body` and exact replay in `build.py`.

| Shape | Source form |
|---|---|
| `Result := Static(B)` keeping Self and B in `ebx`/`esi` | method returning `TObject(...)` of a static method |
| `Result := FList.Method(B)` | the same through a field of a second borrowed view |
| nil-checked field chain getter | `if FX <> nil then Result := FX.FY else Result := nil` (field load reused) |
| nil-checked call keeping a parameter in `edx` | `if FX <> nil then FX.M(B)` (temporary in `ecx`) |
| `Single` parameters | passed on the stack: field setters, forwarders, `ret 4/8` |
| `stdcall` wrappers | forwarders, nil-checked calls, `and` masks, call chains |
| list membership | `if FL.IndexOf(P) = -1 then FL.Add(P)`, `Result := IndexOf(P) >= 0` as `if/then True/False` |
| global getter guard | `if Get <> nil then Get.M(V)` / `Get.F := V` |
| string getters | `Result := FX.FS` / `''` over `System.@LStrAsg`/`@LStrClr` |
| flag-selected field | `if FB then FX.FY ... else FZ ...` as a method (Self stays in `eax`) |
| sequences | `A; B`, `FB := V; A; B`, `B(A)`, `FX.A; FX.F := Self`, `Static(P).Free` |

Observations that changed the source form: a value loaded once and tested is a field of a
class view (`FX`), not a local, or the compiler picks another register; `Single`
arguments are pushed directly (`push [ebp+8]`) while a `Pointer` argument goes through
`eax`; `Result := X >= 0` compiles to `setge`, the original used two branches.

Names, prototypes and field types are hypotheses that reproduce the code, not original
declarations. Calls into unrecovered code are 158 declared boundaries (`dep_<VA>` routines
and methods); they get no credit and are not installed. Class and record views are
borrowed: never allocate or free through them.

    python decomp/experiments/game-template-bodies-2-20261123/verify.py

Source edits and runtime behavior are pending.
