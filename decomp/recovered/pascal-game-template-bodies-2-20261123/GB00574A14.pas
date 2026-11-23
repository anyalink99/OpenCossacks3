unit GB00574A14;
interface
type
TV00574A14 = class;
TW00574A14 = class;
TV00574A14 = class(TObject) FX: TW00574A14; function sub_00574A14(B: Pointer): TObject; end;
TW00574A14 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00574A14.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00574A14.sub_00574A14(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
