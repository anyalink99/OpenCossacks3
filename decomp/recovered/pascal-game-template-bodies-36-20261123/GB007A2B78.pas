unit GB007A2B78;
interface
type
TV007A2B78 = class;
TW007A2B78_1 = class;
TV007A2B78 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A29A0(P0: TObject);
  procedure sub_007A2B78(A: TW007A2B78_1);
end;
TW007A2B78_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
end;
TC007A24DC = class(TW007A2B78_1) end;
implementation
procedure TV007A2B78.dep_007A29A0(P0: TObject);
begin end;
procedure TV007A2B78.sub_007A2B78(A: TW007A2B78_1);
begin
  dep_007A29A0(A);
  if not (A is TC007A24DC) then Exit;
  F18 := A.F18;
end;
end.
