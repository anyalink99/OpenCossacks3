unit GB007A2A40;
interface
type
TW007A2A40_0 = class;
TV007A2A40 = class;
TW007A2A40_0 = class(TObject)
  procedure dep_00846A88(const P0: AnsiString);
end;
TV007A2A40 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A2734(P0: TObject);
  procedure sub_007A2A40(A: TW007A2A40_0);
end;
implementation
procedure TW007A2A40_0.dep_00846A88(const P0: AnsiString);
begin end;
procedure TV007A2A40.dep_007A2734(P0: TObject);
begin end;
procedure TV007A2A40.sub_007A2A40(A: TW007A2A40_0);
begin
  if A = nil then Exit;
  dep_007A2734(A);
  A.dep_00846A88(F18);
end;
end.
