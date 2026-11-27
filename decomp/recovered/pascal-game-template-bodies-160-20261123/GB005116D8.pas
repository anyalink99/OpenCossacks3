unit GB005116D8;
interface
type
TVec2 = record X, Y: Single; end;
TF64 = class(TObject)
  Pad: array[0..$8C-5] of Byte;
  F8C: set of 0..7;
  Pad2: array[0..$114-$8D-1] of Byte;
  F114: Byte;
end;
TP = class(TObject)
  Pad: array[0..$3C-5] of Byte;
  F3C, F40, F44: Integer;
  Pad2: array[0..$64-$48-1] of Byte;
  F64: TF64;
  Pad3: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TA0 = class(TObject)
  procedure dep_00877478(P: TP);
  procedure dep_00877624(P: TP);
end;
TF50 = class(TObject)
  Pad: array[0..$B0-5] of Byte;
  FB0: array[0..15] of Single;
end;
TF5C = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TF50;
end;
TX = class(TObject)
  Pad: array[0..$5C-5] of Byte;
  F5C: TF5C;
  Pad2: array[0..$A0-$60-1] of Byte;
  FA0: TA0;
  Pad3: array[0..$B0-$A4-1] of Byte;
  FB0, FB8, FC0, FC8: TVec2;
  procedure sub_005116D8(P1: TP; P2: Integer; P3: Integer);
end;
implementation
procedure dep_0088EFE8(O: TF64; A: Byte); begin end;
procedure dep_0088FAF8(O: TF64; A: Byte); begin end;
procedure dep_0088F0E0(O: TF64; A: Byte; B: Boolean); begin end;
procedure TA0.dep_00877478(P: TP); begin end;
procedure TA0.dep_00877624(P: TP); begin end;
procedure dep_004AFD74(mode: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;
procedure dep_004AFD54(m: PSingle); stdcall; begin end;
procedure dep_004AFDEC(x, y, z: Single); stdcall; begin end;
procedure dep_004AFE74(x, y, z: Single); stdcall; begin end;
procedure dep_004AFE84(v: PSingle); stdcall; begin end;
procedure TX.sub_005116D8(P1: TP; P2: Integer; P3: Integer);
var
  Scale: Single;
  Flag: Boolean;
  Old: Byte;
begin
  if P1.F102 then Exit;
  Flag := 5 in P1.F64.F8C;
  Old := P1.F64.F114;
  dep_0088EFE8(P1.F64, 5);
  dep_0088FAF8(TF64(Integer(P1.F64) * 1), 0);
  FA0.dep_00877478(P1);
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD54(@F5C.F50.FB0);
  if P1.F44 = 96 then Scale := 1 else Scale := P1.F44 / 96;
  dep_004AFDEC(2 / P1.F3C, -2 / P1.F40, 1);
  dep_004AFE74(Scale - P1.F3C * 0.5, Scale - P1.F40 * 0.5, 0);
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004AFC6C(3);
  dep_004AFE84(@FB0);
  dep_004AFE84(@FB8);
  dep_004AFE84(@FC8);
  dep_004AFE84(@FC0);
  dep_004AFE84(@FB0);
  dep_004AFCD4;
  dep_004AFDBC;
  dep_004AFD74($1700);
  dep_004AFDBC;
  FA0.dep_00877624(P1);
  dep_0088FAF8(TF64(Integer(P1.F64) * 1), Old);
  dep_0088F0E0(TF64(Integer(P1.F64) * 1), 5, Flag);
end;
end.
