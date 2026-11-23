unit GB007A26F8;
interface
type
TV007A26F8 = class(TObject) Pad0: array[0..11] of Byte; FItem: Pointer;  function sub_007A26F8: Pointer; end;
function dep_007A4574(A: Pointer): Pointer;
implementation
function dep_007A4574(A: Pointer): Pointer;
begin Result := nil; end;
function TV007A26F8.sub_007A26F8: Pointer;
begin if FItem <> nil then Result := dep_007A4574(FItem) else Result := nil; end;
end.
