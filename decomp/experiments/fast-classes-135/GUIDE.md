# Classes registry, fixup and synchronization source

The selected methods cover class name lookup, registration grouping,
integer identifier conversion, reference fixups, and synchronization events.
They use the original Classes.pas from the pinned Delphi 7 source layer.

Registries, streams, fixup lists and the namespace interface follow the
native Delphi ownership model. Borrowed class pointers and state references
use the real original layouts. Retain the original event handle and lock
lifetime. The proof binds these globals without compiling storage into the
mixed image. Its class VMTs and other unselected native code remain in place.

```powershell
python decomp/experiments/fast-classes-135/verify.py
python decomp/decomp.py mixed build --project recovered
```

An intentional source edit needs a separate experiment with the affected
original ABI, native state and output layout. Use the resulting full image
to exercise the relevant class registry, stream or thread behavior in an
owned setup. Source-edit and runtime demonstrations are pending.
