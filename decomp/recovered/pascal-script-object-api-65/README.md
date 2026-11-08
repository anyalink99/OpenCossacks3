# Script object PFX and state API

Eleven complete stdcall callbacks /1,477 unique indexed and owned bytes are
installed through `recovered/project.json`. No outside-index bytes are added.

| API | Native entry |
| --- | --- |
| `MyGameObjectPFXIsCreated` | `0064EB18` |
| `GameObjectPFXScaleByHandle` | `0064E788` |
| `MyGameObjectPFXScale` | `0064E8A4` |
| `GetGameObjectDirectionByHandle` | `0064ECB0` |
| `SetGameObjectMyStatesTagForceUpdate` | `0064F100` |
| `SetGameObjectStatesTagForceUpdateByHandle` | `0064F13C` |
| `SetGameObjectStatesTagUpdateSTOByHandle` | `0064F1B8` |
| `SetGameObjectStatesTagUpdateSTPByHandle` | `0064F22C` |
| `SetGameObjectStatesTagUpdateSTAByHandle` | `0064F2A0` |
| `SetGameObjectStatesTagUpdateTSByHandle` | `0064F314` |
| `SetGameObjectStatesTagUpdateRECByHandle` | `0064F388` |

`ScriptObjectEffects65` preserves the nine-kind manager dispatch, absent-context
and missing-manager behavior. Scaling resolves an effect and checks its native
class, scales X/Y directly and Z through the retained indexed coordinate setter,
in Vector1C/Vector20/Vector18 order, then scales Scale24 by the mean multiplier.
The offset-based vector names are deliberate: their complete engine semantics
have not been recovered. `ScriptObjectState65` preserves direction bits and
unrelated state-tag bits. A missing handle leaves output coordinates unchanged.
The current-object force update performs two separate current-object lookups;
do not silently cache them into one lookup.

`ScriptObjectNative65` describes borrowed prefixes and retained services. Runtime,
world, libraries, manager lists, objects, coordinates and effects are engine-owned.
Handles and const AnsiString arguments retain the existing native/script lifetime.
Do not construct, destroy, copy or manage a whole view as an owning object.
The source VMTs are compiler evidence and are not installed. The exception bodies
of retained-service facades have zero source credit and are never installed;
these units depend on the existing native context, not a standalone PFX engine.

The `TSourcePFXEffectView` prefix is **40 bytes**. The retained native class is
`TOSWSourcePFXEffect`, with **92-byte owning extent**. The imported class identity
uses its native VMT self-cell `00887D14` -> `00887D60`; both HIGHLOW and VMT topology,
native class name/extent and source prefix are checked. A 40-byte view does not
authorize allocating a native effect. Do not replace the native class/VMT with
the compiler's view VMT. State tags at `0190` occupy one byte; exact masks are
recorded in [state-flags.json](../../experiments/script-object-api-65/state-flags.json).

Supported edits must stay within the builder's explicit source-edit rules and
re-run the fresh checks. The reproducible demonstrated edit reverses the current
context guard in the PFX lookup callback and changes one full-EXE branch byte.
Literal/mask changes and size-changing edits need their own supported placement
and proof; the baseline linker does not authorize overwriting arbitrary data.

[Evidence and reproduction](../../experiments/script-object-api-65/README.md).
All eleven callbacks have source CPU tests and strict complete-body proofs.
Mapped execution from both full EXEs covers the PFX lookup callback. Native PFX
creation/rendering, manager internals, native class hierarchy traversal, native
owning lifetimes and exceptional scaling inputs remain unverified.
