# Typing, Boolean results, try tails and the is operator, round 34

69 game routines (3,042 bytes), found by one discovery pass of the extended lifters over every
unaccepted single-chunk routine of the frozen index, run as a matrix of lifter variants (each
routine keeps the first source shape that proves). The lifters are `tools/d7_lifter`; their copies
here are the frozen generator inputs. New since [round 33](../game-template-bodies-33-20261123/README.md):
- One signature per called routine and field types taken from stored Single/Boolean values.
- A bare `ret` with nothing to restore is `Exit`; 0/1 results written through `al` make a Boolean
  function; a test leaving a loop is `if ... then Break`.
- `try`/`finally` routines whose entry stops at the finally block's `ret` are extended over their
  handler tail, decoded from the image. Twelve such routines that proved have their tail outside
  their fixed-index entry; they are left out until the build and the claim cover that tail.
- `X is T`: `T` is a class of the unit named `TC<native slot>` and derived from the view of `X`.
  The dpr keeps its VMT. `build.py` adds `vmt_bindings`: a compiled `mov r, [slot]` is bound to the
  native operand of the same instruction only when both slots lie in a code section, both hold
  their own address + 76 (the VMT self-pointer), and the compiled class's name is `TC<native slot>`.
  The report lists each pair with the native VMT header hash.
- Register-allocation search shapes: Self read through a local, and register-argument trimming
  on and off.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-34-20261123/verify.py

Source edits and runtime behavior are pending.
