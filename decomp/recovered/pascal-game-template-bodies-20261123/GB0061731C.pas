unit GB0061731C;
interface
type
TV0061731C = class(TObject) Pad0: array[0..3] of Byte; FItem: Pointer;  function sub_0061731C: Pointer; end;
function dep_00618024(A: Pointer): Pointer;
implementation
function dep_00618024(A: Pointer): Pointer;
begin Result := nil; end;
function TV0061731C.sub_0061731C: Pointer;
begin if FItem <> nil then Result := dep_00618024(FItem) else Result := nil; end;
end.
