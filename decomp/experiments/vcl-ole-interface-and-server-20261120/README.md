# VCL OLE Event Interface and Server Selection

Two bodies totaling 427 bytes from `OleServer.pas`. [Bounds](forecast.json) · [Proof](proof.json)

`TServerEventDispatch.QueryInterface` matches an IID and returns a supported
interface. The QueryInterface slot is confirmed by the `IDispatch` table and
the thunk that restores the Self pointer. `TOleServer.GetServer` chooses
between creating a local instance, attaching to a running object, or connecting
remotely. Ownership is confirmed by the `TOleServer` virtual slot.

COM queries use existing Ole32, ComObj, and RTL bindings. The proof verifies
the interface GUID, HRESULT handling, error resource, exception class, and
call arguments at the COM boundary. Dynamic `CoCreateInstanceEx` is matched
by named resolution in Ole32.

After editing, build the [full EXE](../../recovered/README.md) and verify in an
isolated environment querying a supported and unknown IID, local creation,
falling back from a missing running object to creation, and releasing the
reference. The remote variant requires a separate test COM server.
Edit and runtime checks are pending.
