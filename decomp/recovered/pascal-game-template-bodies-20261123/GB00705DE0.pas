unit GB00705DE0;
interface
type
TV00705DE0 = class(TObject) Pad0: array[0..71] of Byte; FItem: Pointer;  function sub_00705DE0: Pointer; end;
function dep_00710260(A: Pointer): Pointer;
implementation
function dep_00710260(A: Pointer): Pointer;
begin Result := nil; end;
function TV00705DE0.sub_00705DE0: Pointer;
begin if FItem <> nil then Result := dep_00710260(FItem) else Result := nil; end;
end.
