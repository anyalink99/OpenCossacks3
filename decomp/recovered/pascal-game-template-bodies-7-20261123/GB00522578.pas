unit GB00522578;
interface
type
TV00522578 = class;
TW00522578 = class;
TV00522578 = class(TObject) FX: TW00522578; function sub_00522578(B: Pointer): TObject; end;
TW00522578 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00522578.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00522578.sub_00522578(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
