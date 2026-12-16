# Reading the GLScene Particle List

Fresh compilation of `GLParticleFX.pas` and a detailed MAP confirmed 66 bytes of `TGLParticleList.ReadFromFiler` in the exact range `[00888EA0,00888EE2)` outside the frozen index. Ownership is confirmed by the list slots and their base type. Full CFG, address bindings, and replay are verified for the entire body.

The list boundary with `ReadFromFilerWithEvent` is confirmed by the virtual wrapper and the argument order of object, code, and callback context. Archive-version error handling preserves the established native behavior. The build passes the original address of `AfterItemCreated`, which uses the list owner field when writing into a particle.

To repeat verification, run `python decomp/experiments/glscene-particle-filer-20261122/verify.py`. Full checkpoint, source-edit check, and behavioral verification remain open; the latter requires reading a populated list and failing on an unsupported archive version.
