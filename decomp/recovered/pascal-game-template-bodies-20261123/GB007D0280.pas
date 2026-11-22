unit GB007D0280;
interface
type
TV007D0280 = class(TObject) Pad0: array[0..195] of Byte; FItem: Pointer;  function sub_007D0280: Pointer; end;
function dep_008460AC(A: Pointer): Pointer;
implementation
function dep_008460AC(A: Pointer): Pointer;
begin Result := nil; end;
function TV007D0280.sub_007D0280: Pointer;
begin if FItem <> nil then Result := dep_008460AC(FItem) else Result := nil; end;
end.
