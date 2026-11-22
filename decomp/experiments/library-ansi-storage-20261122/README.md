# Library AnsiString storage

The fixed-address mixed build generates 38 immutable AnsiString objects for installed RTL, VCL, SynEdit and Indy routines. Each object keeps the header, text, terminator and native address verified by the caller's original relocation.

The [proof](proof.json) rebuilds the pinned Delphi carriers, resolves the installed callers in their detailed MAPs and repeats their complete CFG and ABI replay. It reads each object through the actual relocated operand in the new DLL. The scoped mixed build inverts all 548 selected bytes in `opaque.bin`, rebuilds seven affected chunks and compares the resulting whole image with the pinned baseline. A same-length change to the first literal must fail baseline verification.

Run `verify.py` under the active batch claim. For a same-length ASCII edit, update the originating Pascal literal and the corresponding `text` value at the proof's chunk and offset in [base.json](../../recovered/project-manifest/base.json). Rebuild the [mixed executable](../../recovered/README.md) with `--allow-changes` and exercise the caller in an owned process. Source-edit and runtime stages are pending.
