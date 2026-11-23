unit GB007E6E98;
interface
type
TV007E6E98 = class;
TW007E6E98 = class;
TV007E6E98 = class(TObject) FX: TW007E6E98; function sub_007E6E98(B: Pointer): TObject; end;
TW007E6E98 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW007E6E98.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV007E6E98.sub_007E6E98(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
