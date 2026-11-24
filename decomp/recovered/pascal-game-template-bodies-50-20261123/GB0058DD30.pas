unit GB0058DD30;
interface
type
TV0058DD30 = class;
TW0058DD30_1 = class;
TW0058DD30_2 = class;
TW0058DD30_3 = class;
TV0058DD30 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TW0058DD30_1;
  FB8: TW0058DD30_2;
  Pad1: array[0..19] of Byte;
  FD0: TW0058DD30_3;
  Pad2: array[0..11] of Byte;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  procedure dep_004CED44(P0: Byte);
  procedure sub_0058DD30;
end;
TW0058DD30_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  procedure dep_0058CBB8(P0: Single);
  procedure dep_0058CBF8(P0: Single);
  procedure dep_0058CC38(P0: Integer);
  procedure dep_0058CC4C(P0: Integer);
end;
TW0058DD30_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  procedure dep_0058CBB8(P0: Single);
  procedure dep_0058CBF8(P0: Single);
  procedure dep_0058CC38(P0: Integer);
  procedure dep_0058CC4C(P0: Integer);
end;
TW0058DD30_3 = class(TObject)
  procedure dep_00890D00(var P0);
end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure TV0058DD30.dep_004CED44(P0: Byte);
begin end;
procedure TW0058DD30_1.dep_0058CBB8(P0: Single);
begin end;
procedure TW0058DD30_1.dep_0058CBF8(P0: Single);
begin end;
procedure TW0058DD30_1.dep_0058CC38(P0: Integer);
begin end;
procedure TW0058DD30_1.dep_0058CC4C(P0: Integer);
begin end;
procedure TW0058DD30_2.dep_0058CBB8(P0: Single);
begin end;
procedure TW0058DD30_2.dep_0058CBF8(P0: Single);
begin end;
procedure TW0058DD30_2.dep_0058CC38(P0: Integer);
begin end;
procedure TW0058DD30_2.dep_0058CC4C(P0: Integer);
begin end;
procedure TW0058DD30_3.dep_00890D00(var P0);
begin end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0058DD30.sub_0058DD30;
var S0: array[0..11] of Byte;
begin
  FB4.dep_0058CBB8(0.0);
  FB4.dep_0058CBF8(90.0);
  FB4.dep_0058CC38(16);
  FB4.dep_0058CC4C(4);
  FB4.F1C := 1132462080;
  FB4.F20 := 1119092736;
  FB8.dep_0058CBB8(-35.0);
  FB8.dep_0058CBF8(0.0);
  FB8.dep_0058CC38(16);
  FB8.dep_0058CC4C(4);
  FB8.F1C := 1132920832;
  FB8.F20 := 1132462080;
  dep_004A2144(S0, 1.0, 0.800000011920929, 1.0);
  FD0.dep_00890D00(S0);
  FE0 := 0;
  FE4 := 0;
  FE8 := 0;
  dep_004CED44(1);
end;
end.
