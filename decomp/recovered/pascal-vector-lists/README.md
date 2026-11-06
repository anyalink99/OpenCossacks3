# Typed vector and scalar list operations56

25 complete Pascal bodies /1,011 full and indexed bytes are installed in the
main recovered project. This increment covers basic container mutation and
access; it does not complete Geometry, interpolation, vector transforms or
all GLScene list methods. No native helper/model/ASM/VMT earns new credit.

## API, layout and ownership

C3VectorLists exposes TRecoveredBaseList count/capacity, reset-memory flag,
Delete/Reverse/Assign, and typed affine/homogeneous/texpoint/integer/Single
accessors. Selected additions, insertion, push/pop, first-match integer search
and AddSerie use the original engine entries listed in targets.json.
Indices, counts and arithmetic must satisfy the original native preconditions.
Base Assign copies list sizing and growth policy, not typed element contents.

Native layout is36 bytes for base lists,40 for typed lists: count8, capacity12,
growth16, scratch20, options24, base pointer28, element width32, typed pointer36.
Seven complete width/parent/managed-layout contracts and the installed base
Assign VMT slot are independently checked. Native null-vector import slots and
their complete12/16-byte pointees are checked in both images.

Engine-owned buffers and objects retain their original constructors,
allocation, destruction and VMTs. Treat the declarations as borrowed engine
views: do not allocate, copy or free engine objects using these source classes.
Constructors/allocation methods, unused inherited VMT methods, affine Get,
Exchange and Pascal IntegerSearch are explicit models for owned CPU fixtures;
those bodies/VMTs are not installed. The real integer search uses assembly.
Fixture models allocate only their own buffers and release them on destruction.
CPU compatibility does not prove arbitrary engine ownership or inherited behavior.

## Reproduce and edit

Follow CONTRIBUTING setup/sync/shared claim, then:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/geometry-math-56/verify.py
python tools/recovery.py run --claim CLAIM -- python tools/recovery_fast.py build --cache .local/validation-cache --output .local/lists56.exe
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/geometry-math-56/edit_demo.py --cache .local/validation-cache
```

The normal default mixed builder also supports this layer. The edit demo changes
AddSerie's positive-delta progression into negative-delta progression. A complete
EXE is rebuilt, exactly one ADD-to-SUB opcode byte changes inside that function,
and revised CPU oracle expectations pass. Edits preserve the fixed-address
builder's instruction boundaries, reference operands and native ABI. Arbitrary
body growth or layout changes require another placement/proof mechanism.

## Evidence and limits

99 corrupt-evidence rejections and15,379 owned CPU assertions cover deterministic
mutation sequences against an independent array oracle, resizing and reset
policy, reverse/delete/remove, first-match search, empty and nonempty stacks,
typed insertion/access and native widths/offsets. Fresh full proof and fresh
full-EXE edit are separate mandatory ledger obligations. Saved Ghidra raw-byte
samples agree with the pinned image; the database is not fully analyzed.
No renderer, real assets, natural engine frames or engine lifetime is claimed.
