# Large VCL Constructors and Child Window Traversal

Four constructors and `FlipChildren` reproduce 2,026 EXE bytes. For each constructor, verified the full allocation/preservation routine, `FS` management, and post-return constants. `FlipChildren` is checked across paired edges entering one cleanup region from both normal flow and `finally` handler. For the window callback, confirmed receiver, `TWndMethod` type, and `Classes.MakeObjectInstance` call.

Verification replays Delphi 7, MAP, full CFG, ABI, relocations, and exact replay. Source-edit and behavior checks remain open.
