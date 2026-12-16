# Delphi Classes Thread Synchronization and Global Components

Seven bodies from [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas) are enabled. They create the synchronization event, wait for thread completion, invoke the termination handler, and maintain the callback list for global component lookups.

A fresh build produces Pascal and MAP. Verification covers full CFGs, native intervals, and relocations to byte equality. `MainThreadID` is traced to `GetCurrentThreadId`, the event to `CreateEventA`, and the critical section to the 32-bit Windows definition. The component list preserves the `TList` type, and wait/synchronization overloads are confirmed by ABI and bodies.

The manifest wires the bodies into the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Owners of system handles, the list, and global fields are preserved. Edit and behavior tests remain pending.
