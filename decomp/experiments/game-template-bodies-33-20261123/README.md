# Jump threading, short-circuit chains and callee arity, round 33

69 game routines (5,979 bytes, all indexed), found by one discovery pass of the extended lifters
over every unaccepted single-chunk routine of the frozen index. The lifters are `tools/d7_lifter`;
their copies here are the frozen generator inputs. New since
[round 32](../game-template-bodies-32-20261123/README.md):
- Jump threading: a jump the optimizer retargeted from the end of an inner block to the enclosing
  join (nested `if`, `if ... else` inside `then`) is lifted as the end of the inner block.
- Short-circuit chains (`if (I < 0) or (I >= List.Count)`) may have calls and register loads
  between the tests.
- A call result used more than once is a local variable, never a second call.
- Calls to one target share one result type, and a call passes only the register arguments that
  the native callee reads (`callee.py`).
- A function whose result is a byte field returns `Byte`.

`build.py` is [round 31](../game-template-bodies-31-20261123/README.md)'s (cell and float-constant
bindings) unchanged apart from names. Every body is compiled fresh and proved by the strict
`prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-33-20261123/verify.py

Source edits and runtime behavior are pending.
