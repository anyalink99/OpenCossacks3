# SynEdit command-name finalization

Fresh Delphi compilation of [SynEditKeyCmds.pas](../../recovered/pascal-synedit79/upstream/SynEditKeyCmds.pas) produces the 69-byte finalizer through the existing unit startup table. The body uses the original 101 command-name records, their `TIdentMapEntry` RTTI, the unit counter, and Delphi's managed-array cleanup ABI.

The [proof](proof.json) verifies the paired initializer and finalizer, all 101 numeric identifiers and Pascal string names, full CFG, relocations and byte-exact replay. The command table and its managed string storage remain native dependencies of this increment.

Run `verify.py` under the active batch claim to reproduce the proof. To edit the declaration, regenerate the paired startup proof and [build the mixed executable](../../recovered/README.md). Verify shutdown and command-name lookup in an owned process. Source-edit and runtime stages are pending.
