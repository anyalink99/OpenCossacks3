unit GB00590ED8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TS = class(TObject)
  procedure dep_0088F0F0(B: Byte);
end;
TCtx = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TS;
end;
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Single;
  Pad1: array[0..$D0-$B0-1] of Byte;
  FD0: TVec4;
  procedure sub_00590ED8(P: TCtx);
end;
procedure dep_004AFCFC(A: Cardinal; V: Integer); stdcall;
procedure dep_004AFCEC(A: Cardinal; V: Single); stdcall;
procedure dep_004AFCF4(A: Cardinal; P: Pointer); stdcall;
implementation
procedure TS.dep_0088F0F0(B: Byte); begin end;
procedure dep_004AFCFC(A: Cardinal; V: Integer); stdcall; begin end;
procedure dep_004AFCEC(A: Cardinal; V: Single); stdcall; begin end;
procedure dep_004AFCF4(A: Cardinal; P: Pointer); stdcall; begin end;
procedure TX.sub_00590ED8(P: TCtx);
begin
  P.F64.dep_0088F0F0(7);
  dep_004AFCFC($B65, $801);
  dep_004AFCEC($B62, FAC);
  dep_004AFCF4($B66, @FD0);
end;
end.
