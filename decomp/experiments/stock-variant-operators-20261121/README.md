# Delphi Variant Operations

Typed public entry points retain private handlers of standard `Variants.pas` in a fresh Delphi DLL. Editable `C3StockVariants.pas` matches the pinned Delphi 7 source with only the unit name changed. Verification binds declarations to MAP lines and checks full graphs and bytes after address resolution. Overloaded functions use independently accepted bodies; `Double` conversion uses the proven call from `VarToDoubleAny`, and `VarNeg` uses loading the matching symbol from `OleAut32`.

The maintained source covers `Variant` copying, type checks, unary negation, and conversions. Data and interface reference ownership stays with the `Variant` runtime. On intentional edits, `verify.py` reports the first mismatch between strict build and baseline. Full EXE and modified-behavior checks await a separate checkpoint.
