unit GB007ED444;
interface
type
TV007ED444 = class;
TW007ED444_1 = class;
TW007ED444_2 = class;
TW007ED444_3 = class;
TV007ED444 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: TW007ED444_2;
  F28: AnsiString;
  Pad1: array[0..7] of Byte;
  F34: Byte;
  Pad2: array[0..2] of Byte;
  F38: TW007ED444_3;
  F3C: Integer;
  F40: Integer;
  procedure dep_004C4474(P0: TObject);
  procedure dep_007ED3D0(P0: TObject);
  procedure sub_007ED444(A: TW007ED444_1);
end;
TW007ED444_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(const P0: AnsiString);
end;
TW007ED444_2 = class(TObject)
  procedure dep_004C4780(P0: TObject);
end;
TW007ED444_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
implementation
procedure TV007ED444.dep_004C4474(P0: TObject);
begin end;
procedure TV007ED444.dep_007ED3D0(P0: TObject);
begin end;
procedure TW007ED444_1.dep_0042C238(P0: Integer);
begin end;
procedure TW007ED444_1.dep_0042DA78(const P0: AnsiString);
begin end;
procedure TW007ED444_2.dep_004C4780(P0: TObject);
begin end;
procedure TV007ED444.sub_007ED444(A: TW007ED444_1);
begin
  dep_004C4474(A);
  A.dep_0042C238(3);
  F24.dep_004C4780(A);
  A.dep_0042DA78(F28);
  A.dep_0042C238(FC);
  A.dep_0042C238(F10);
  A.dep_0042C238(F14);
  A.dep_0042C238(F18);
  A.dep_0042C238(F1C);
  A.dep_0042C238(F34);
  A.dep_0042C238(F20);
  A.dep_0042C238(F38.F8);
  A.dep_0042C238(F38.FC);
  A.dep_0042C238(F38.F10);
  A.dep_0042C238(F38.F14);
  A.dep_0042C238(F3C);
  A.dep_0042C238(F40);
  dep_007ED3D0(A);
end;
end.
