# Typed views and object comparisons from the lifter, round 21

84 game and OSW routines (6,827 bytes, all indexed), lifted by the branch-aware lifter
(`gen_br.py`), the try/finally lifter (`generator.py`) and the constructor lifter
(`gen_ctor2.py`) of earlier rounds. This round changes how the emitter (`gen_meth.py`) types
the Pascal it writes; most of these bodies lifted before but did not compile or did not match.

- Object comparisons are written without casts. `Pointer(A) = Pointer(T)` makes Delphi 7 copy
  both operands into fresh registers (`mov edx, eax; mov edi, esi; cmp edx, edi`). Both
  operands now get one shared class view, so `T = A` compiles to a single `cmp`. Delphi puts
  the right operand of `=` first in the `cmp`, so the lifted operands are mirrored.
  A value compared with an object is itself an object; that also types the field it came from.
- The body is rendered twice. Field types settled late (a field first read as `Integer`, later
  assigned a constructor result) are known to every statement in the second pass, so stores
  get `nil` or a class cast, comparisons get `nil`, and locals are declared with the type of the
  field they hold.
- A call result used as an object returns that class; a call result passed on is `Integer`.
  Globals used as objects are declared with their class view. Stub functions returning a class
  return `nil`.
- A call whose result is used is counted once when finding values used several times, so no
  local is introduced for a single use.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-21-20261123/verify.py

Source edits and runtime behavior are pending.
