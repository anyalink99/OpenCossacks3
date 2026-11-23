# Constructors from a statement lifter, round 12

106 game and OSW constructors (8,976 bytes, all indexed, 39-256 bytes each). Delphi 7
constructors share one frame: `ClassCreate`, a statement sequence on Self, then
`AfterConstruction`. `generator.py` reads that frame and turns the statements into Pascal:

| Machine code on Self | Pascal |
|---|---|
| `xor edx,edx; mov eax,Self; call P` | `inherited Create;` (parent constructor bound to its native address) |
| `mov ecx,[class cell]; xor edx,edx; ...; call P` | `inherited Create(dep_<VA>)` (collection item class) |
| `mov ecx,A; ...` | `inherited Create(A);` for constructors with a parameter |
| `mov dword ptr [Self+N], imm` | `FN := imm;` (`Single` literal when the oracle or the value says so) |
| `mov byte/word ptr [Self+N], imm` | `FN := imm;` |
| `xor eax,eax; mov [Self+N],eax` | `FN := 0;` |
| `mov dl,1; mov eax,[class cell]; call C; mov [Self+N],eax` | `FN := TItem.Create;` / `TItem.Create(nil)` / `TItem.Create(Self)` |
| `lea eax,[Self+N]; mov edx,literal; call @LStrAsg` | `FN := 'text';` |
| `lea eax,[Self+N]; call @LStrClr` | `FN := '';` |
| `mov eax,Self; call M` | `M;` (static method) |

Field types come from the class-layout oracle when the class has RTTI; otherwise
from the store width. Field names are placeholders (`F<offset>`). Parent constructors,
child classes and their constructors are declared boundaries; class-reference cells and
literals are bound as in [round 8](../game-template-bodies-8-20261123/README.md). Every body
is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-12-20261123/verify.py

Source edits and runtime behavior are pending.
