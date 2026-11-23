unit GB007FFD18;
interface
type
TW007FFD18_0 = class;
TW007FFD18_1 = class;
TV007FFD18 = class;
TW007FFD18_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW007FFD18_1 = class(TObject)
  procedure dep_00424EEC;
end;
TV007FFD18 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007FFD18_1;
  procedure sub_007FFD18(A: TW007FFD18_0);
end;
implementation
procedure TW007FFD18_1.dep_00424EEC;
begin end;
procedure TV007FFD18.sub_007FFD18(A: TW007FFD18_0);
begin
  if A = nil then Exit;
  A.F10 := 0;
  F30.dep_00424EEC;
end;
end.
