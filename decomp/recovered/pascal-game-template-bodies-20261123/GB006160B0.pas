unit GB006160B0;
interface
type
TV006160B0 = class(TObject) Pad0: array[0..31] of Byte; FItem: Pointer;  function sub_006160B0: Pointer; end;
function dep_0061731C(A: Pointer): Pointer;
implementation
function dep_0061731C(A: Pointer): Pointer;
begin Result := nil; end;
function TV006160B0.sub_006160B0: Pointer;
begin if FItem <> nil then Result := dep_0061731C(FItem) else Result := nil; end;
end.
