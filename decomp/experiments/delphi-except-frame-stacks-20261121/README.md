# Delphi exception frame stacks

Eight editable VCL methods cover 2,379 exact bytes, including 883 outside the
historical index. The graph follows the live SEH frame stack through the
alternate early exits and records the frame selected by each unlink. The
ordinary and exceptional finally paths have distinct continuations. The
profile recognizes the exact Delphi string-copy encodings with implicit
segments and checks any guarded dispatch table independently.

The earlier exception and switch installers retain their proof profiles.
`verify.py` performs fresh Pascal, MAP, ownership, ABI, relocation and replay
checks. `check_installation.py decomp/game/cossacks.exe` restores 55 fixed slots
from the three graph profiles in memory. The source-edit and runtime stages
remain pending.

`Graphics.CopyBitmap` reaches the outer continuation with different abstract
frame stacks under this verifier. Its address-normalized bytes alone are
insufficient to install it. `TBitmap.ReadDIB` and
`TApplication.WndProc` still differ in their complete graph shapes with this
Delphi source scope.
