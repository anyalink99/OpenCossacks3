# Delphi OLE Automation Dispatch

Six bodies totaling 1,090 bytes from `ComObj.pas`. [Boundaries](forecast.json) · [Proofs](proof.json)

`VarDispInvoke` validates the Variant and prepares the call. `DispatchInvoke`
converts arguments, invokes `IDispatch`, and frees temporary strings.
Verified both nested `finally` blocks, three WideString fields in `EXCEPINFO`,
GUID values, and exception types. The batch also includes two declaration
error handlers, record cleanup, and forwarding HRESULT to `DispCallError`.

`GetIDsOfNames` and `DispCall` keep bindings to the original image due to
ASM. Installing `DispCallError` still requires proving the region between two
reachable ranges. Variant conversion helpers and Win32 COM
remain library dependencies.

After editing, build the [full EXE](../../recovered/README.md) and test
on a probe object: normal invocation, named arguments, WideString conversion
and write-back, name lookup error, and Invoke exception.
Edit and execution tests are pending.
