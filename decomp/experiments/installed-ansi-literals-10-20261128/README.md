# Delphi static AnsiString objects (batch 10)

56 objects occupy 967 previously unowned bytes: the literals read by the template-round bodies installed on 2026-11-28 (rounds 169-176). Selection, verifier and production string emitter are those of batch 4; this batch tags its chunk rows `compiled_pascal_string_storage_28d`. The verifier matches each source literal to an accepted Pascal operand and its compiled and linked values, poisons every selected destination byte, and rebuilds the owning chunk through the production string emitter. Run verify.py on the installed manifest.
Run compile_literals.py for a fresh Delphi 7 compilation of the 56 distinct source expressions.
