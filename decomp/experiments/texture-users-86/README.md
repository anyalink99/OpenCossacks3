# Texture users 86: bounded timing increment

Two functions, 9 bytes each, complete Pascal/MAP/CFG proofs, no outside-index
bytes. The original index bounds both functions independently. Existing strict
checkers perform body comparison, replay linking and CFG/relocation validation.
The inter-function alignment bytes are excluded from the source intervals.

The compiler sees the real `Classes.TCollectionItem` and `Classes.TList` types.
A source-built probe checks the field offset, pointer width, partial view span,
nil/duplicate/absent-pointer forwarding and guards using real fixture RTL lists.
Corruption tests reject changed offsets/opcodes, truncation, MAP cuts, wrong
callee bindings, foreign ownership and models overlapping selected code.

The native callees at `00424BA4` and `00424EEC` remain address-bound runtime
services and earn no source credit. Their native entry bytes are pinned as
boundary evidence. Carrier initializers, VMTs and helper programs are excluded
from installation. Both 9-byte selected methods are installed in the main
recovered project, independently of the old archive lookup's compile-only stubs.

The mapped-image edit fixture delegates those two native list services to real
fixture `TList` instances. It checks register/stack/FS preservation, exact call
arguments, list order and duplicate/nil behavior, receiver guards and whole mapped
image byte preservation. The existing material caller's subscription flag is
changed from Registered to Notify, preserving its layout and reference set;
both newly restored adapters stay unchanged and are called by that actual edited
107-byte method. A 24-case matrix observes different registration behavior.
Growing the 9-byte adapters is unsupported by the current fixed-slot linker;
the failed exploratory attempt is recorded only in the private timing journal.
No natural game/renderer or native owner lifecycle completion is claimed. See
the recovered module guide for editing commands.
