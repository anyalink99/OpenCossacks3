# SynEdit paint, selection and search continuation

The new layer uses the existing SynEdit 2.0.6 sources. Its selected methods
cover highlight painting, selection coordinates, search preparation, gutter
and keyboard helpers, text-buffer access and undo state. The proof inventory
records the individual native symbols and extents.

Use the original SynEdit method and managed-data contracts. The game owns edit
control objects, buffer lifetimes, Win32 handles and highlighter initialization.
The source compilation exposes class layout and method signatures for linking.
Own or release an instance only through its original API. The typed
highlighter array binding retains the already proven native storage and
initializer. Other native data, code and initialization boundaries remain.

Reproduce the proof and mixed executable:

```powershell
python decomp/experiments/fast-synedit-126/verify.py
python decomp/decomp.py mixed build --project recovered
```

A new source-edit debug experiment should preserve the affected signatures,
object lifetimes and native boundaries. Build the edited mixed image and
exercise the relevant paint, selection, buffer or search action in an owned
test environment. These edit and runtime checks are pending for this layer.
Larger editor entry points remain deferred where their native control flow
or state references are unresolved.
