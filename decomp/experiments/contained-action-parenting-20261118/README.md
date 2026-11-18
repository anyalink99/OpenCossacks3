# Contained action parenting

`TContainedAction.GetParentComponent`, `HasParent` and `SetParentComponent`
install 72 unique source bytes outside the historical index. The first two
consult the borrowed action list at offset 92 before falling back to the
inherited component methods. The setter checks the loading flag and accepts
only a `TCustomActionList`. The accepted `SetActionList` implements the
registration and removal protocol.

The [proof](proof.json) reads the native and compiled dynamic method tables
directly and checks selectors −14, −15 and −8, the class hierarchy and the
receiver layout. Native ranges are bounded by full reachable CFGs and checked
for interior metadata entries and conflicts with all indexed, accepted and
installed owners. The inherited defaults, type-test helper, native class
metadata and action-list storage remain boundaries.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/contained-action-parenting-20261118/verify.py
```

Each invocation compiles the pinned [ActnList carrier](../../recovered/pascal-fast-vcl-117)
and saves sources, DLL, MAP, compiler log and proof under
`.local/contained-action-parenting`. To change the parent selection or loading
guard, copy the carrier into an isolated experiment, point this layer at the
copy and refresh the affected proofs. Follow the full EXE procedure in
[CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture should cover an
attached action, the inherited fallback and ignored changes during streaming.
Source-edit, fixture and engine runtime verification are pending.
