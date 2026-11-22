# SynEdit command-name string storage

Delphi emits 101 immutable AnsiString objects from the editable `EditorCommandStrs` declaration in [SynEditKeyCmds.pas](../../recovered/pascal-synedit79/upstream/SynEditKeyCmds.pas). The mixed build generates each header, text and terminator in its original fixed-address slot. The earlier source-generated table of record values and pointers retains its existing producer.

The [proof](proof.json) recompiles the actual unit, replays its installed finalizer, resolves the DATA symbol in the detailed MAP, and checks all 101 values, relocations and string objects. The scoped build inverts each of the 2,056 bytes in the retained opaque input and rebuilds the affected assembly chunk. It must restore the complete baseline image. A changed same-length literal must fail baseline verification.

Run `verify.py` under the active batch claim. To try a same-length ASCII rename, edit the Pascal declaration and the matching `text` entry for the proof's chunk and offset in [base.json](../../recovered/project-manifest/base.json). Build the [mixed EXE](../../recovered/README.md) with `--allow-changes` and check command-name lookup and shutdown in an owned process. A resize needs updated slot ownership and a new proof. Source-edit and runtime stages are pending.
