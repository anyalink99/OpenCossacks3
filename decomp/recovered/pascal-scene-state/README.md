# Scene resources, composite environment and machine state

41 complete Pascal bodies are installed in `recovered/project.json`: 11,601 indexed
bytes and 81 independently bounded cleanup bytes, 11,682 full native bytes under
the requested 15,000-byte cap. The old experiment archives are preserved.

## API and wire contracts

* `C3SceneResources.TSceneResources.Save/Load`: `ResourceBegin/ResourceEnd`,
  ordered resource strings and format version 8. The reader accepts historical
  versions 0..8. Its first three values are name (`F004`), base path (`F00C`),
  and data path (`F008`). It consumes the other resource strings and five map
  flags without assigning them. If all three paths compare equal after native
  ASCII lowercase conversion it preserves their original spelling; otherwise it
  assigns the three values together. The remaining `Fxxx` string slots retain
  explicit native offsets because their product meaning is not yet proved.
  Named getters expose scenario, script, object, UI, machine and map resources.
* `C3CompositeState.TCompositeEnvironment.Save/Load`: fixed **360-byte** payload.
  Seven 4-byte composite values, nine one-byte modes/flags, five pairs of four
  color components, secondary camera values, visibility and remaining scalar
  fields are written individually in native order. False serialized flag bits
  **do not clear** previously set composite bits. Secondary offsets `124/128`
  are omitted and preserve their old values. Raw `Cardinal` fields preserve
  bits; `Single` values preserve native stack ABI for setter calls.
* `C3MachineState.TMachine.Save/Load` serializes owned states with tag 1 and
  borrowed states with tag 0, followed by current-state name and native values.
  Owned records include name, description, virtual text, flags and optional
  code. Saving can invoke the native synchronization method and clears Dirty.
  Loading adds states through the original native class reference/factory.
  Clear/prepare-load preserve distinct ownership and library reset behavior.
* `C3MachineState.TValues.Clear/Count/Serialize/Parse`: 12-byte managed records,
  two AnsiString fields at 0/4 and kind byte at 8. Parsing splits at the first
  `=`, preserving subsequent separators. A missing separator produces an empty
  value. Invalid indices return an empty string. Compiler and native RTTI both
  prove the 12-byte stride and two managed offsets before clear is installed.
* `C3PlayerPayload`: player object access/clear/base assignment, extra-list IO,
  and player scenario-list Save/Load/SelectName. Scenario loading honors Merge,
  restores its state machine and then selects the stored scenario name.

## Ownership and native boundaries

These declarations are **borrowed views of existing native objects**, not
allocation recipes. Do not allocate, copy, finalize or free a native object from
its partial declaration. Native factories/class-reference globals remain the
allocation path. `TValues.Clear` is the recovered original owner operation over
the actual native managed array, with independent RTTI proof. Synthetic objects
allocated by SceneChecks are owned Delphi fixture objects only.

Only the 41 entries in `targets.json` are installed. The following five bodies
remain native, their unmatched drafts stay ignored locally, and none earns credit:
`008658DC/00865A2C` values IO, `0078F2F0/0078EF74` full player IO, and
`007A4C3C` scenario item access. Other native boundaries include state factories,
list storage and mutation, state code compilation, globals/parser IO, child game
object payloads, project/UI access, notifications and string codecs. Native setter
and factory facades are intentional boundary declarations, never source credit.

`C3StateWire.StateFixtureModels` is false by default. Explicit tests can enable
models for string framing/lowercase, native scalar setters and value Add. The
string framing model is not asserted to be the native string backend. All these
helpers have zero source credit and the installed calls bind to native entries.
No real game, Steam, user assets, profile or mods are touched by these checks.

## Reproduce and edit

Use `sync`, the owned shared claim, and guarded `run` as in CONTRIBUTING:

```
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-07/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-07/edit_demo.py --storage C:/cossacks-deep/w
```

The verifier recompiles fresh DLL/MAP and owned SceneChecks, replays complete
native/compiled CFG and linking proofs, verifies whole stock ABI spans, managed
array layout, the full-byte cap and rejects altered/truncated bodies. There are
320 assertions covering exact composite bytes and loading, preserved flags/slots,
resource versions 0..8, path case preservation, tag rejection, nil streams,
managed value parsing and empty machine bounds. Native helper calls use explicit
models. Full state/player payload behavior and natural game loads are untested.

The edit demonstration changes `TState.HasCode` from mask `$10` to `$20` in a
fresh owned source copy, builds the complete EXE and reruns revised fixtures.
The only permitted EXE difference is its one mask operand byte. This demonstrates
a usable source edit through the primary build, without launching the game.
The owned short storage must have been initialized by `validate_short.py`.
