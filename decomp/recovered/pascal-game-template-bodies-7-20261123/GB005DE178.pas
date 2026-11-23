unit GB005DE178;
interface
type
TV005DE178 = class;
TW005DE178 = class;
TV005DE178 = class(TObject) FX: TW005DE178; function sub_005DE178(B: Pointer): TObject; end;
TW005DE178 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW005DE178.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV005DE178.sub_005DE178(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
