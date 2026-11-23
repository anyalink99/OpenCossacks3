unit GB00575C38;
interface
type
TV00575C38 = class;
TW00575C38 = class;
TV00575C38 = class(TObject) FX: TW00575C38; function sub_00575C38(B: Pointer): TObject; end;
TW00575C38 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00575C38.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00575C38.sub_00575C38(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
