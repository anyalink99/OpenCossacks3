# TGLParticleList Constructor

84 indexed bytes of `GLParticleFX.TGLParticleList.Create` from Delphi source have been integrated. The constructor calls the already installed `TPersistentObject.Create`, allocates its owned `FItemList`, sets the growth step to 64, and clears `FDirectList`. List cleanup is performed by the existing destructor.

Native `TPersistentObjectList.Create` allocates the object via its native VMT. The native object size is 28 bytes, and its constructor initializes an extra `Boolean` at offset 24. The new caller uses the 32-bit `GrowthDelta` field at offset 20. The proof verifies MAP source lines, VMT, constructor ABIs, full CFG, relocations, and byte-for-byte replay.

`python decomp/experiments/glscene-persistent-constructor-20261122/verify.py` recompiles the carrier and repeats verification. For edits, see [GLParticleFX.pas](../../recovered/pascal-glscene-effects-153/GLParticleFX.pas). After refreshing the proof, build the EXE with `python decomp/decomp.py mixed build` and verify list creation and adding initial particles. Trial edits and in-game execution remain pending.
