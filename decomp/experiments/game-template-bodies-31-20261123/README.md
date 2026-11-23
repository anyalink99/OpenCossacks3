# Frames, floating point and esp locals, round 31

193 game routines (11,986 bytes, all indexed), found by discovery passes of the extended
lifters over every unaccepted single-chunk routine of the frozen index. The lifters are
`tools/d7_lifter`; their copies here are the frozen generator inputs. New since
[round 30](../game-template-bodies-30-20261123/README.md):
- `gen_frame.py`: routines with a stack frame and no `try`, with stack locals, parameters
  homed into slots, `Result` in a slot, and address-taken slots as byte arrays.
- `fpu.py`: Single/Double expressions on the x87 stack, Single/Double/Extended arguments, float
  comparisons and Single results.
- esp locals of frameless routines, inline epilogues as `Exit`, record-pointer views, class
  references as values, and `if A or B` conditions.

`build.py` adds one binding to those of round 30. A compiled x87 memory operand is bound to the
native operand of the same instruction (same mnemonic and width) only when both addresses lie in
an executable section and hold identical bytes: the floating-point constants that Delphi emits
after a routine. The report lists every float binding with its bytes' hash. Every body is
compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-31-20261123/verify.py

Source edits and runtime behavior are pending.
