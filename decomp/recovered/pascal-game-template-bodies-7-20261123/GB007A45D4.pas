unit GB007A45D4;
interface
type
TV007A45D4 = class;
TW007A45D4 = class;
TV007A45D4 = class(TObject) FX: TW007A45D4; function sub_007A45D4(B: Pointer): TObject; end;
TW007A45D4 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW007A45D4.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV007A45D4.sub_007A45D4(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
