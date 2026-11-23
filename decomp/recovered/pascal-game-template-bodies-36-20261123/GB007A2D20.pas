unit GB007A2D20;
interface
type
TV007A2D20 = class;
TW007A2D20_1 = class;
TV007A2D20 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A28AC(P0: TObject);
  procedure sub_007A2D20(A: TW007A2D20_1);
end;
TW007A2D20_1 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
implementation
procedure TV007A2D20.dep_007A28AC(P0: TObject);
begin end;
procedure TW007A2D20_1.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TV007A2D20.sub_007A2D20(A: TW007A2D20_1);
begin
  dep_007A28AC(A);
  A.dep_008971C4('CameraName', F18);
end;
end.
