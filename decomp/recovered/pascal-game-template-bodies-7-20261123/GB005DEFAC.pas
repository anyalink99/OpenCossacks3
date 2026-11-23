unit GB005DEFAC;
interface
type
TV005DEFAC = class;
TW005DEFAC = class;
TV005DEFAC = class(TObject) FX: TW005DEFAC; function sub_005DEFAC(B: Pointer): TObject; end;
TW005DEFAC = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW005DEFAC.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV005DEFAC.sub_005DEFAC(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
