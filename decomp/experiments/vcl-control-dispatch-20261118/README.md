# Delphi control properties and action dispatch

Fourteen editable Controls methods contribute 774 unique source bytes,
including 441 outside the historical index. They cover action lookup and
dispatch, property change notifications, component assignment and size
constraints, canvas cleanup, window painting and hint message filtering.

The [contract](contract.json) identifies the native owners by their VMT
slots. The [proof](proof.json) checks the compiled class sizes, virtual
entries, independent call bindings, full CFG and exact replay. The control
borrows the action from its existing link. Control-specific size constraints
and the control canvas retain their VCL ownership. Window messages and
device contexts still use the surrounding framework and platform APIs.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-control-dispatch-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier stores source, DLL, MAP, compiler log and proof
in `.local/vcl-control-dispatch`. For an intentional edit, isolate the
source and layer, refresh the affected contract and proof, then follow
[CONTRIBUTING.md](../../../CONTRIBUTING.md) to build the full EXE. An owned
fixture can exercise action delegation, constraint assignment, painting and
hint messages. Source-edit, fixture and engine runtime checks are pending.
