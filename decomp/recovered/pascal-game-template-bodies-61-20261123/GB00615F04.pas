unit GB00615F04;
interface
type
TV00615F04 = class;
TW00615F04_1 = class;
TW00615F04_2 = class;
TV00615F04 = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: array[0..2] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Byte;
  Pad0: array[0..2] of Byte;
  F20: Integer;
  Pad1: array[0..3] of Byte;
  F28: TW00615F04_2;
  procedure sub_00615F04(A: TW00615F04_1);
end;
TW00615F04_1 = class(TObject)
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042DA78(P0: Integer);
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042BA14(P0: Byte);
end;
TW00615F04_2 = class(TObject)
  procedure dep_006172A4(P0: TObject);
end;
implementation
procedure TW00615F04_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW00615F04_1.dep_0042DA78(P0: Integer);
begin end;
procedure TW00615F04_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00615F04_1.dep_0042C108(P0: Single);
begin end;
procedure TW00615F04_1.dep_0042BA14(P0: Byte);
begin end;
procedure TW00615F04_2.dep_006172A4(P0: TObject);
begin end;
procedure TV00615F04.sub_00615F04(A: TW00615F04_1);
begin
  A.dep_0042B928(F4, 1);
  A.dep_0042B928(F5, 1);
  A.dep_0042B928(F6, 1);
  A.dep_0042B928(F7, 1);
  A.dep_0042B928(F8, 1);
  A.dep_0042B928(F9, 1);
  A.dep_0042DA78(FC);
  A.dep_0042C238(F10);
  A.dep_0042C238(F14);
  A.dep_0042C108(F18);
  A.dep_0042BA14(F1C);
  A.dep_0042DA78(F20);
  F28.dep_006172A4(A);
end;
end.
