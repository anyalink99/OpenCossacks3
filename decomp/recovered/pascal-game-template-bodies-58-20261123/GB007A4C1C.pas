unit GB007A4C1C;
interface
type
TW007A4C1C_0 = class;
TV007A4C1C = class;
TW007A4C1C_0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Byte;
end;
TV007A4C1C = class(TObject)
  function dep_007A4B94: TW007A4C1C_0;
  function sub_007A4C1C: Byte;
end;
implementation
function TV007A4C1C.dep_007A4B94: TW007A4C1C_0;
begin Result := nil; end;
function TV007A4C1C.sub_007A4C1C: Byte;
begin
  if Pointer(dep_007A4B94) <> nil then begin
Result := dep_007A4B94.F20;
Exit;
end;
  Result := 0;
end;
end.
