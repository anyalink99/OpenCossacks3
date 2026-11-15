# RTL128: exact TObject interface lookup

One editable Pascal body at00404628:142 indexed bytes plus16 canonical finally
bytes. The original Delphi7 interface lookup algorithm uses an explicit TObject
argument and an absolute local pointer alias, preserving the observed native
stack slot and register allocation. No inline ASM or byte container earns credit.

The TObject/IInterface metadata, interface table and implementation getter remain
native APIs. InterfaceEntry points to borrowed RTTI; it is never allocated or
freed. Output interface references preserve AddRef/copy/clear semantics. The
InvokeImplGetter carrier is not installed or counted; its ABI is independently
checked against the original source and complete identical compiler/runtime body.

Run python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-rtl-128/verify.py.
The recovered project freshly builds pascal-fast-rtl-128/RuntimeProbe128.dpr.
For intentional interface ownership changes, update the ABI proof and run owned
QueryInterface/AddRef/Release fixtures; those edit/runtime stages are pending.
Only the unchanged original body and linkage are claimed here. Native RTTI and
managed-interface runtime prevent standalone use until their ownership is moved.
