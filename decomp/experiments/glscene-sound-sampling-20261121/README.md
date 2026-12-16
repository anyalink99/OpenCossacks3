# GLScene Sound Sampling Format

`TGLSoundSampling.Assign` copies frequency, channel count, and bits-per-sample from an instance of the same class, delegating other classes to `inherited`. `Destroy` invokes standard teardown through the virtual destructor ABI. The two Pascal bodies occupy 95 bytes, all 95 outside the legacy index.

Native `TOSWSoundSampling` is matched to the source class by size, parent VMT, slots, and three integer fields. Instance and owner lifetimes remain at existing boundaries. Fresh compilation verifies the detailed MAP, full CFG, and exact linking of both methods.

From the repository root, run `python decomp/experiments/glscene-sound-sampling-20261121/verify.py`. [Proof](proof.json) records addresses and ABI. Source-edit and in-game behavioral verification stages remain pending. The EXE build path is documented in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
