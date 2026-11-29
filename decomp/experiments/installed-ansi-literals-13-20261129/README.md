# Delphi static AnsiString objects (batch 13)

10 objects occupy 216 previously unowned bytes: the literals read by installed template-round bodies that were still opaque after the literal and alignment batches of 2026-11-29. Selection, verifier and production string emitter are those of batch 4; this batch tags its chunk rows `compiled_pascal_string_storage_29a`. The verifier matches each source literal to an accepted Pascal operand and its compiled and linked values, poisons every selected destination byte, and rebuilds the owning chunk through the production string emitter. Run verify.py on the installed manifest.
Run compile_literals.py for a fresh Delphi 7 compilation of the 10 distinct source expressions.
