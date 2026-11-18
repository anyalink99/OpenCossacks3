# VCL inherited Click dispatch

The local mixed project installs Buttons.TSpeedButton.Click at 004489B0 and
ComCtrls.TToolButton.Click at 00459E98. Each owns six indexed bytes. Both use
the original editable units in [pascal-vcl-142](../../recovered/pascal-vcl-142).
The source bodies already existed in the pinned units. This increment establishes
their native identities, complete proofs and installation for the first time.

Both override dynamic selector -21, receive the control instance in EAX and
forward it untouched through one direct inherited call followed by a return.
There is no new data ownership. Their common target, Controls.TControl.Click at
0048D078, and the VMT and dynamic dispatch tables remain original boundaries.
The checker reads selector -21 from the named class tables in both images and
checks the native metadata and unique fresh MAP identities independently of
the direct-call operands. It checks the original source bodies, native ranges,
compiler MAP bounds, both complete CFGs, strict relocation and replay. The
target receives zero source credit. [Fresh proof](proof.json).

For changes, use a copy of the recovered project, edit the appropriate inherited
Click override in Buttons.pas or ComCtrls.pas and use the existing
`python decomp/decomp.py mixed build --project PROJECT --allow-changes` route.
Preserve the supported slot, ABI and body extent. Exercise the corresponding
button in the project's owned GUI fixture to check behavior. Source-edit and
runtime have not been exercised for this pair.

## Six-point batch measurements

| Observation | Result |
|---|---|
| Selection | Start 17:23:57 local time, local HEAD 5574e6d2, synced base 79ada40c. The RA2 bank grouped three distinct callers by native target 0048D078. Two were free. The check-box caller and the common target body already had other active claims. |
| Forecast before probing | At 17:25:43 the recorded forecast was two wrappers, 12 bytes, with a shared carrier and dynamic-selector fact. Reserve was TToolButton.SetDown, up to 94 bytes conditional on proving its global at 008F39F0 and the rest of its bindings. |
| Prediction versus MAP | The precompile plan found one target, two callers and no indirect sites in 1.024 s. The plan with the actual carrier MAP took 1.449 s and returned one unambiguous binding. The class tables supplied the independent evidence. |
| Probe and correction | Both Pascal bodies matched on the first compilation. The first invocation then failed while selecting the installed carrier template because a historical layer had no module key. The next invocation corrected template selection and installed both bodies. The carrier directories were created 38 s apart, including guard and orchestration; active debugging time was not separately measured. |
| Yield per logical group | In the installation run Delphi took 0.580 s. The speed button supplied 6 matched bytes after 1.075 s from compile start, including 0.113 s in its group. The tool button brought the cumulative total to 12 after 1.459 s, including 0.384 s in its group. Installation happened after both proofs. |
| Returning to deferred work | One new independently checked binding closed both old refusals. There were zero Pascal source corrections. The bank also suggested same-class accepted analogs; neither was needed to establish the call. No skipped compilation or speedup factor is inferred. |
| Continue or switch | After both free Click bodies passed, the remaining Click candidate had another owner. The reserve had a different unresolved data dependency. The selected batch ended at 12/12 forecast bytes. |
| Verification | Frozen report, pins and installed layer checked in a third fresh Delphi invocation. Compiler 0.635 s. Ledger matches recomputation. Whole-image checkpoint and end-to-end bytes/hour pending. |

The original claim is 234fae7e-b89a-4b89-b55a-41da153e9e69. The local
checkpoint window request returned claim_conflict with the 711-body integrator,
f1a31893-96ba-4228-8228-0592597b6e1a. Phase attribution is attached to the
canonical checkpoint runner. It reports the union of actual artifact-call
intervals, samples the remaining copy, input inventory, construction, replay
and comparison phases, and retains missed and ambiguous intervals as unattributed.
The full build receipt and the timing report are joined by the same nonce.
