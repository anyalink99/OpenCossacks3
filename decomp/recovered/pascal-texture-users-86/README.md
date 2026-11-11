# Texture user registration

Two editable methods replace native `004F051C` and `004F0528`: 18 complete
indexed bytes. `AddUser` delegates the pointer to the retained list's `Add`;
`RemoveUser` delegates to `Remove`. The source reproduces the original policy,
including forwarding nil and duplicate pointers without filtering them.

`TTextureUsersView` is a partial borrowed view of an existing texture item. The
list pointer is at offset 12, after a compatible `TCollectionItem` prefix.
Its 16-byte Pascal instance span describes only the fields accessed here, not
the complete native allocation. Native owners retain construction, list setup,
notification policy and destruction. Do not construct, copy or free this view.
The receiver and its list must already be valid. User pointers are borrowed.

The original archive lookup API already calls these addresses. Its old opaque
source declarations stay unchanged. The installed methods now provide editable
implementations of those native boundaries; list implementations remain native.

```powershell
python decomp/experiments/texture-users-86/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/texture-users-86/edit_demo.py --cache .local/v54final
```

The fixed-slot linker requires the two methods' instruction/reference layouts.
Algorithm growth inside these 9-byte slots is unsupported. Subscription policy
can instead be edited in the existing `C3ArchiveLookup.TMaterialArchive.SetFileName`
caller. The demonstration gates its two registration calls by the existing Notify
opt-in instead of Registered, changes two bytes in the complete EXE, and executes
the actual caller and both new adapters. The 18 adapter bytes remain unchanged.
List/string calls use real fixture RTL adapters; lookup/change callbacks are
explicit models. Native texture/list lifetimes and natural rendering remain
outside this fixture's scope. No game entrypoint is executed.
