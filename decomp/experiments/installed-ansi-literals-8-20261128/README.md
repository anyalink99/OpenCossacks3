# Delphi static AnsiString objects (batch 8)

32 objects occupy 763 previously unowned bytes: the literals read by the template-round bodies installed late on 2026-11-27 (rounds 162-165). Selection, verifier and production string emitter are those of batch 4; this batch tags its chunk rows `compiled_pascal_string_storage_28b`. The verifier matches each source literal to an accepted Pascal operand and its compiled and linked values, poisons every selected destination byte, and rebuilds the owning chunk through the production string emitter. Run verify.py on the installed manifest.
Run compile_literals.py for a fresh Delphi 7 compilation of the 32 distinct source expressions.
