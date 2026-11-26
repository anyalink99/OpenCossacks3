# Static AnsiString objects from installed Pascal expressions, third batch

Third batch of [installed-ansi-literals-20261124](../installed-ansi-literals-20261124/README.md) with the same rules:
704 more Delphi 7 string objects in 39 fixed-address chunks, **14,538 physical bytes**, each object complete (reference
count -1, length, characters, trailing zero). Every object is read by an installed Pascal body of template rounds 82-95
(published 2026-11-26) and was still opaque after the upstream string-storage routes. Each binding in
[cases.json](cases.json) is the round's frozen compiled/native literal pair with the record hash, or an immortal-string
receipt; the verifier re-reads the installed unit, finds the Pascal expression with the same record hash, and checks the
consuming body, its relocation patch, the ledger, the opaque input of its chunk and the bytes of the original EXE.

[physical.py](physical.py) is the first batch's adapter with a new module name and chunk marker
(`installed_ansi_literal3_proof`); the inventory composes it outermost. [verify.py](verify.py) builds only the affected
chunks through the production mixed entry point with every new object poisoned in the opaque input (fields of other
routes that need installed Pascal neighbours are dropped from the staged copies only) and requires the same EXE, then
requires a one-character source change to fail the baseline guard. [select.py](select.py) reproduces `cases.json` from a
fresh physical inventory of the tree before installation. The full mixed EXE stays byte-identical. Source edits and runtime
behaviour are pending.
