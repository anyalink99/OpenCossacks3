unit GB0071D89C;
interface
type
TV0071D89C = class(TObject) Pad0: array[0..11] of Byte; FItem: Pointer;  function sub_0071D89C: Pointer; end;
function dep_007101F8(A: Pointer): Pointer;
implementation
function dep_007101F8(A: Pointer): Pointer;
begin Result := nil; end;
function TV0071D89C.sub_0071D89C: Pointer;
begin if FItem <> nil then Result := dep_007101F8(FItem) else Result := nil; end;
end.
