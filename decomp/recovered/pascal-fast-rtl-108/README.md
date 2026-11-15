# Original RTL math/string source increment108

Six complete Pascal bodies /544 indexed bytes from official Delphi7 Math and
StrUtils: MinIntValue, PosEx, Ceil, Floor, Power and the retained SameValue
overload. Original Pascal files and copyright headers remain byte-identical;
TypInfo is retained by the calibration probe but earns no source credit.

The original interfaces document open-array, string and Extended inputs.
Input arrays/strings are borrowed; no new global storage, VMT or unit initializer
is installed. Original compiler floating-point helpers and Math.IntPower remain
explicit native boundaries. ASM dependency bodies are proved with zero credit.

Recheck from repository root under a current claim:
`python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-rtl-108/verify.py`.
The normal mixed build compiles this layer and replays its pinned native links.
No source-edit, runtime floating-point edge-case fixture or full-image build was
run for this increment; the parent aggregates full-image checks. Wider arithmetic
edits require new ABI/layout proofs. The entire RTL remains an unfinished module.
