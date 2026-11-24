# Template round 57: comparison results and stack arguments of later calls

48 bodies (4,468 bytes; 40 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 56's unchanged apart from names.

New lifted shapes:

- a comparison whose flags are stored with `setCC` is a Boolean expression (`B := (X <> 0)`), and a
  function returning such values is a Boolean function;
- arguments pushed before a call that pops nothing (a plain `ret`) belong to the later call whose
  register argument that call computes (`P(Obj.GetX, 2, 1, 1)` with the 4th argument on the stack);
- a byte value stored into a Boolean field, a byte global or a call result compared with a Boolean,
  and a truth value stored into a byte variable are cast (no code);
- an 8-byte field read by the FPU as a qword is a Double, and a global assigned to a string is an
  AnsiString; a call result read with `movzx` after the call is a Word function.

    python decomp/experiments/game-template-bodies-57-20261123/verify.py

Source edits and runtime behavior are pending.
