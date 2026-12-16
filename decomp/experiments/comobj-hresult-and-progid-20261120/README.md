# Delphi COM Errors and ProgID Conversion

Three bodies totaling 139 bytes from `ComObj.pas`. [Boundaries](forecast.json) · [Proofs](proof.json)

`ProgIDToClassID` passes a UTF-16 string to `CLSIDFromProgID` and frees
the temporary string. `OleCheck` inspects HRESULT. On failure, `OleError`
constructs `EOleSysError` with the same HRESULT and hands control to the RTL.
Verified the Win32 converter name, signed HRESULT check, exception class, and
constructor arguments.

The exception constructor and Ole32 retain existing bindings.
After editing, build the [full EXE](../../recovered/README.md) and test
in an isolated COM scenario: known and unknown ProgID, positive
and negative HRESULT, and temporary string release.
Edit and execution tests are pending.
