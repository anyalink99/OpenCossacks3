# Static AnsiString objects from installed Pascal expressions, second batch

Second batch of [installed-ansi-literals-20261124](../installed-ansi-literals-20261124/README.md), with the same
rules. The mixed build now generates 2,710 more Delphi 7 string objects in 51 fixed-address chunks:
**57,503 physical bytes**, each object complete (reference count -1, length, characters, trailing zero).
Every object is read by an installed Pascal body accepted after the first batch, mostly the template rounds
of 2026-11-23 to 2026-11-26. Every binding in [cases.json](cases.json) is a `compiled_binding`
(the round's frozen `literal_bindings` pair of compiled and native address and the record hash) or an
`immortal` receipt. The verifier re-reads the installed unit, finds the Pascal expression with the same
record hash, and checks the consuming body, its relocation patch and the ledger. It also checks that the
object lies in the opaque input of its chunk and is byte-identical in the original EXE.

[physical.py](physical.py) is the first batch's adapter with a new module name and chunk marker
(`installed_ansi_literal2_proof`), so the two batches compose. Fields of the first batch stay as they were.
[verify.py](verify.py) is the first batch's verifier with the new selection. Like the first batch, it builds
only the affected chunks through the production mixed entry point, with every new object poisoned in the
opaque input, and requires the same EXE. It then requires a one-character source change to fail the
baseline guard. One difference: chunks of this batch also carry later routes (alignment fill, literal
constants, enum typeinfo) whose emitters need installed Pascal neighbours. The staged copies drop those
fields, so their bytes come from the unpoisoned opaque input. The string fields are challenged as before.

Selection ([select.py](select.py), run on the published tree before installation with a fresh physical
inventory; it reproduces `cases.json` exactly): every relocated operand of an installed body whose native target is a string object not owned
before. Objects partly owned by another route, objects in chunks with `source_string_proof`, and objects
without a matching Pascal expression in the consumer's unit are left out.

Run `python decomp/experiments/installed-ansi-literals-2-20261126/verify.py` from the repository root in
the recovery environment. A full edited EXE and runtime behavior have yet to be verified for this batch.
