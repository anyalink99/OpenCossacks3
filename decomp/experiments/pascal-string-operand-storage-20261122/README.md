# PsAPI and SynEdit string operands

The mixed build generates 19 null-terminated PsAPI names and 23 static SynEdit AnsiStrings. All 42 objects keep the fixed addresses used by the verified Pascal callers. Earlier string fields and original assembly inputs stay pinned.

The [proof](proof.json) recompiles the Delphi carriers, resolves the actual MAP code and repeats each relevant CFG, ABI and relocation replay. The scoped production build restores the baseline after all 942 bytes are inverted in `opaque.bin`. A same-length corruption of either supported string representation fails baseline verification.

Run `verify.py` under the active claim. To try a same-length ASCII edit, update the source literal and the corresponding `source_operand_fields` entry for the proof's chunk and offset in [base.json](../../recovered/project-manifest/base.json). Build the [mixed EXE](../../recovered/README.md) with `--allow-changes` and exercise the affected library path in an owned process. Resizing requires updated slot ownership. Source-edit and runtime stages are pending.
