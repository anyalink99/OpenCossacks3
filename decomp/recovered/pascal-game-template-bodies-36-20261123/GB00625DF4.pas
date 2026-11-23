unit GB00625DF4;
interface
type
TV00625DF4 = class;
TW00625DF4_1 = class;
TV00625DF4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
  Pad2: array[0..19] of Byte;
  F34: Byte;
  Pad3: array[0..2] of Byte;
  F38: Single;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_00625DF4(A: TW00625DF4_1);
end;
TW00625DF4_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042BA14(P0: Byte);
end;
implementation
procedure TV00625DF4.dep_004CC59C(P0: TObject);
begin end;
procedure TW00625DF4_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00625DF4_1.dep_0042C108(P0: Single);
begin end;
procedure TW00625DF4_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW00625DF4_1.dep_0042BA14(P0: Byte);
begin end;
procedure TV00625DF4.sub_00625DF4(A: TW00625DF4_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042C108(FC);
  A.dep_0042B928(F10, 12);
  A.dep_0042B928(F1C, 12);
  A.dep_0042BA14(F34);
  A.dep_0042C108(F38);
end;
end.
