unit GB00883180;
interface
type
TV00883180 = class;
TW00883180 = class;
TV00883180 = class(TObject) Pad0: array[0..71] of Byte; FX: TW00883180; function sub_00883180(B: Pointer): TObject; end;
TW00883180 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00883180.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00883180.sub_00883180(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
