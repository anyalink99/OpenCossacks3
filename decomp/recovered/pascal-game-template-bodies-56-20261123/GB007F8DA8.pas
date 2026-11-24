unit GB007F8DA8;
interface
type
TW007F8DA8_0 = class;
TV007F8DA8 = class;
TW007F8DA8_2 = class;
TW007F8DA8_3 = class;
TW007F8DA8_4 = class;
TW007F8DA8_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV007F8DA8;
  F14: TW007F8DA8_3;
end;
TV007F8DA8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007F8DA8_2;
  Pad1: array[0..11] of Byte;
  F40: Integer;
  procedure sub_007F8DA8(A: TW007F8DA8_0);
end;
TW007F8DA8_2 = class(TObject)
  function dep_00424DAC(P0: TObject): Integer;
  procedure dep_00424BA4(P0: TObject);
end;
TW007F8DA8_3 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007F8DA8_4;
  Pad1: array[0..91] of Byte;
  F100: Pointer;
  F104: TV007F8DA8;
end;
TW007F8DA8_4 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
  procedure dep_004EF2AC(P0: Integer);
  procedure dep_004EF2C0(P0: Integer);
end;
procedure dep_007F8CC8;
implementation
function TW007F8DA8_2.dep_00424DAC(P0: TObject): Integer;
begin Result := 0; end;
procedure TW007F8DA8_2.dep_00424BA4(P0: TObject);
begin end;
procedure TW007F8DA8_4.dep_004EF2AC(P0: Integer);
begin end;
procedure TW007F8DA8_4.dep_004EF2C0(P0: Integer);
begin end;
procedure dep_007F8CC8;
begin end;
procedure TV007F8DA8.sub_007F8DA8(A: TW007F8DA8_0);
begin
  if A = nil then Exit;
  if F30.dep_00424DAC(A) >= 0 then Exit;
  F30.dep_00424BA4(A);
  A.F10 := Self;
  A.F14.FA0.dep_004EF2AC(F40);
  A.F14.FA0.dep_004EF2C0(A.F14.FA0.F3C);
  A.F14.F104 := Self;
  A.F14.F100 := @dep_007F8CC8;
end;
end.
