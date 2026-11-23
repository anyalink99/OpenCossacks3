unit GB007A28AC;
interface
type
TV007A28AC = class;
TW007A28AC_1 = class;
TV007A28AC = class(TObject)
  F4: Byte;
  Pad0: array[0..2] of Byte;
  F8: Single;
  FC: Single;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  procedure sub_007A28AC(A: TW007A28AC_1);
end;
TW007A28AC_1 = class(TObject)
  procedure dep_00897028(const P0: AnsiString; P1: Single; P2: Single);
  procedure dep_008971C4(const P0: AnsiString; P1: Integer);
  procedure dep_008967B4(const P0: AnsiString; P1: Byte);
end;
implementation
procedure TW007A28AC_1.dep_00897028(const P0: AnsiString; P1: Single; P2: Single);
begin end;
procedure TW007A28AC_1.dep_008971C4(const P0: AnsiString; P1: Integer);
begin end;
procedure TW007A28AC_1.dep_008967B4(const P0: AnsiString; P1: Byte);
begin end;
procedure TV007A28AC.sub_007A28AC(A: TW007A28AC_1);
begin
  A.dep_00897028('DeltaTime', FC, F8);
  A.dep_008971C4('ScenarioStateName', F14);
  A.dep_008967B4('CanPlayImmediately', F4);
end;
end.
