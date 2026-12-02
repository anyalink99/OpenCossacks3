# Literal pools of the System source layer from its fresh compile

[compiled-literal-pools-20261201](../compiled-literal-pools-20261201/README.md) (batch 2's discover.py, physical.py
and verify.py) for the one installed reader layer family that its plan cannot compile: the editable System unit
`pascal-system-source` (profile `d7-system-unit-source-v1`). Batch 1 listed its pool at 0x405257 under "Literals of
readers ... whose layer is not compilable by the plan".

Differences, all in [system.py](system.py) and two call sites:

* **Layers**: the installed `recovered_pascal` layers with profile `d7-system-unit-source-v1`, keyed by
  compiled-typeinfo-tails' `layer_key` (equal settings form one key).
* **Fresh compile**: the layer's own accepted producer `decomp/toolchain/c3/d7_system_compile.py`
  (`compile_pascal`, the producer the build route uses for this profile) in a new workspace; the pinned sources are
  copied, compiler/support files/DCUs are hash-checked in place by the producer. Accepted only when every installed
  body of the layer with a pinned link-proof identity (`compiled_va`, `compiled_sha256`) is reproduced, the identity
  compiled-typeinfo-tails-v2-20261201's layout.compile_layer requires.
* Chunk prefix `compiled_system_literal_pools_31/`, module/spec names.

Reads, pieces, values, anchors, emission and checks are unchanged: a piece is the unowned run inside one opaque
read cut at the width-less read targets of installed bodies, its value is the compiled bytes at the same distance
from the compiled target, selected only when equal to the native bytes.

## What it owns

See INTEGRATION.md: the literal pool of WriteErrorMessage (0x4051D8), 13 B at 0x405257: one byte of fill after the
routine, the AnsiString `#13#10` (refcount -1, length 2, CR LF, NUL; read by address at 0x405260) and its two zero
bytes up to `_Halt0` (0x405264).

Source-edit and runtime stages are pending; full-EXE checkpoint pending.
