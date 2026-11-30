# TypeInfo PropCount and ParentInfo from a version 2 declaration list (owner decision 2026-11-30)

The accepted type emitters cover the class TypeInfo headers of 615 declared classes:

* [editor-type-declarations-20261126](../editor-type-declarations-20261126/README.md): 479 classes;
* [detached-class-type-headers-20261128](../detached-class-type-headers-20261128/README.md): 136 classes.

Their model can compute `PropCount` (`total_count`: own published properties plus the ancestor's
PropCount) and `ParentInfo` (`parent`: the ancestor's self cell). Both lists stop at `System.TObject`,
which they never declared, so no PropCount was emitted and 94 detached headers kept their ParentInfo
opaque.

This family is version 2 of the list ([declare.py](declare.py)). It reads both predecessor lists in
place; they are SHA-pinned and do not overlap. It adds [types-v2.json](types-v2.json) with one
declaration, `System.TObject`: no ancestor and no published property. declare.py checks that
declaration against the pinned Delphi 7 `System.pas`: `TObject = class` with no ancestor and no
`published` section. [placements-v2.json](placements-v2.json) binds TObject's TypeInfo self cell
(`0x4011A8`) and VMT (`0x4011A0`).

The accepted model.py computes every value from the declarations. It emits **634 fields, 1,472 bytes**,
in 54 chunks:

| Role | Fields | Bytes |
| --- | ---: | ---: |
| `total_count` (PropCount) | 533 | 1,066 |
| `parent` (ParentInfo -> ancestor self cell) | 95 | 380 |
| TObject's own record (self, kind, name, ClassType, UnitName, PropData count) | 6 | 26 |

## Derivation rules

* **PropCount is the plain sum of the published lists.** It needs a declared root. Classes whose
  chain leaves the declarations are out: 27 classes, under TCustomForm, TContainedAction, TGraphic,
  TStrings and TControl. It also needs no class in the chain to redeclare an inherited published
  name, because a redeclared property replaces the inherited entry. 23 classes are excluded by this
  rule. The rule is applied to declarations before any native comparison, and all 634 remaining
  values equal the image.
* **ParentInfo** is emitted only when the ancestor is placed.
* **Field offsets** follow the tkClass layout of TypInfo.pas, using the declared name and unit
  lengths: kind, name, ClassType, ParentInfo, PropCount, UnitName, PropData.Count.

## Checks run on a scratch copy

* `verify.py --install` runs these checks, then installs. `project_manifest.py check` passes.
  * **Pins.** Both predecessor lists, placements, kinds, model, producer, adapter and verifier,
    System.pas and NASM are pinned.
  * **TObject binding.** The binding is checked structurally against the image:
    * the self cell holds the record address;
    * it is the only tkClass record named TObject of unit System;
    * ClassType is the bound VMT, and that VMT's self pointer holds it;
    * ParentInfo is nil.
  * **Native values.** Every value equals the native bytes.
  * **Replay.** The accepted verifier inverts every selected byte, reassembles each chunk with NASM
    and requires the native chunk.
* The guarded inventory passes and yields 1,472 B with this proof as evidence.
* Negative tests refuse each of these changes:
  * TObject cell moved by 4;
  * types-v2 giving TObject a published property while System.pas is unchanged;
  * edited System.pas (pin).
* Edit test: TObject is declared with one published property, `EditWitness`, in memory together
  with the matching System.pas edit.
  * Exactly the 533 PropCount fields and TObject's PropData count change, each by +1.
  * The native comparison then refuses.
  * Through the emitter, the first changed PropCount differs from native in exactly its low byte.

## Not covered

* PropCount and ParentInfo of the 27 classes under undeclared VCL ancestors. These need TCustomForm,
  TControl and the other ancestors declared with their full published lists.
* The 23 redeclaring classes. These need a model that deduplicates by property name.
* The tkMethod, tkRecord and InitTable field roles of the census: see the proposal README.
