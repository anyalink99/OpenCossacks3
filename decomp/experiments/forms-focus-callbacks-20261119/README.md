# Forms Focus and Window Callbacks

Seven `Forms` functions in the local Pascal project contribute 263 unique bytes. The layer covers top-window selection, saving and comparing the focus counter, attaching and detaching `WakeMainThread`, and transparency initialization. [Sources](../../recovered/pascal-vcl-142/Forms.pas) · [Proof](proof.json)

The linkage of three window slots is verified from parameter writes and zeroing through the `EnumThreadWindows` callback and final reads. The focus counter is matched by a write and two reads around `SendMessageA`. The `WakeMainThread` reference points to a method-field and borrowed-`Self` pair. `InitProcs` verifies the `GetModuleHandleA` and `GetProcAddress` string arguments for optional Win32 APIs. All slots continue using original storage and initialization. `TApplication.CreateHandle` is deferred pending an independent proof of its native entry point.

Running `verify.py` via a guarded run compiles a fresh carrier and checks MAP, ABI, CFG, and full replay. The planned post-edit test uses a working copy of the project, a [full build](../../recovered/README.md), an owned process, and tests for focus switching, displaying a transparent form, and waking the main thread. These behavioral checks remain open.
