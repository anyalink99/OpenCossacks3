unit GB0086CBD8;
interface
type
TG = record Pad: array[0..$8F] of Byte; end;
PG = ^TG;
TR = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad44: array[0..$64-$44-1] of Byte;
  F64: PG;
end;
TM = class(TObject)
  procedure dep_004EF810(P: TR);
end;
TX = class(TObject)
  Pad0: array[0..$210-5] of Byte;
  F210: TM;
  procedure sub_0086CBD8(P: TR);
end;
implementation
procedure TM.dep_004EF810(P: TR); begin end;
procedure dep_004AFD74(M: Integer); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDA4(L, R, B, T, N, F: Double); stdcall; begin end;
procedure dep_004AFC6C(A: Integer); stdcall; begin end;
procedure dep_0088F0F0(const G: TG; E: Byte); begin end;
procedure dep_0088FB78(const G: TG; A, B: Byte); begin end;
procedure dep_0088FC8C(const G: TG; A, B: Integer); begin end;
procedure TX.sub_0086CBD8(P: TR);
begin
  dep_004AFD74($1701);
  dep_004AFD4C;
  dep_004AFDA4(0, P.F3C, 0, P.F40, -1, 1);
  dep_004AFD74($1700);
  dep_004AFD4C;
  F210.dep_004EF810(P);
  dep_0088F0F0(P.F64^, 3);
  dep_0088F0F0(P.F64^, 2);
  dep_0088F0F0(P.F64^, 0);
  dep_0088FB78(P.F64^, 6, 7);
  dep_0088FC8C(P.F64^, $408, $1602);
  dep_004AFC6C(7);
end;
end.