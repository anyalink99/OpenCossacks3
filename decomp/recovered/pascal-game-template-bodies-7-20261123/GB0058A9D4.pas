unit GB0058A9D4;
interface
type
TV0058A9D4 = class(TObject) Pad0: array[0..55] of Byte; FItem: Pointer;  function sub_0058A9D4: Pointer; end;
function dep_007EB6F0(A: Pointer): Pointer;
implementation
function dep_007EB6F0(A: Pointer): Pointer;
begin Result := nil; end;
function TV0058A9D4.sub_0058A9D4: Pointer;
begin if FItem <> nil then Result := dep_007EB6F0(FItem) else Result := nil; end;
end.
