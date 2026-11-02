# World grid updates and coordinate conversion

The main project installs 11 complete ordinary Pascal bodies /1,806 indexed bytes,
with zero outside-index bytes, within the 10,000-byte full-body ceiling. This
increment covers coordinate transforms, dirty path tiles, rectangle cost resets,
temporary height/object changes and multi-level blocked-cell counts. It supports
editing those policies inside the mixed EXE; it does not complete pathfinding or
game persistence.

## API and native boundaries

`WorldToGrid`, `CellToWorld` and `GridToWorld` preserve the original half-cell and
quarter-cell arithmetic, including signed integer truncation of map dimensions.
`ResetDirty` resets only marked tiles and preserves the blocked sentinel `-2`.
`ResetRect` retains the native argument order and dimension checks, including
their original row/column asymmetry. It is not a new safe rectangle API.

`Rebuild` recomputes one profile's pyramid and restores context settings;
`RebuildAll` covers all profiles. Both clear `NeedsUpdate`, including an invalid
single-profile index. `HeightDelta` temporarily changes the cell height, while
`ObjectDelta` temporarily appends an item and deletes the tail again. The removal
callback expects the item already absent: the temporary append reconstructs the
prior state. Callers must retain native ordering and array/index preconditions.
Both delta routines preserve the native `High(Profiles)>0` condition, so a single
profile is skipped. Error paths do not gain a new try/finally restoration policy.

Native methods retained without source credit: context passability, cell list
Add/Delete, floating range/rounding helpers and grid-height getter. Profile
allocation/registration, world/cell/context construction/destruction, inherited
list behavior and new metadata binding remain native. The already recovered
`TParent.Changed` facade from batch20 targets this increment's `Rebuild` body;
the older view stays borrowed and its source/proof remain unchanged.

## Borrowed layouts and ownership

`TWorld` is a 108-byte borrowed view; its four own managed-field offsets are
`+0C,+10,+20,+68`. Cell views expose list count `+0C` and height `+1C` in 32 bytes.
Native cells inherit their list implementation; CPU stand-ins use their own
fixture allocation and modeled list calls. `TContext` is only a borrowed prefix.
Path cells are 12 bytes, dirty cells two bytes, and profiles 12 bytes with a nested
array at `+08`. Fixtures check every used record/scalar offset and width.

These types do not authorize native allocation, copying or finalization. No
source VMT, inherited methods, fixture classes, RTTI slots or startup/hooks enter
the game image. Dynamic arrays contain borrowed object references. The owned CPU
fixture explicitly frees its cells/context before finalizing its own world arrays.
No source/native owning metadata equivalence is claimed. The accepted bodies
pass no new typeinfo/allocation/finalization descriptors to native routines.

## Verification and supported edit

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-21/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-21/edit_demo.py --storage OWNED_SHORT_STORAGE
```

The new verifier first regenerates the entire unchanged batch20 proof, including
793 CPU checks, 69 link mutations and eight metadata/allocator negatives. It then
adds the eleven complete MAP/native/CFG proofs, 32 replay mutations, four borrowed
layout negatives and 570 owned CPU checks. No existing checker is generalized or
relaxed. Earlier frozen inputs, proofs and production whitelists remain checked.

The independent grid oracle counts blocked cells directly at every pyramid level.
It checks non-square maps, context/height/list restoration, signed changes, dirty
sentinels, untouched clean tiles, coordinate truncation and memory layouts.
Passability and native list operations are explicit opt-in models; they fail
closed without `GridModels` and a hook. Native float/list edge cases, exceptions
mid-callback and natural game/save/replay execution remain unverified.

The owned edit changes only the open dirty-tile reset cost from 32767 to 32766.
The complete EXE must differ by one expected byte, and the revised 570-check
fixture must accept that policy while still preserving blocked/clean cells.
