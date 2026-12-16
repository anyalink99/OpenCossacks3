# Delphi Registry Key Close and Lifecycle

Installed 123 unique bytes from [editable Pascal](../../recovered/pascal-rtl-registry-close/Registry.pas): `TRegistry.CloseKey` (46 bytes inside the historical index) plus initialization and finalization slots (77 bytes outside it).

`TRegistry` owns its current handle and path string. When `LazyWrite` is disabled, the method flushes changes before closing the handle, then clears both handle and path. Registry calls go through `RegFlushKey` and `RegCloseKey` in Advapi32, while Delphi RTL frees the path string. The compiler maintains a unit lifecycle counter and uses `AnsiString` RTTI for the `Values` array on finalization. Bytes of the array itself, type descriptor, and counter remain in native ranges in this batch.

[Proof](proof.json) pins fresh Delphi MAP, call ABI, closed CFG, and exact relocation replay. Startup table structure and relocations confirm ownership of both slots. Verification also matches contents of both strings, array type, and both operations on the counter.

To reproduce, run `verify.py` under an active guarded run with the [interval list](cases.json). For edit verification, alter the flush policy in a separate copy, update the proof, and [build a mixed EXE](../../recovered/README.md). Use a temporary key in an owned test process to check flush, close, and field clearing. Source editing and in-game execution remain pending.
