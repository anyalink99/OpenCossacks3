# OSW recursive copying and extended node lookup

This increment installs six complete Pascal bodies in recovered/project.json:

| Entry | API | Full bytes |
| --- | --- | ---: |
| 00895358 | EnumIndex | 62 |
| 00895398 | EnumNode | 80 |
| 0089554C | NodeEnabled | 43 |
| 00895B5C | TOSWNodeMethods.FindExtended | 498 |
| 00898270 | TOSWNodeMethods.CopyFrom | 99 |
| 0089AF80 | HasChar | 64 |

The total is 846 full bytes: 830 indexed plus 16 independently owned cleanup
bytes. Full native/compiler code, MAP extents, closed CFGs, relocation proofs,
retained boundaries and metadata are archived in the
[experiment](../../experiments/object-graph-06/README.md).

## API and ownership

TOSWNodeMethods is a borrowed method view on the original 28-byte
TOSWParserStruct. It adds no fields and grants no allocation, managed copying or
freeing authority. Construct and destroy owned nodes through the preceding
[graph module](../pascal-osw-graph/README.md). Parent and Parser are borrowed;
children and reference metadata are owned. No new VMT is installed.

CopyFrom(nil,...) does nothing. CopyFrom(Source,True) recursively merges Source's
children into the receiver without changing the receiver's name/value.
CopyFrom(Source,False) finds/creates Source.Name under the receiver, copies Value,
then recursively merges children. An empty source name selects the receiver.
It does not clear existing children or copy Reference metadata. Name collisions
reuse the existing path; '*' follows the existing append-new-node rule. New
descendants belong to the destination parser and do not alias source nodes.
Managed strings use reference counting; subsequent value assignments are independent.
Cycles, copying a tree into itself/its descendants, nil receivers
and ownership transfers are outside the verified contract.

FindExtended searches children by case-insensitive names and recursively handles
dotted paths. It uses the native list's count/item API. The first matching name
wins. Boundary spaces/tabs trigger Trim only when the entire string has length
greater than one. A name suffix [n] can select a child of the named node; an
out-of-range or negative suffix preserves the named node. A direct [n] selects
the receiver's nth child; once that direct selection succeeds, any dotted suffix
is ignored by the original routine. Empty names/paths and malformed bracket
syntax are not interchangeable with receiver selection.

Bracket extraction remains the retained native 0089B208 operation. IndexHook is
an explicit compiler-fixture boundary, never installed into the EXE. Owned tests
model conventional single numeric brackets only; they do not establish the
native parser's richer comma/range/malformed syntax. NextChar is another retained
native boundary (0089AF7C), with a one-byte pointer-increment fixture model.

EnumIndex takes an open array of AnsiString, searches from High down to zero with
SameText, and returns Default on failure. Duplicate names select the last match.
It does not trim the key. EnumNode first requires a non-nil enabled node:
NodeEnabled checks Value='1' or case-insensitive Value='true', without trimming.
Disabled/nil input returns False and preserves Index. Enabled input sets Index
to -1, searches Node.Name and returns whether the resulting index is nonnegative.
The receiver owns its strings; enumeration borrows the array and node.

HasChar scans AnsiString bytes, first skipping leading bytes 01..20 hexadecimal,
then stopping at the first NUL. It compares bytes exactly without case folding.
It can find a whitespace byte later in the string but cannot find NUL itself.
This is not equivalent to Pos over the full managed string.

## Validation and remaining native scope

SearchChecks executes 347 owned checks: all 256 possible single-byte inputs,
embedded NUL/leading whitespace, enum defaults/duplicates/enabled state,
name/index/dotted lookup, deep copy/merge ownership, independence after source
mutation and a binary roundtrip through the preceding recovered node codec.
The native bracket parser uses the explicit model described above; list storage
uses the preceding compiler fixture implementation. No game process runs.

The fresh verifier also compares all 13 used stock RTL callees over their complete
named MAP spans and rejects 22 damaged proofs/bindings/cleanup ownership cases.
The full unedited EXE matches the pinned baseline. The edit demonstration changes
EnumNode's enabled-but-unknown sentinel from -1 to -2 in an owned copy, proves
one expected EXE operand byte changes and passes 347 revised fixture checks.
This supports edits within the fixed layouts/body extents.

IsIndexedName 008953E8, outer parser lookup 00899F88 and outer binary writer
00899E8C remain unaccepted. The first two retain register/argument-order
differences; the writer retains a full-body difference and an unestablished
return value. They receive no source credit. OSW/save/load is not complete and
these fixtures are not engine save/load or rendering validation.

## Reproduce

From a claimed worktree:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-06/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-06/edit_demo.py --project .local/e6-new
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/validate_short.py --claim CLAIM_UUID --storage C:/cossacks-deep/w
```

Use a fresh short owned project name on retry. The previous short-storage driver
uses unchanged Repository.validate and every registered mandatory check; it
avoids the pinned Delphi compiler's long-source-path fault. Compiler products,
logs, raw attempts and timing journal remain local and ignored.
