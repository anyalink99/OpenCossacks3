# Script block lifetime and child scopes

Six installed complete Pascal bodies / **341 instruction bytes**:204 indexed,
137 outside the historical index. Constructors initialize the104-byte native
block and its owned child list, NewChild attaches a new nested block, ChildAt
provides indexed access, Notify propagates object notifications, and Destroy
releases the block. No data, metadata, factory stub or runtime identity earns
source credit.

TProgramBlock derives from the actual recovered C3DescriptorCore.TCompileType,
with Children at+60 and ProgramObject at+64. Its original virtual constructor
allocates a36-byte TDSBaseObjectList with OnlyOwned=True, then invokes the
accepted base constructor. CreateBlock sets ProgramObject before invoking the
accepted function constructor with empty name/flags and the supplied owner.
NewChild shares the program pointer and calls virtual slot+58 after construction.
ChildAt delegates indexing to the accepted list operation; it adds no bounds
policy. The existing recovered frame allocator already binds to this same
ChildAt VA, so the mixed build now supplies that dependency from this source.

Notify removes a block value from Children, forwards the notification to the
program and then calls the accepted inherited Notify. This native sequence is
not gated on a newly invented notification code or nil-program guard. Destroy
calls the inherited destructor **before** cleaning Children, preserving the
original order. It does not introduce additional initialization or rollback.

The main manifest binds both constructors, destruction and notifications to
the original native class/VMT; the carrier's VMT is never installed. The
factory-only TBlockListFactory names the original list class unambiguously and
calls its already accepted constructor. Its exception boundary body is never
installed or credited. All referenced base/list bodies are already accepted
source; they receive no duplicate credit. The original class metadata, allocator,
runtime exception machinery, empty flags cell and unrecovered block operations
remain native dependencies. This increment removes six original code bodies,
including the constructor/destructor omitted by the old index.

[Ownership, proof and measured probe outcomes](../../experiments/ds-block-scope-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-block-scope-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. Supported source changes concern child creation,
notification and teardown policy. Test any behavior change in an experimental
full EXE with owned nested-block fixtures, checking owner-filtered child lifetime,
notification propagation and frame allocation. The baseline path rejects changed
bytes. Source-edit, CPU execution, game runtime and malformed/reentrant input
behavior remain **pending**. Lexical declaration builders and complete compiler
readiness remain open; coverage is not subsystem completion.
