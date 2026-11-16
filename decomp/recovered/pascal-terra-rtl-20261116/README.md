# Delphi System UTF-8 conversion

Three original Delphi 7 Pascal bodies implement UTF8Encode, UTF8Decode and AnsiToUtf8. Managed strings retain Delphi reference counting; inputs are borrowed. Native string management and Unicode conversion routines remain runtime boundaries; moving these requires separately proving their ownership and ABI. This does not claim standalone RTL ownership. Exact source editing and runtime checks are pending.

Reproduce proof with `python tools/recovery.py run --claim CLAIM -- python decomp/experiments/terra-rtl-20261116/verify.py`. Edit the Pascal unit, build the complete EXE with `python decomp/decomp.py mixed build --project recovered`, then exercise conversion with owned inputs; this edit and runtime path has not been demonstrated.
