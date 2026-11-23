unit GB007708B8;
interface
type
TV007708B8 = class;
TW007708B8_1 = class;
TW007708B8_2 = class;
TV007708B8 = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: TW007708B8_1;
  procedure sub_007708B8(A: TW007708B8_2; B: Integer);
end;
TW007708B8_1 = class(TObject)
  function dep_00863C3C(P0: Integer): Integer;
end;
TW007708B8_2 = class(TObject)
  Pad0: array[0..379] of Byte;
  F180: Integer;
end;
implementation
function TW007708B8_1.dep_00863C3C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV007708B8.sub_007708B8(A: TW007708B8_2; B: Integer);
begin
  if Pointer(A) = nil then Exit;
  if Pointer(F2C0) = nil then Exit;
  A.F180 := F2C0.dep_00863C3C(B);
end;
end.
