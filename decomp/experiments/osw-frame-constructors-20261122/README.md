# GLScene constructors through frame-aware bounds

Three GLScene constructors with independently named OSW-fork counterparts are
installed from editable Pascal: **255 bytes**. They are the first bodies admitted
by the frame-aware bounds profile `d7-frames-bounds-v1`
([d7_frames_bounds.py](../../toolchain/c3/d7_frames_bounds.py)), which accepts the
constructor frame removal `pop dword ptr fs:[0]` after a direct call.

| VA | Routine (native OSW name) | Bytes |
|---|---|---:|
| `004CD008` | `GLScene.TGLCustomSceneObject.Create` (`TOSWCustomSceneObject`) | 73 |
| `00878614` | `GLObjects.TGLQuadricObject.Create` (`TOSWQuadricObject`) | 67 |
| `008786CC` | `GLObjects.TGLSphere.Create` (`TOSWSphere`) | 115 |

The carrier is the existing `glscene-osw-native-collections-20261121-01` recipe,
rebuilt fresh with `tools/recovery_carriers.py`. Each body needs a single-chunk
index owner equal to its interval, a native IDR name matching the compiled MAP
symbol after the fork's `osw`→`gl` rename, the exact Pascal declaration, equal
constructor frame shapes in both images, a strict `prove_body` and exact
`replay_link`. Proofs are ordinary link proofs; the builder needs no new profile.

Bindings come from [recovery_osw_bindings.py](../../../tools/recovery_osw_bindings.py)
and each used one is recorded in the proof with its rule: unique names,
rename-aware unique names, and a VMT self-pointer bound by renamed class name.
The batch never serves as its own evidence.

Found by `tools/recovery_frame_review.py` over the 50-carrier scan. Fresh replay,
ledger and preflight pass; whole-EXE checkpoint, edit and runtime are pending.
