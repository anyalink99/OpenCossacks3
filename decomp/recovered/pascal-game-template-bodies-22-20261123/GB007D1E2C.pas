unit GB007D1E2C;
interface
type
TW007D1E2C_0 = class;
TV007D1E2C = class;
TW007D1E2C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV007D1E2C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW007D1E2C_0;
  function sub_007D1E2C: Integer;
end;
implementation
function TV007D1E2C.sub_007D1E2C: Integer;
begin
  Result := (FC.FC - 1);
end;
end.
