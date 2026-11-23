unit GB007A26E4;
interface
type
TV007A26E4 = class(TObject) Pad0: array[0..11] of Byte; FItem: Pointer;  function sub_007A26E4: Pointer; end;
function dep_007A4564(A: Pointer): Pointer;
implementation
function dep_007A4564(A: Pointer): Pointer;
begin Result := nil; end;
function TV007A26E4.sub_007A26E4: Pointer;
begin if FItem <> nil then Result := dep_007A4564(FItem) else Result := nil; end;
end.
