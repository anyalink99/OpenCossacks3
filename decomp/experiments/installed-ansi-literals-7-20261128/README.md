# Delphi static AnsiString objects (batch 7)

69 objects occupy 1,410 previously unowned bytes: the literals read by the template-round bodies installed late on 2026-11-27 (rounds 158-160). Selection, verifier and production string emitter are those of batch 4; this batch tags its chunk rows `compiled_pascal_string_storage_28`. The verifier matches each source literal to an accepted Pascal operand and its compiled and linked values, poisons every selected destination byte, and rebuilds the owning chunk through the production string emitter. Run verify.py on the installed manifest.
Run compile_literals.py for a fresh Delphi 7 compilation of the 68 distinct source expressions.
