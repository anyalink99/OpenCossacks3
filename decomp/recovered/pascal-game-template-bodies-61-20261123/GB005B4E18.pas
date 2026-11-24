unit GB005B4E18;
interface
type
TV005B4E18 = class;
TW005B4E18_1 = class;
TV005B4E18 = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  F14: Integer;
  Pad0: array[0..7] of Byte;
  F20: Integer;
  F24: Byte;
  F25: array[0..2] of Byte;
  F28: Integer;
  procedure sub_005B4E18(A: TW005B4E18_1);
end;
TW005B4E18_1 = class(TObject)
  procedure dep_005B3FC8(var P0);
  procedure dep_005B3FA4(var P0);
  procedure dep_005B4078(var P0);
  procedure dep_005B4060(var P0);
end;
implementation
procedure TW005B4E18_1.dep_005B3FC8(var P0);
begin end;
procedure TW005B4E18_1.dep_005B3FA4(var P0);
begin end;
procedure TW005B4E18_1.dep_005B4078(var P0);
begin end;
procedure TW005B4E18_1.dep_005B4060(var P0);
begin end;
procedure TV005B4E18.sub_005B4E18(A: TW005B4E18_1);
begin
  A.dep_005B3FC8(F4);
  A.dep_005B3FC8(F8);
  A.dep_005B3FA4(FC);
  A.dep_005B3FA4(F20);
  A.dep_005B3FC8(F10);
  A.dep_005B4078(F14);
  A.dep_005B4060(F24);
  A.dep_005B4078(F25);
  A.dep_005B3FA4(F28);
end;
end.
