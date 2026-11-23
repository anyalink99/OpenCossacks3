unit GB007A2D58;
interface
type
TV007A2D58 = class;
TW007A2D58_1 = class;
TV007A2D58 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A29A0(P0: TObject);
  procedure sub_007A2D58(A: TW007A2D58_1);
end;
TW007A2D58_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
end;
TC007A2450 = class(TW007A2D58_1) end;
implementation
procedure TV007A2D58.dep_007A29A0(P0: TObject);
begin end;
procedure TV007A2D58.sub_007A2D58(A: TW007A2D58_1);
begin
  dep_007A29A0(A);
  if not (A is TC007A2450) then Exit;
  F18 := A.F18;
end;
end.
