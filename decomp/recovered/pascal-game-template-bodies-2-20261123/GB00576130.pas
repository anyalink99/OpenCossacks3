unit GB00576130;
interface
type
TV00576130 = class;
TW00576130 = class;
TV00576130 = class(TObject) FX: TW00576130; function sub_00576130(B: Pointer): TObject; end;
TW00576130 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00576130.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00576130.sub_00576130(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
