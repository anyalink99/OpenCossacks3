# GLScene Fire, Particles and Space Text

This layer installs four bodies from the pinned June 2004 GLScene SVN archive. The installed bodies cover 701 indexed native bytes.

| Native VA | Pascal body | Indexed bytes |
| --- | --- | ---: |
| 0x00885EF0 | GLFireFX.TGLFireFXManager.AffParticle3d | 526 |
| 0x0088D3C8 | GLParticleFX.IssueVertices | 119 |
| 0x0053ECD8 | GLSpaceText.TGLTextAdjust.SetHorz | 28 |
| 0x0053ECF4 | GLSpaceText.TGLTextAdjust.SetVert | 28 |

The fire method borrows two Single properties. The game stores them at the same field offsets as the historical class, as shown by the native published RTTI. The game class has a different total extent. The complete method reads only these two fields through Self. The particle and fire methods retain their original OpenGL imports. The edge identities come from the native and compiled PE imports. The fire method retains the native ZeroVector pointer validated against the named compiled vector and the native vector-data contract.

The text adjustment class has the same extent in the game and the historical source. The native published RTTI supplies offsets and setter addresses for the two byte properties. The source declares a two-word method callback, with the observed code and receiver fields at offsets 8 and 12. The setters preserve the native callback dispatch. Class allocation and destruction, the remaining effects and scene state are retained native boundaries.

For a baseline, run the exact body verifier from the repository root after toolchain setup. The command compiles the pinned Pascal, checks the detailed MAP and complete control-flow graphs, validates the binding, and replays relocation at the native addresses.

```powershell
python decomp/experiments/fast-effects-153/verify.py
```

The aggregate build uses the source layer in project.json. For development, edit the corresponding original method and build a candidate with the normal recovery build described in CONTRIBUTING.md. Source-edit and runtime stages are pending. For a runtime test, exercise the fire and particle rendering paths and text alignment changes with a separate owned executable and asset snapshot.
