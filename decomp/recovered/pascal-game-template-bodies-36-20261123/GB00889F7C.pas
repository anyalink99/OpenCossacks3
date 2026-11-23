unit GB00889F7C;
interface
type
TV00889F7C = class;
TW00889F7C_1 = class;
TW00889F7C_2 = class;
TW00889F7C_3 = class;
TW00889F7C_4 = class;
TW00889F7C_5 = class;
TV00889F7C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00889F7C_2;
  Pad1: array[0..3] of Byte;
  F18: TW00889F7C_3;
  F1C: TW00889F7C_4;
  F20: TW00889F7C_5;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Boolean;
  F34: Boolean;
  Pad2: array[0..10] of Byte;
  F40: Single;
  F44: Single;
  F48: Byte;
  Pad3: array[0..2] of Byte;
  F4C: Single;
  F50: Single;
  F54: Integer;
  F58: Single;
  procedure dep_00889300(P0: TObject);
  procedure sub_00889F7C(A: TW00889F7C_1);
end;
TW00889F7C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(P0: Integer);
  procedure dep_0042C0E4(P0: Extended);
  procedure dep_0042BA14(P0: Boolean);
  procedure dep_0042C108(P0: Single);
end;
TW00889F7C_2 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
end;
TW00889F7C_3 = class(TObject)
  procedure dep_00890980(P0: TObject);
end;
TW00889F7C_4 = class(TObject)
  procedure dep_00890980(P0: TObject);
end;
TW00889F7C_5 = class(TObject)
  procedure dep_00890980(P0: TObject);
end;
implementation
procedure TV00889F7C.dep_00889300(P0: TObject);
begin end;
procedure TW00889F7C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00889F7C_1.dep_0042DA78(P0: Integer);
begin end;
procedure TW00889F7C_1.dep_0042C0E4(P0: Extended);
begin end;
procedure TW00889F7C_1.dep_0042BA14(P0: Boolean);
begin end;
procedure TW00889F7C_1.dep_0042C108(P0: Single);
begin end;
procedure TW00889F7C_3.dep_00890980(P0: TObject);
begin end;
procedure TW00889F7C_4.dep_00890980(P0: TObject);
begin end;
procedure TW00889F7C_5.dep_00890980(P0: TObject);
begin end;
procedure TV00889F7C.sub_00889F7C(A: TW00889F7C_1);
begin
  dep_00889300(A);
  A.dep_0042C238(6);
  if F10 <> nil then begin
A.dep_0042DA78(F10.F58);
end else begin
A.dep_0042DA78(0);
end;
  F18.dep_00890980(A);
  F1C.dep_00890980(A);
  F20.dep_00890980(A);
  A.dep_0042C0E4(F24);
  A.dep_0042C0E4(F28);
  A.dep_0042C0E4(F2C);
  A.dep_0042C238(F30);
  A.dep_0042C238(F32);
  A.dep_0042BA14(F33);
  A.dep_0042C0E4(F40);
  A.dep_0042BA14(F34);
  A.dep_0042C238(F31);
  A.dep_0042C108(F44);
  A.dep_0042C238(F48);
  A.dep_0042C108(F4C);
  A.dep_0042C108(F50);
  A.dep_0042C238(F54);
  A.dep_0042C108(F58);
end;
end.
