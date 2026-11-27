unit GB00581C48;
{$G+}
interface
uses GC00581C48;
type
TSt = class(TObject)
  procedure dep_0088EFE8(S: Byte);
  procedure dep_0088EF90(S: Byte);
  procedure dep_0088F8A8(A, B, C: Integer);
end;
TP2 = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TSt;
end;
TP1 = class(TObject)
  function dep_004D1868: Integer;
  function dep_004D1860: Integer;
end;
TDC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C06C0;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Integer;
  Pad1: array[0..$DC-$A4-1] of Byte;
  FDC: TDC;
  procedure dep_00580A44(P: TP2);
  procedure dep_00580C40(P: TP2; S: Single);
  procedure dep_00580B7C(P: TP2);
  procedure sub_00581C48(P1: TP1; P2: TP2);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFECC(A, B, C, D: Double); stdcall;
procedure dep_004AFBC4(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC9C(A, B, C, D: Single); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFC4C(A, B: Cardinal; C: Integer); stdcall;
procedure dep_004AFC24(X, Y, W, H: Integer; F, T: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC34(A: Cardinal; L: Integer; I: Cardinal; W, H, B: Integer; F, T: Cardinal; P: Pointer); stdcall;
procedure dep_004B0304;
function dep_0089A218(I: Integer): Integer;
implementation
procedure TSt.dep_0088EFE8(S: Byte); begin end;
procedure TSt.dep_0088EF90(S: Byte); begin end;
procedure TSt.dep_0088F8A8(A, B, C: Integer); begin end;
function TP1.dep_004D1868: Integer; begin Result := 0; end;
function TP1.dep_004D1860: Integer; begin Result := 0; end;
procedure TDC.dep_004C06C0; begin end;
procedure TX.dep_00580A44(P: TP2); begin end;
procedure TX.dep_00580C40(P: TP2; S: Single); begin end;
procedure TX.dep_00580B7C(P: TP2); begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFECC(A, B, C, D: Double); stdcall; begin end;
procedure dep_004AFBC4(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC9C(A, B, C, D: Single); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC4C(A, B: Cardinal; C: Integer); stdcall; begin end;
procedure dep_004AFC24(X, Y, W, H: Integer; F, T: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC34(A: Cardinal; L: Integer; I: Cardinal; W, H, B: Integer; F, T: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004B0304; begin end;
function dep_0089A218(I: Integer): Integer; begin Result := 0; end;
procedure TX.sub_00581C48(P1: TP1; P2: TP2);
var
  LC: Integer;
  Tex: Pointer;
  N, W: Integer;
begin
  if FDC.F8 <> 0 then Exit;
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004AFECC(0, P1.dep_004D1860, 0, P1.dep_004D1868);
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_00580A44(P2);
  N := dep_0089A218(FA0);
  if N < FA0 * 1.5 then N := N * 2;
  dep_004AFBC4($D33, @LC);
  if N > LC then N := LC;
  P2.F64.dep_0088EFE8(2);
  dep_004AFC9C(0, 0, 0, 0);
  dep_004AFC6C(7);
  dep_004AFE7C(0, 0);
  dep_004AFE7C(N + 4, 0);
  dep_004AFE7C(N + 4, N + 4);
  dep_004AFE7C(0, N + 4);
  dep_004AFCD4;
  P2.F64.dep_0088EF90(2);
  dep_004AFE74(N * 0.5 + 2, N * 0.5 + 2, 0);
  dep_00580C40(P2, N * 0.5);
  FDC.dep_004C06C0;
  P2.F64.dep_0088F8A8(0, $DE1, FDC.F8);
  if dep_00901BA9 then W := $812F else W := $2900;
  dep_004AFC4C($DE1, $2802, W);
  dep_004AFC4C($DE1, $2803, W);
  dep_004AFC4C($DE1, $2801, $2601);
  dep_004AFC4C($DE1, $2800, $2601);
  GetMem(Tex, N * N * 4);
  try
    dep_004AFC24(2, 2, N, N, $1908, $1401, Tex);
    dep_004AFC34($DE1, 0, $8058, N, N, 0, $1908, $1401, Tex);
  finally
    FreeMem(Tex);
  end;
  dep_00580B7C(P2);
  dep_004AFDBC;
  dep_004AFD74($1701);
  dep_004AFDBC;
  dep_004AFD74($1700);
  dep_004B0304;
end;
end.
