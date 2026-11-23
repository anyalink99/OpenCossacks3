unit GB007A45C0;
interface
type
TV007A45C0 = class(TObject) Pad0: array[0..3] of Byte; FItem: Pointer;  function sub_007A45C0: Pointer; end;
function dep_007A4B30(A: Pointer): Pointer;
implementation
function dep_007A4B30(A: Pointer): Pointer;
begin Result := nil; end;
function TV007A45C0.sub_007A45C0: Pointer;
begin if FItem <> nil then Result := dep_007A4B30(FItem) else Result := nil; end;
end.
