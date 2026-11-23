unit GB0075D108;
interface
type
TV0075D108 = class;
TW0075D108 = class;
TV0075D108 = class(TObject) FX: TW0075D108; function sub_0075D108(B: Pointer): TObject; end;
TW0075D108 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW0075D108.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV0075D108.sub_0075D108(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
