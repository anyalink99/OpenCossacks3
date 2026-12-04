# Compiled literal pools, batch 6: AnsiString headers in front of already owned literal texts

Method of compiled-literal-pools-5-20261204 (discover/physical/verify copied, prefix `compiled_literal_pools_6_31/`), with
one discover extension (owner decision Q-DATA9-3, coordinator relay 2026-12-04): the unowned 8-byte AnsiString header
(refcount -1, length = length of the NUL-terminated text) that ends exactly at the native target of a width-less
read of an installed body, whose text another family already owns (the rounds' `pchar_bindings`), is a piece
[t-8, t). Its value is the 8 bytes in front of the compiled target of the same read in a fresh compile of the reader
layer; verify.py (unchanged) already accepts a native target at the piece end. Only unowned bytes are selected (no
double credit of the text).

**15 pieces, 120 B, 4 layers** (proof base main 3b78b3e4e, guarded inventory v6 5,605,731):
rounds 235 (DoCreateMemoryContext, 3), 231 (LoadSerialTypeClassFromStruct, 4), 237 (1), 230 (TrackBarDbgFloatChange /
EditgDbgFloatChange, 7). Discover: `{"layers_compiled": 9, "pieces": 15, "bytes": 120, "layers": 4, "mismatch_pieces": 5,
"mismatch_bytes": 50, "code_piece_bytes": 0}` (the mismatches are ordinary CLP pieces whose compiled bytes differ).
Source-edit and runtime stages are pending; full-EXE checkpoint pending.
