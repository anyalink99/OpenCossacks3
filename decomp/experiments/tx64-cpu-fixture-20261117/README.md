# TX64 widths and record-clear CPU fixture

This standalone console experiment exercises six already accepted source bodies:
ScalarWidth, WidthBytes, ClampScale, ClearModRM, ClearSIB and ClearScalar. It adds
zero source bytes and does not call the game, native boundary stubs, packers or
original objects. All records are local fixture values. No game assets or window
thread are needed by this console program.

`run.py` copies the pinned current Pascal units into a fresh owned `.local/`
directory and compiles with the existing authenticated Delphi7 carrier profile.
Before execution, all six bodies must pass the unchanged complete native CFG /
relocation checker (the dense-switch checker for WidthBytes), native bytes from
their frozen proofs and exact MAP span checks. It records the child PID, complete
source snapshot, compiler/library identities, EXE hash and output, then rechecks
inputs and EXE after the owned process exits. A timeout kills only that child.

The 1084 checks cover signed boundary values, unsigned boundary values including
negative Integers, the masked width enum over -256..255, scale rejection and
canaries on both sides of each packed record. The unsigned branch intentionally
returns width2 for negative inputs: its first comparison casts to Cardinal, while
the later <=65535 comparison uses signed Integer. No correction is introduced.

Run using the configured interpreter and an active guard claim:
`python run.py`. A successful report lives in the owned `.local/tx64-cpu-*/`
directory; a frozen copy may be retained here after inspection.

This fixture does not establish engine runtime, natural-game behavior or the
source-edit → modified full EXE → behavior path. Those remain pending. Its result
applies only to the six named unmodified source bodies.
