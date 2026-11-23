unit GB0062716C;
interface
type
TV0062716C = class;
TW0062716C_1 = class;
TV0062716C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  Pad1: array[0..7] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Integer;
  Pad2: array[0..7] of Byte;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Integer;
  Pad3: array[0..7] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  F68: Byte;
  F69: Byte;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_0062716C(A: TW0062716C_1);
end;
TW0062716C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042BA14(P0: Byte);
end;
implementation
procedure TV0062716C.dep_004CC59C(P0: TObject);
begin end;
procedure TW0062716C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW0062716C_1.dep_0042C108(P0: Single);
begin end;
procedure TW0062716C_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW0062716C_1.dep_0042BA14(P0: Byte);
begin end;
procedure TV0062716C.sub_0062716C(A: TW0062716C_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042C108(FC);
  A.dep_0042B928(F10, 12);
  A.dep_0042C108(F1C);
  A.dep_0042C108(F20);
  A.dep_0042C108(F24);
  A.dep_0042C108(F28);
  A.dep_0042B928(F2C, 12);
  A.dep_0042C108(F38);
  A.dep_0042C108(F3C);
  A.dep_0042C108(F40);
  A.dep_0042C108(F44);
  A.dep_0042B928(F48, 12);
  A.dep_0042C108(F54);
  A.dep_0042C108(F58);
  A.dep_0042C108(F5C);
  A.dep_0042C108(F60);
  A.dep_0042C108(F64);
  A.dep_0042BA14(F68);
  A.dep_0042BA14(F69);
end;
end.
