# Action clients, routing and lifetime

The main mixed build installs 15 complete official Delphi 7 methods, **718 unique
source bytes**, in three connected layers. They share the unchanged
[Classes.pas](../pascal-fast-classes-103/Classes.pas). The two previously accepted
[Execute/Update dispatch methods](../pascal-action-dispatch/README.md) are reused
without additional credit. The family now has 17 installed methods /770 bytes,
including its component-notification dependency.

The [ActnList property compatibility increment](../../experiments/action-link-20261118/README.md)
extends the consumer side with three `TActionLink` virtual predicates. Its
57 bytes are counted separately from the Classes methods.

| Group | Methods | Bytes |
| --- | --- | ---: |
| Clients | TComponent.FreeNotification; TBasicAction.RegisterChanges, UnRegisterChanges, SetActionComponent; TBasicActionLink.SetAction | 241 |
| Routing | TBasicActionLink.Change, Execute, Update; TBasicAction.Change, SetOnExecute, Notification | 205 |
| Lifetime | TBasicActionLink.Create, Destroy; TBasicAction.Create, Destroy | 272 |

## API and ownership

Use `TBasicActionLink.Action` to register/unregister a link, `ActionComponent` to
maintain component-removal notification, and `OnChange`, `OnExecute`, `OnUpdate`
for borrowed method callbacks. `SetOnExecute` propagates changes through the
registered links. Link Execute records its component before dispatching the action;
Update delegates to the existing source-backed action Update.

The action owns its `FClients: TList`; its entries, component references and
callback receivers are borrowed. Destruction follows the official source's order:
inherited destruction, component notification cleanup, link unregistration, then
FreeAndNil of the client list. A link unregisters from its action before inherited
destruction. FreeNotification preserves the native mutual component-notification
protocol. Do not substitute an owning record or free borrowed callback receivers.

Fresh typed source and native evidence establish action size84, link size20,
component size48 and list size16. ActionComponent is at48, Clients at80;
OnChange/OnExecute/OnUpdate Code/Data pairs are56/60,64/68,72/76. Link Action is
at16 and OnChange at8/12. Inspection-only descendants have sizes88/24 and are
never substituted for native objects. Carrier startup, Keep, layout probes and
the rechecked existing FreeAndNil body receive zero source credit.

## Removed and remaining original dependencies

The 15 selected native code intervals are generated from maintained Pascal in the
main build. Their calls to the recovered dispatch, list operations and accepted
component operations resolve through explicit verified MAP/native bindings. This
closes the selected registration-to-routing-to-destruction chain at its existing
native entries; it does not replace class metadata or introduce new owning classes.

Original VMT/dynamic tables, RTTI, empty/identity virtual hooks, receiver-specific
callbacks, the remaining TComponent/VCL code and RTL remain boundaries. Metadata
and hooks earn no source credit. Native allocation and exception machinery still
use the pinned runtime. The subsystem is not independent of the original image.
The next behavior investigation should select a real action consumer and cover
callback reassignment, component removal, and both action/link destruction orders.

## Reproduction and supported editing

With committed inputs and a current claim, from the repository root:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/batch-preparation-20261118/prepare.py check --recipe decomp/experiments/action-family-20261118/preparation.json
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-family-acceptance-20261118/verify.py
```

The proof compiles one fresh carrier for all three groups and preserves its Pascal,
MAP, DLL, compiler log and pre-assertion layout evidence. Full CFGs, relocation,
exact replay, source provenance, field/callback ABI and interval ownership must pass.
There are433 indexed and285 independently owned outside-index bytes.

For an intentional edit, copy the shared unit to an isolated experiment, point the
affected layers at that source and refresh the affected proofs/pins. Editing the
shared original directly affects other accepted layers. Build the full EXE with
the aggregate checkpoint route in CONTRIBUTING.md, then exercise callback and
notification lifetimes in an owned fixture and the chosen game consumer. This is
the documented edit-to-EXE-to-behavior path; **source-edit, CPU fixture and engine
runtime remain pending**. The current result establishes the exact baseline only.

[Proof and milestone evidence](../../experiments/action-family-20261118/README.md).

The [aggregate checkpoint passed](../../experiments/action-family-20261118/RESULTS.md)
with both fresh affected proofs,169 tooling tests and a byte-exact full EXE. Its
explicit local route, after committing inputs and obtaining the publication-window
resource claim, is:

```powershell
python decomp/experiments/validation-catalog-growth-125/runner.py validate --claim WINDOW_UUID --cache .local/cache310 --workers 2
```
