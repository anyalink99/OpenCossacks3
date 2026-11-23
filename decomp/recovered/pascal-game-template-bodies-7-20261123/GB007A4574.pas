unit GB007A4574;
interface
type
TV007A4574 = class(TObject) Pad0: array[0..3] of Byte; FItem: Pointer;  function sub_007A4574: Pointer; end;
function dep_007A4B20(A: Pointer): Pointer;
implementation
function dep_007A4B20(A: Pointer): Pointer;
begin Result := nil; end;
function TV007A4574.sub_007A4574: Pointer;
begin if FItem <> nil then Result := dep_007A4B20(FItem) else Result := nil; end;
end.
