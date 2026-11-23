unit GB007A2B3C;
interface
type
TV007A2B3C = class;
TW007A2B3C_1 = class;
TV007A2B3C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A28AC(P0: TObject);
  procedure sub_007A2B3C(A: TW007A2B3C_1);
end;
TW007A2B3C_1 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
implementation
procedure TV007A2B3C.dep_007A28AC(P0: TObject);
begin end;
procedure TW007A2B3C_1.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TV007A2B3C.sub_007A2B3C(A: TW007A2B3C_1);
begin
  dep_007A28AC(A);
  A.dep_008971C4('CameraTrackName', F18);
end;
end.
