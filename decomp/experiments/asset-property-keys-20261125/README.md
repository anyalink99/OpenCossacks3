# Game asset property names used by the native parsers

The game uses the shipped object, actor, material, camera and project configurations to name serialized fields. The source selection records the physical AnsiString, its reachable native consumer, and the exact file, line and property path that supplies its spelling. The 642 selected objects occupy 12,783 bytes.

For 632 objects a relocated mov supplies the key argument of an accepted Pascal reader, writer or lookup. The source signature fixes the argument register. The verifier follows the original control flow from a known function entry and checks for register clobbers through the call. For ten further objects the equality helper's Boolean result is tested; at least three distinct named keys from the same real asset occur in the same dispatch routine.

The adopted field rows use the existing mixed-build source_strings emitter. verify.py inverts the selected bytes in each affected chunk, rebuilds all its string fields through the unchanged emitter, and compares the entire output with the baseline. Each predecessor and successor manifest row has a digest in proof.json.

Run schema.py with --assets pointing to the unmodified installed game's data directory to check the stored file digests, property paths and line numbers. The frozen selection and original Pascal signatures support verification without an installed asset tree. Run verify.py for the mixed-build replay, and transition_test.py to repeat the three preceding data-layer checks on their corresponding manifest views. Edited asset and game runtime behaviour remain untested.

One 21-byte Texture2Name object crosses a chunk boundary and is excluded.
