# VCL control and button action links

Twenty-one methods add 883 unique source bytes outside the historical index.
They attach typed clients, preserve per-client overrides, and propagate
checked state, group and image selection, captions, visibility, hints and
execute events through the control and button action-link families.

The [proof](proof.json) verifies the base and derived VMT slots, client offsets,
register and event ABI, and the finally block in `TButtonActionLink.SetChecked`.
It reuses accepted action predicates and control setters and binds the
published `TSpeedButton.GroupIndex` and `TToolButton.Down` setters through their
native RTTI. Links borrow the action and the widget. Native metadata, control
creation, the inherited notification protocol and setter implementations
outside this layer remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/widget-action-links-20261118/verify.py
```

The verifier freshly builds the [VCL142 carrier and units](../../recovered/pascal-vcl-142)
and archives Pascal, DLL, MAP, compiler log and proof in `.local/widget-action-links`.
For an intentional edit, copy the affected carrier and source to an isolated
experiment, point the layer at the copy and verify the changed bindings.
Build the full EXE following [CONTRIBUTING.md](../../../CONTRIBUTING.md).
Use an owned fixture for direct property overrides, radio groups, checked-state
updates and callback reassignment. Source-edit, fixture and engine runtime
verification are pending.
