# Managed mnemonic-name group construction

One complete installed Pascal constructor / **73 indexed instruction bytes**,
at00522108. The source assigns the managed AnsiString Name at+4 and creates
the overload list at+8. Existing source GroupFor now reaches this source body;
the native TDSList constructor remains the next code boundary. No runtime,
class metadata, string data or constructor anchor receives additional credit.

Construction keeps the original class allocation model. The group class is
the original12-byte TX64_LibMnemonics; child list creation loads original cell
00517114/VMT00517160 for the28-byte TDSList. Source factory VMTs are neither
allocated nor installed. The list factory's opaque tail is only an ABI view,
not a supported owning record to allocate, copy or free. Native class metadata,
initialization tables, NewInstance, destruction and list ownership remain.
The original managed-name assignment and exception cleanup ordering are kept.

The existing strict constructor checker proves the conditional allocation
guard, saved allocation flag, ClassCreate/AfterConstruction calls,16 reserved
frame bytes, the exact single FS-unlink and complete return suffix. Every
instruction and branch is retained in the CFG/replay report. A typed PAnsiString
query plus offset/storage queries verify actual source fields; native metadata
independently identifies managed Name at+4.

Masked runtime catalog entries supply names only. Admission additionally checks
complete fresh ClassCreate77 and AfterConstruction14 spans, and reuses the
certified AnyException300 span including its alignment suffix. All three have
unique full normalized native correspondences; every non-address byte and
address-field layout matches. Exact frame stores and handler41/resume46 establish
the exception ABI. These **391 runtime identity bytes are not source credit**.
[Full proof and ownership](../../experiments/tx64-mnemonic-lifetime-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-mnemonic-lifetime-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. An intentional initialization/ownership edit
requires a separate experimental full EXE and owned fixtures covering name
references, list-construction failure and destruction. The baseline path rejects
changed bytes. Source-edit, CPU execution and game runtime are **pending**.
