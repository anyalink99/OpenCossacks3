# TX64 mnemonic-name groups

Two installed complete Pascal bodies / **117 indexed instruction bytes**:
FindGroup63 and GroupFor54. No data, constructor anchor or RTL identity bytes
receive source credit. Native operand-overload resolution calls the recovered
GroupFor through its existing VA, so this increment is connected to the main
compiler and command generation rather than a separate research library.

FindGroup searches groups in reverse order using SysUtils.SameText and returns
the last matching name group. The existing complete35-byte RTL identity proves
the case-insensitive comparison; this assembler RTL service remains native and
is not credited as recovered Pascal. GroupFor preserves the original side
effect: a missing name creates an empty group and records it in the existing
native collection. It does not create an instruction overload.

The library view is8 bytes, with Groups at+4. A group is12 bytes: managed
AnsiString Name at+4 and overload-list pointer at+8. Fresh real types and native
metadata verify these extents, including the managed string field. Source
constructor anchors always bind to original class cell0052202C/VMT00522078 and
constructor00522108. The compiled source VMT is never allocated or installed.
Do not instantiate, copy or free these views as independent owning objects;
string reference counting, collection behavior and destruction remain native.
The source only preserves the original construction/registration calls.

The28-byte mnemonic view separates its5-byte encoding shape and two6-byte
operand patterns. Kind/width offsets+D/+F/+13/+15 agree with native resolution
and validation. Unmodeled fields retain neutral names; no opcode table,
descriptor initialization or parser is credited. The attempted Resolve body
remains native after132/128-byte probes versus125 and is outside this API.

The group constructor code is now [recovered separately](../pascal-tx64-mnemonic-lifetime/README.md).
Remaining boundaries are native allocation/metadata, group destruction, collection add/item
operations, native overload resolver and definition parser, library lifetime,
opcode/name data and RTL. The child TDSList constructor and collection lifetime are the next lifecycle
boundaries; source-edit/runtime remain pending. [Proof and deferred evidence](../../experiments/tx64-mnemonics-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-mnemonics-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. An intentional name-policy edit needs a
separate experimental project/full EXE and owned fixtures covering case variants,
duplicates, missing names and native group cleanup. The baseline path rejects
changed bytes. Source-edit, CPU execution and game runtime are **pending**;
static replay and metadata checks are not a behavior demonstration.
