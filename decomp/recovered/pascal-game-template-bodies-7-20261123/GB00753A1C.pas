unit GB00753A1C;
interface
type
TV00753A1C = class(TObject) Pad0: array[0..15] of Byte; FItem: Pointer;  function sub_00753A1C: Pointer; end;
function dep_007174B4(A: Pointer): Pointer;
implementation
function dep_007174B4(A: Pointer): Pointer;
begin Result := nil; end;
function TV00753A1C.sub_00753A1C: Pointer;
begin if FItem <> nil then Result := dep_007174B4(FItem) else Result := nil; end;
end.
