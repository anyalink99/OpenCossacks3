unit GB007D5A2C;
interface
type
TV007D5A2C = class;
TW007D5A2C = class;
TV007D5A2C = class(TObject) Pad0: array[0..7] of Byte; FX: TW007D5A2C; function sub_007D5A2C(B: Pointer): TObject; end;
TW007D5A2C = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW007D5A2C.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV007D5A2C.sub_007D5A2C(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
