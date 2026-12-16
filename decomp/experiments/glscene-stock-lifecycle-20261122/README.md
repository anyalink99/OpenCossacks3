# GLScene Collection Constructor and Destructors

145 indexed bytes from Pascal have been integrated into the main build.

| Method | Bytes | Verified boundary |
| --- | ---: | --- |
| `TGLBehaviours.Create` | 53 | Already installed caller passes the native metaclass. Constructor calls `TXCollection.Create` and forwards `AOwner`. |
| `TGLCamera.Destroy` | 46 | Passes `nil` to the `TargetObject` property setter, then invokes the native ancestor destructor. |
| `TGLParticleFXEffect.Destroy` | 46 | Passes `nil` to the `Manager` property setter, then invokes the native ancestor destructor. |

Fresh compilation of both carriers confirms MAP source lines, full CFGs, ABI, and relocations with byte-for-byte replay. Destructor calls are checked against VMT slots of the current classes and their ancestors; setters are confirmed by paired RTTI. Proven destructors invoke native methods via their standard ABI, and object allocation/deallocation follows existing GLScene rules.

`python decomp/experiments/glscene-stock-lifecycle-20261122/verify.py` reproduces verification. Sources live in [GLScene.pas](../../recovered/pascal-glscene-scene/svn-2004-06-30-GLScene/GLScene.pas) and [GLParticleFX.pas](../../recovered/pascal-glscene-effects-153/GLParticleFX.pas). After editing and refreshing the proof, build the EXE via `python decomp/decomp.py mixed build` and test collection creation and object destruction with both assigned and `nil` `TargetObject` or `Manager`. Trial editing through the full EXE and in-game execution remain pending.
