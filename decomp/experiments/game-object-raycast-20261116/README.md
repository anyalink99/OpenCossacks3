# Exact raycast and clipping proof

Five target VAs and eight retained native boundaries were identified from the
pinned disassembly and independent index. `build.py` compiles the source with
the pinned Delphi toolchain, checks MAP symbols and borrowed extents, then
proves complete native CFG, relocation bindings and exact replay. `verify.py`
checks interval ownership and the installed mixed-project layer.

Five callbacks match and contribute 450 unique indexed bytes. The nearby
root-handle callback at 006509C0 was excluded because it passes an EBP static
link to a nested function and needs separate ABI evidence. Native object
ownership, clip-world lookup and raycast callbacks remain. Edited behavior and
the aggregate full EXE are pending.
