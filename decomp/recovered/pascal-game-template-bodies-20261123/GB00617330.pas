unit GB00617330;
interface
type
TV00617330 = class(TObject) Pad0: array[0..3] of Byte; FItem: Pointer;  function sub_00617330: Pointer; end;
function dep_0061804C(A: Pointer): Pointer;
implementation
function dep_0061804C(A: Pointer): Pointer;
begin Result := nil; end;
function TV00617330.sub_00617330: Pointer;
begin if FItem <> nil then Result := dep_0061804C(FItem) else Result := nil; end;
end.
