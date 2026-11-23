unit GB0055B870;
interface
type
TV0055B870 = class;
TW0055B870 = class;
TV0055B870 = class(TObject) FX: TW0055B870; function sub_0055B870(B: Pointer): TObject; end;
TW0055B870 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW0055B870.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV0055B870.sub_0055B870(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
