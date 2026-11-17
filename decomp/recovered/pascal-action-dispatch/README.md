# TBasicAction event dispatch

This original increment is now extended by the connected
[client/routing/lifetime milestone](../pascal-action-family/README.md). That guide
records the current recovered boundaries; the two dispatch bodies below remain
unchanged and receive no additional credit.

The main mixed project installs two complete official Delphi 7 Pascal methods:
`Classes.TBasicAction.Execute` and `Update`, 26 bytes each. They use the unchanged
shared [Classes unit](../pascal-fast-classes-103/Classes.pas); the carrier here only
keeps the class linked and republishes event properties for layout inspection.
Carrier startup, `Keep`, and the layout subclass receive no source credit.

Both methods test whether the corresponding event is assigned, invoke it with
the action as Sender, and return a Boolean indicating whether it was invoked.
The callback's Code/Data pair is borrowed: dispatch neither owns nor frees the
receiver, extends its lifetime, nor restricts which callback may be installed.
The source API remains `TBasicAction.OnExecute` / `OnUpdate`, with a `TNotifyEvent`
callback. Changing a callback target or its lifetime requires separate validation.

Native `TBasicAction` and its compiled source class are both 84 bytes. Independent
published-property RTTI establishes offsets 64/72 and method-pointer types;
complete body checks establish the receiver/Sender register sequence. The layout
test descendant is 88 bytes due to compiler padding and is never installed as a
native object. Execute uses dynamic index -17; Update uses virtual slot offset 68.

The two original function bodies are now generated from source. Class metadata,
dynamic/VMT tables, construction/destruction, event setters, callback targets and
the rest of VCL remain original dependencies. The next useful boundary investigation
is event assignment and receiver lifetime for a chosen real consumer; this small
dispatch increment does not close the action subsystem or remove original-image
dependence. The installed layer redirects the existing native entries and does
not allocate replacement class objects.

Reproduce the baseline proof under a current claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-dispatch-20261117/validate.py
```

`validate.py` pins the transitive dynamically loaded helpers, freshly compiles the
real unit, checks native/compiled layout and method identity, complete CFGs, strict
relocation/replay, source origin and interval ownership, and verifies the installed
layer. Historical proofs and the initial local receipt remain frozen.

For a deliberate edit, copy the shared Classes source into an isolated experiment,
update the layer source selection/pins, compile and validate affected obligations,
then build the full EXE through the contributor workflow. The shared file also
supports existing accepted layers: editing it in place can affect those proofs.
Exercise assigned/unassigned callbacks and receiver lifetime in an owned fixture
before claiming behavior readiness. Source-edit, CPU fixture and engine-runtime
stages are **pending**; byte equality alone does not establish them.
