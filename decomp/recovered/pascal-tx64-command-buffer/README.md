# TX64 command-buffer operations

Six complete installed Pascal bodies / **318 indexed instruction bytes**:
Grow50, Clear6, AppendCommands11, InsertCommands115, Append93 and Put43.
No new data or runtime identity bytes are credited.

`TCommandBufferView` borrows the native16-byte TX64_Commands object. Its dynamic
array of real `DsCodegen.TCommand` values is at+4 and logical Count at+8;
Native0C remains uninterpreted and untouched. A command is57 unmanaged bytes,
including two25-byte arguments. Full copies preserve every field and padding
byte; there are no managed command elements requiring reference-count copying.
The original object owns its array. Do not instantiate, copy, destroy or free
objects through these borrowed views; source class VMTs are never installed.

Grow preserves `High(Commands) <= Requested`, allocating Requested+512 elements.
This is the original inclusive, early-growth condition, not a Length check.
Clear resets only Count and retains the allocation. InsertCommands grows,
moves the tail with overlap-safe System.Move, copies the source's complete
records and increments Count. Its original guard checks source nonnil and
Index<=Count; it adds no nonnegative-index or self-insertion policy. Put
separately requires0<=Index<Count and copies57 bytes using the compiler's
14-dword copy plus one-byte tail. AppendCommands delegates to insertion at Count.

Append accepts an instruction descriptor only when its expected left/right
kind bytes at+D/+13 match the two argument kinds. Without a descriptor,
nonzero command Kind identifies an accepted pseudo-command. It grows as needed,
increments Count, then calls Put; it preserves the original ordering and adds
no rollback policy. The descriptor view covers20 bytes of the native28-byte
TX64_Mnemonic and does not assert ownership or meaning for its unmodeled fields.

Native compiler/program preparation now reaches these source operations through
their explicit bindings. The deferred705-byte prologue pass remains native,
but its append dependency is now source. The existing accepted command/argument
initializers are reused without duplicate credit.

Remaining dependencies: native object construction/destruction, Delphi dynamic
array allocator, System.Move runtime, mnemonic construction and matching, and
the original array RTTI. Grow loads the existing cell00528EF4 pointing to
descriptor00528EF8; both source/native descriptors are checked as kind17,
57-byte elements, no managed element type. The current reviewed source-data
frontend installs only its existing Single binding, so arbitrary RTTI is not
installable by this increment. The next data step needs an explicit generated
RTTI owner, relocation/initializer proof and a supported data installation path;
retaining this descriptor gives zero data credit.

[Fresh proofs, ABI and ownership](../../experiments/tx64-command-buffer-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-command-buffer-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. For intentional edits, use a separate experimental
project, build its full EXE and exercise capacity boundaries, insert/move order,
command validation and actual generated code using owned fixtures/processes.
The exact-baseline path rejects changed bytes. Source-edit, CPU execution and
game runtime are **pending**. Baseline byte equality proves no behavior test.
