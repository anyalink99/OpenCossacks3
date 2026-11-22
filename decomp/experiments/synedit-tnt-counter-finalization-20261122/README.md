# SynEdit and TNT unit-counter finalizers

Fresh Delphi compilation supplies the 46-byte finalizers of SynEdit, SynHighlighterPas and TntClasses. Each finalizer belongs to the same startup slot and writable four-byte counter as its installed initializer.

The [proof](proof.json) verifies source hashes, paired MAP entries, the relocated startup pointers, the initializer replay, the complete finalizer CFG, the Delphi exception frame and byte-exact relocation replay.

Run `verify.py` under the active batch claim to reproduce the proof. To change a unit lifecycle, regenerate and review both startup proofs, then [build the mixed executable](../../recovered/README.md) and verify startup and shutdown in an owned process. Source-edit and runtime stages are pending.
