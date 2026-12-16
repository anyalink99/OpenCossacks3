# Delphi Remote COM Activation

One body of 338 bytes, including 14 bytes of epilogue and `finally` handling
beyond the historical index boundary. [Boundaries](forecast.json) · [Proofs](proof.json)

`CreateRemoteComObject` checks `CoCreateInstanceEx` availability, compares
the machine name, and sets context flags. The `MultiQI` record holds one
managed `IUnknown` at offset 4. After the call, the function checks both the
overall HRESULT and the interface HRESULT, then returns the reference to the caller.
The proof covers both cleanup exits, GUID, record type,
error resource, and the dynamically loaded Ole32 function pointer.

Function loading and interface-management RTL use existing
bindings. After editing, build the [full EXE](../../recovered/README.md)
and test in a separate environment: local machine, test remote
server, missing API, and interface retrieval failure.
Edit and execution tests are pending.
