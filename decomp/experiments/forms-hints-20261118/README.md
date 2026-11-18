# Forms hint routines and BSS queries

The local mixed project installs three routines from the existing pinned Delphi 7
Forms.pas. All three earlier VCL142 probes stopped at native address 0x0090004C.
The first fresh build with independently established bindings reproduced all
272 bytes. [Historical refusals](../official-vcl-142/excluded.json) · [Proof](proof.json).

| Routine | Native VA | Bytes | Role |
| --- | --- | ---: | --- |
| Forms.HintGetMsgHook | 0x0047B008 | 65 | Forwards the message and conditionally asks Application to process a hint. |
| Forms.HookHintHooks | 0x0047B04C | 115 | Conditionally initializes the hook, completion event and thread. |
| Forms.UnhookHintHooks | 0x0047B0C0 | 92 | Releases the hook, signals the event, conditionally waits for the thread, closes the thread handle and clears the corresponding fields. |

## Query any mapped storage interval

From the repository root, with the recovery Python environment active, run

```powershell
python decomp/experiments/forms-hints-20261118/storage_query.py 0x0090004C --width 4
python decomp/experiments/forms-hints-20261118/storage_query.py 0x008F39F0 --width 4 --count 2
```

The result separates bytes present in the file from the zero-filled tail of a
mapped section. `file_offset` is null for a range entirely in BSS. For mixed
ranges it is the start of the on-disk prefix. `initial_values` describes the
mapped bytes before loader relocations and program initialization. The query
lists HIGHLOW operands targeting the interval and decodes candidate owners from
archived native chunks. Accesses through other base addresses or runtime aliases
remain unresolved. The second command reproduces the earlier SetDown data
values (1027, 1026) and reference sites.

## Bindings and remaining dependencies

The fresh MAP names each compiled cell. In both images a store immediately
following the matching imported API places EAX into the corresponding 4-byte
cell. The verifier checks the complete imported thunk against the image import
directory, the relocated store, the source assignment and the named entry.

| Source variable | Native VA | Assignment witness |
| --- | --- | --- |
| HintHook | 0x0090004C | SetWindowsHookEx return in HookHintHooks |
| HintDoneEvent | 0x00900048 | CreateEvent return in HookHintHooks |
| HintThread | 0x00900050 | CreateThread return in HookHintHooks |
| HintThreadID | 0x00900044 | GetCurrentThreadId return at the start of HintMouseThread |

The query reports four reads and two writes to HintHook. The setter saves the
API result at 0x0047B079. The callback passes the stored handle to CallNextHookEx.
Teardown passes the same handle to UnhookWindowsHookEx and clears the cell at
0x0047B0D6. The Win32 handle values are runtime state. All four storage locations,
the callback dependency HintMouseThread, Forms.Application and OS imports retain
their existing ownership. Only the three proved code intervals receive credit.

The verifier checks native index and installed interval ownership, named native
entries against the original IDR export, fresh MAP bounds, complete reachable
CFGs, instruction boundaries, relocation bindings and exact replay. The source
and verifier inputs are pinned. Run `verify.py` through a current guarded run
to reproduce the installed proof with a fresh compiler invocation.

Forms.pas describes these as DLL-specific routines for hint processing. To
exercise a compatible edit, copy the recovered project, edit the relevant
routine in `pascal-vcl-142/Forms.pas` preserving the ABI, instruction layout
and bindings, then run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`.
An owned fixture must reach the DLL-specific path and observe message forwarding,
initialization and teardown before claiming behavior coverage. Source editing,
runtime verification and the aggregate EXE checkpoint are pending for this batch.
