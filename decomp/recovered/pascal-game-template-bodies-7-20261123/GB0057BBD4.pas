unit GB0057BBD4;
interface
type
TV0057BBD4 = class(TObject) Pad0: array[0..87] of Byte; FItem: Pointer;  function sub_0057BBD4: Pointer; end;
function dep_00492324(A: Pointer): Pointer;
implementation
function dep_00492324(A: Pointer): Pointer;
begin Result := nil; end;
function TV0057BBD4.sub_0057BBD4: Pointer;
begin if FItem <> nil then Result := dep_00492324(FItem) else Result := nil; end;
end.
