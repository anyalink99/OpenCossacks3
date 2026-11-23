unit GB0052E9D8;
interface
type
TV0052E9D8 = class;
TW0052E9D8 = class;
TV0052E9D8 = class(TObject) FX: TW0052E9D8; function sub_0052E9D8(B: Pointer): TObject; end;
TW0052E9D8 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW0052E9D8.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV0052E9D8.sub_0052E9D8(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
