unit GB007A270C;
interface
type
TV007A270C = class(TObject) Pad0: array[0..11] of Byte; FItem: Pointer;  function sub_007A270C: Pointer; end;
function dep_007A4588(A: Pointer): Pointer;
implementation
function dep_007A4588(A: Pointer): Pointer;
begin Result := nil; end;
function TV007A270C.sub_007A270C: Pointer;
begin if FItem <> nil then Result := dep_007A4588(FItem) else Result := nil; end;
end.
