# Script Values, Strings, and Borrowed Views — Stage 61

Integrated into `project.json`: **816 complete Pascal bodies / 50,261 unique indexed
bytes + 86 outside-index bytes = 50,347 full bytes**. This comprises 755 registered
script APIs and 61 implementations of related native services. The batch expands the
editable script ABI; the entire script, object, GUI, or map engine is not declared
complete.

| Unit | Purpose |
| --- | --- |
| `ScriptEnvironment` | Environment, light, water values, and index checks |
| `ScriptObjects` | Objects, movement values, names, and states |
| `ScriptGroups` | Group values, formations, and named operations |
| `ScriptGUI` | GUI properties, strings, alignments, and arguments |
| `ScriptMapPlayers` | Map, player, army, and resource values |
| `ScriptValues` | Parser/behavior/value APIs of remaining groups |
| `NativeValueServices` | 61 scalar/field/name services |
| `ValueViews`, `ValueNative` | Partial types and native boundaries |

Script function names and parameters match original registration. `stdcall`, hidden
`String` results, and group `var` parameters are checked independently of machine-code
matching. `TGameObjectHandle`, `TGroupHandle`, and `TPlayerHandle` are 32-bit client
types; the original `Integer` script ABI is preserved. Ten mode-naming functions
received clear names, such as `AnimationModeName`, `MovementModeName`, and
`PlayerControlModeName`. `Cardinal` ordinal bits use the low byte and are not pointers.

## Ownership and Native Boundaries

Pointers are borrowed. Packed records and `TBorrowed_*` classes describe only accessed
fields/prefixes, not native allocation sizes. They must not be created, freed,
finalized, or copied as owning objects. A source prefix and original VMT slot do not
establish full size or lifecycle of a native class. `TVector3`/`TVector4` are local
12/16-byte values; bit views preserve 32-bit representations of scalar copies.

`AnsiString` results and local copies follow standard Delphi ownership. Value
parameters, `@LStrAddRef`/`@LStrLAsg`, `finally` thunks, and all continuations are
verified completely. Native `String` fields belong to native owners; a partial view does
not authorize finalizing the whole object.

`ValueNative` contains carrier declarations for calls to existing addresses. Their
exception bodies, abstract VMTs, and marker cells are **neither installed nor credited
as source**. Only bodies listed in `api.json` are installed. Some `Pointer` types in
carrier declarations denote only a 32-bit register shape, not proof that the value is a
pointer or owning object; for example, ordinal-bit semantics are defined by the named
APIs rather than the carrier cast. Services, calling conventions, register/stack shapes,
and installed-target statuses are listed in `experiments/script-values-61/proof.json`.
Global slots/tables remain native; marker initializers exist only for strict address
binding.

`PIndex*` describes the stride of a borrowed table without adding new bounds checks.
Native enum-name lookups require a valid native ordinal: table ranges and contents are
not recovered as owning Pascal arrays. `GetLightPatternID` preserves checks on world,
negative index, and upper bound.

`Classes.TCollection.GetCount` is already installed by the stock RTL/DCU layer. Its 7
bytes are not reinstalled and are excluded from the increment. Old frozen proofs,
checkers, and the index denominator were not changed.

## Verification and Supported Edit

Fresh compilation of the **actual files in this directory**, MAP, full reachable CFG,
native index, and unchanged strict non-SEH / scalar-SEH1 profiles prove all 816 bodies.
Corrupted code, bounds, targets, cleanup/SEH, and native tails are rejected by negative
tests.

An owned Win32 fixture verifies all field layouts, three script APIs
(`GetLightPatternID`, `SetLensFlareFileName`, `GameObjectMySwitchToState`), and two
real enum-name functions. Normal exit, missing owner, callback exception, caller-scope
string cleanup, and low ordinal bits are checked. These use explicit service models,
not a live VM launch or natural game frame.

Supported edit: `Input0 < 0` → `Input0 <= 0` in `GetLightPatternID`; index 0 now
returns an empty string. `edit_demo.py` builds two full EXEs; a single `JL` becomes
`JLE`. `mapped_edit.py` additionally executes the **bytes of that function from both
full EXEs** in two owned processes. Absence of absolute relocations/operands in the
selected body is strictly verified; the five relative callback boundaries are replaced
only in owned memory. The rest of the image is not claimed to be fully
rebased/executable. The game PE entry point is never invoked and image files are not
patched.

Other edits require their own behavior checks. Relocating/growing bodies, real native
allocation/destruction, natural frames, the game VM, GUI events, rendering, and
installed assets/mods/profiles are not proved here.

From the checkout root with your claim and configured local environment:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/script-values-61/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/script-values-61/edit_demo.py --cache <local-cache>
python tools/recovery.py run --claim <claim> -- python decomp/experiments/script-values-61/mapped_edit.py --cache <local-cache>
python tools/recovery_fast.py build --cache <local-cache>
```

To reuse history, use your stable local launcher/profile. Environment, locale policy,
paths, diagnostic keys, fingerprints, and logs must remain in ignored local config.
No personal launcher or environment snapshot is stored in Git.

Next continuation: managed state/collection iteration — string lifetimes and simple
ABIs are isolated, while complex loops, multi-phase state logic, and the native
VM/compiler remain native for now.
