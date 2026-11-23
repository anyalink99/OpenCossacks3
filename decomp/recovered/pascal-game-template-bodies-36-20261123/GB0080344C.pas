unit GB0080344C;
interface
type
TV0080344C = class;
TW0080344C_1 = class;
TW0080344C_2 = class;
TW0080344C_3 = class;
TW0080344C_4 = class;
TW0080344C_5 = class;
TW0080344C_6 = class;
TW0080344C_7 = class;
TV0080344C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0080344C_2;
  F14: TW0080344C_3;
  procedure dep_004CC950(P0: TObject);
  procedure sub_0080344C(A: TW0080344C_1);
end;
TW0080344C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042BA14(P0: Byte);
  procedure dep_0042B928(var P0; P1: Integer);
end;
TW0080344C_2 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
end;
TW0080344C_3 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW0080344C_5;
  F48: TW0080344C_6;
  F4C: TW0080344C_7;
  Pad1: array[0..79] of Byte;
  FA0: TW0080344C_4;
  Pad2: array[0..27] of Byte;
  FC0: Integer;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Byte;
  Pad3: array[0..2] of Byte;
  FD4: Single;
  Pad4: array[0..56091] of Byte;
  FDBF4: Byte;
  Pad5: array[0..2] of Byte;
  FDBF8: Single;
  FDBFC: Byte;
  FDBFD: Byte;
  FDBFE: Byte;
  FDBFF: Byte;
  FDC00: Byte;
  FDC01: Byte;
  Pad6: array[0..1] of Byte;
  FDC04: Integer;
  Pad7: array[0..11] of Byte;
  FDC14: Byte;
  FDC15: Byte;
  FDC16: Byte;
  Pad8: array[0..0] of Byte;
  FDC18: Integer;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
end;
TW0080344C_4 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
end;
TW0080344C_5 = class(TObject)
  procedure dep_00890980(P0: TObject);
end;
TW0080344C_6 = class(TObject)
  procedure dep_00890980(P0: TObject);
end;
TW0080344C_7 = class(TObject)
  procedure dep_00890980(P0: TObject);
end;
implementation
procedure TV0080344C.dep_004CC950(P0: TObject);
begin end;
procedure TW0080344C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW0080344C_1.dep_0042DA78(P0: Integer);
begin end;
procedure TW0080344C_1.dep_0042C108(P0: Single);
begin end;
procedure TW0080344C_1.dep_0042BA14(P0: Byte);
begin end;
procedure TW0080344C_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW0080344C_5.dep_00890980(P0: TObject);
begin end;
procedure TW0080344C_6.dep_00890980(P0: TObject);
begin end;
procedure TW0080344C_7.dep_00890980(P0: TObject);
begin end;
procedure TV0080344C.sub_0080344C(A: TW0080344C_1);
begin
  dep_004CC950(A);
  A.dep_0042C238(0);
  if F10 <> nil then begin
A.dep_0042DA78(F10.F3C);
end else begin
A.dep_0042DA78(0);
end;
  A.dep_0042C238(F14.FC0);
  A.dep_0042C108(F14.FC4);
  A.dep_0042C108(F14.FC8);
  A.dep_0042C108(F14.FCC);
  A.dep_0042BA14(F14.FD0);
  A.dep_0042C108(F14.FD4);
  A.dep_0042C238(F14.FDBF4);
  A.dep_0042C108(F14.FDBF8);
  A.dep_0042BA14(F14.FDBFC);
  A.dep_0042BA14(F14.FDBFD);
  A.dep_0042BA14(F14.FDBFE);
  A.dep_0042DA78(F14.FA0.F3C);
  F14.F44.dep_00890980(A);
  F14.F48.dep_00890980(A);
  F14.F4C.dep_00890980(A);
  A.dep_0042BA14(F14.FDBFF);
  A.dep_0042BA14(F14.FDC00);
  A.dep_0042BA14(F14.FDC01);
  A.dep_0042B928(F14.FDC04, 16);
  A.dep_0042BA14(F14.FDC14);
  A.dep_0042BA14(F14.FDC15);
  A.dep_0042BA14(F14.FDC16);
  A.dep_0042DA78(F14.FDC18);
  A.dep_0042C238(F14.FDC1C);
  A.dep_0042C238(F14.FDC20);
  A.dep_0042C238(F14.FDC24);
end;
end.
