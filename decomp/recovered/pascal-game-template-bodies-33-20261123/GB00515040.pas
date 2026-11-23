unit GB00515040;
interface
type
TW00515040_0 = class;
TV00515040 = class;
TW00515040_2 = class;
TW00515040_0 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C0E4(P0: Extended);
  procedure dep_0042DA78(P0: Integer);
  procedure dep_0042BA14(P0: Byte);
end;
TV00515040 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..10] of Byte;
  F18: Integer;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Integer;
  F38: TW00515040_2;
  F3C: Integer;
  Pad2: array[0..3] of Byte;
  F44: Integer;
  procedure sub_00515040(A: TW00515040_0);
end;
TW00515040_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
procedure TW00515040_0.dep_0042C238(P0: Integer);
begin end;
procedure TW00515040_0.dep_0042C0E4(P0: Extended);
begin end;
procedure TW00515040_0.dep_0042DA78(P0: Integer);
begin end;
procedure TW00515040_0.dep_0042BA14(P0: Byte);
begin end;
procedure TV00515040.sub_00515040(A: TW00515040_0);
begin
  A.dep_0042C238(0);
  A.dep_0042C238(F18);
  A.dep_0042C0E4(F1C);
  A.dep_0042C0E4(F20);
  A.dep_0042C0E4(F24);
  A.dep_0042C0E4(F28);
  A.dep_0042C0E4(F2C);
  A.dep_0042C0E4(F30);
  if F38 <> nil then begin
A.dep_0042DA78(F38.F8);
end else begin
A.dep_0042DA78(F34);
end;
  A.dep_0042DA78(F3C);
  A.dep_0042C238(F44);
  A.dep_0042BA14(FC);
end;
end.
