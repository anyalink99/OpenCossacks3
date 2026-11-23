unit GB00576264;
interface
type
TV00576264 = class;
TW00576264 = class;
TV00576264 = class(TObject) FX: TW00576264; function sub_00576264(B: Pointer): TObject; end;
TW00576264 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00576264.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00576264.sub_00576264(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
