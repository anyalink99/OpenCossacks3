unit GB00705DF4;
interface
type
TV00705DF4 = class(TObject) Pad0: array[0..71] of Byte; FItem: Pointer;  function sub_00705DF4: Pointer; end;
function dep_00710268(A: Pointer): Pointer;
implementation
function dep_00710268(A: Pointer): Pointer;
begin Result := nil; end;
function TV00705DF4.sub_00705DF4: Pointer;
begin if FItem <> nil then Result := dep_00710268(FItem) else Result := nil; end;
end.
