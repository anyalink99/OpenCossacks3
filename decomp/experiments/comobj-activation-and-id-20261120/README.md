# Delphi COM Object Creation and Identifier Conversion

Three bodies totaling 121 bytes from reference `ComObj.pas`. [Boundaries](forecast.json) · [Proofs](proof.json)

`CreateComObject` invokes Ole32 with `IUnknown` and local creation flags.
`GUIDToString` and `ClassIDToProgID` convert the identifier into a
Delphi string and release the Ole32-allocated string via `CoTaskMemFree`.
Boundaries are confirmed by the native index, while names and Win32 roles
are matched against already verified calls from `TOleServer.GetServer`.

`ComActivationProbe.dpr` retains the bodies for fresh compilation and MAP.
The Delphi reference snapshot remains the source of this copy. Ole32
library calls, `OleCheck`, and exception construction continue using
existing bindings.

After editing `ComObj.pas`, build the [full EXE](../../recovered/README.md)
and test local COM instance creation, conversion of registered and
unknown CLSIDs, and error handling in a separate environment.
Edit and execution tests are pending.
