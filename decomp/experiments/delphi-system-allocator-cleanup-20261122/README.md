# Delphi Allocator Shutdown

Installed 255 unique bytes of `System.UninitAllocator` from [editable GETMEM](../../recovered/pascal-system-allocator-cleanup-profile/getmem.inc). Of these, 248 lie inside the historical index, and seven more belong to the `finally` handler jump and continuation inside the full body.

The routine shuts down the Delphi allocator, frees the small-block table, reserved regions, and descriptor blocks, and then deletes the critical section. Three list nodes are reset to empty state. The original build kept local pointers on the stack; a `{$O-}` region covers only this body in the producer. All other declarations match the pinned System carrier with normalized line endings.

[Proof](proof.json) pins the full CFG with its `finally` handler, detailed MAP, Win32 ABI, and types of eight state references. Exact replay covers all seven handler bytes. Allocator state and called helpers retain their existing owners.

To reproduce, run `verify.py` under an active guarded run with the [interval](cases.json). Test edits in a separate copy by updating the proof and [building a mixed EXE](../../recovered/README.md). In an owned process, allocate and free test blocks and verify clean shutdown. Source editing and in-game execution remain pending.
