unit GB007FFCF0;
interface
type
TW007FFCF0_0 = class;
TV007FFCF0 = class;
TW007FFCF0_2 = class;
TW007FFCF0_0 = class(TObject)
  function dep_00424DAC(P0: TObject): Integer;
  procedure dep_00424BA4(P0: TObject);
end;
TV007FFCF0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007FFCF0_0;
  procedure sub_007FFCF0(A: TW007FFCF0_2);
end;
TW007FFCF0_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV007FFCF0;
end;
implementation
function TW007FFCF0_0.dep_00424DAC(P0: TObject): Integer;
begin Result := 0; end;
procedure TW007FFCF0_0.dep_00424BA4(P0: TObject);
begin end;
procedure TV007FFCF0.sub_007FFCF0(A: TW007FFCF0_2);
begin
  if Pointer(A) = nil then Exit;
  if F30.dep_00424DAC(A) >= 0 then Exit;
  F30.dep_00424BA4(A);
  A.F10 := Self;
end;
end.
