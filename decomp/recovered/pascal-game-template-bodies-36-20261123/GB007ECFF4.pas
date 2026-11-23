unit GB007ECFF4;
interface
type
TV007ECFF4 = class;
TW007ECFF4_1 = class;
TV007ECFF4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  procedure dep_004C4474(P0: TObject);
  procedure sub_007ECFF4(A: TW007ECFF4_1);
end;
TW007ECFF4_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
end;
implementation
procedure TV007ECFF4.dep_004C4474(P0: TObject);
begin end;
procedure TW007ECFF4_1.dep_0042C238(P0: Integer);
begin end;
procedure TV007ECFF4.sub_007ECFF4(A: TW007ECFF4_1);
begin
  dep_004C4474(A);
  A.dep_0042C238(0);
  A.dep_0042C238(FC);
  A.dep_0042C238(F10);
  A.dep_0042C238(F14);
  A.dep_0042C238(F18);
end;
end.
