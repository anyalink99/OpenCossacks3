unit GB007650F0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TPt = record X, Y: Integer; end;
TMatrix = array[0..15] of Single;
TBox = array[0..3] of TVec3;
TFlag = (g0, g1, g2, g3, g4, g5, g6, g7);
TFlags = set of 0..31;
TGLS = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TFlags;
  Pad1: array[0..$131-$90-1] of Byte;
  F131: Boolean;
  Pad2: Byte;
  F133: Boolean;
  procedure dep_0088EFE8(A: Byte);
  procedure dep_0088EF90(A: Byte);
  procedure dep_0088FB78(A, B: Boolean);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
end;
TCtx = packed record
  Pad0: array[0..$63] of Byte;
  F64: TGLS;
end;
TC8 = class(TObject)
  F4, F8: Integer;
  function dep_0082EDCC(X, Y: Integer): Single;
end;
TC4 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
end;
TDC = class(TObject)
  procedure dep_0082AC38(const A, B: TMatrix);
  function dep_0082B4D0: TBox;
end;
TRows = array of array of Byte;
TBase = class(TObject)
  procedure dep_004CBF58(const P: TCtx; C: Boolean; D: Byte);
end;
TS = class(TBase)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A0-$65-1] of Byte;
  FA0, FA4: Integer;
  FA8: TRows;
  FAC, FB8: TVec3;
  FC4: TC4;
  FC8: Single;
  FCC, FD0, FD4, FD8: Single;
  FDC: TDC;
  function dep_00765B30(X, Z: Single): TPt;
  function dep_00765B74(J, I: Integer): TVec3;
  procedure sub_007650F0(const P: TCtx; C: Boolean; D: Byte);
end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
function dep_0043A184(const A, B: Single): Single;
function dep_0043A23C(const A, B: Single): Single;
function dep_004A6AA0(X: Single): Integer;
function dep_004A6A5C(X: Single): Integer;
implementation
procedure TGLS.dep_0088EFE8(A: Byte); begin end;
procedure TGLS.dep_0088EF90(A: Byte); begin end;
procedure TGLS.dep_0088FB78(A, B: Boolean); begin end;
procedure TGLS.dep_0088F0E0(A: Byte; B: Boolean); begin end;
function TC8.dep_0082EDCC(X, Y: Integer): Single; begin Result := 0; end;
procedure TDC.dep_0082AC38(const A, B: TMatrix); begin end;
function TDC.dep_0082B4D0: TBox; begin end;
procedure TBase.dep_004CBF58(const P: TCtx; C: Boolean; D: Byte); begin end;
function TS.dep_00765B30(X, Z: Single): TPt; begin end;
function TS.dep_00765B74(J, I: Integer): TVec3; begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
function dep_0043A184(const A, B: Single): Single; begin Result := 0; end;
function dep_0043A23C(const A, B: Single): Single; begin Result := 0; end;
function dep_004A6AA0(X: Single): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TS.sub_007650F0(const P: TCtx; C: Boolean; D: Byte);
var
  MinX, MaxX, MinZ, MaxZ: Single;
  R1, R2: TPt;
  NX, NZ: Integer;
  S31, S32, S33, S34, S35, S36: Boolean;
  M1, M2: TMatrix;
  R0: TBox;
  R9: TBox;
  Box: TBox;
  V, Lo, Hi: TVec3;
  Col: TVec4;
  I, J: Integer;
begin
  if F64 and (FC4 <> nil) and (FA0 > 0) and (FA4 > 0) then
  begin
  dep_004AFBBC($BA7, @M1);
  dep_004AFBBC($BA6, @M2);
  FDC.dep_0082AC38(M1, M2);
  R0 := FDC.dep_0082B4D0;
  Box := R0;
  MinX := dep_0043A184(dep_0043A184(dep_0043A184(Box[0].X, Box[1].X), Box[2].X), Box[3].X);
  MaxX := dep_0043A23C(dep_0043A23C(dep_0043A23C(Box[0].X, Box[1].X), Box[2].X), Box[3].X);
  MinZ := dep_0043A184(dep_0043A184(dep_0043A184(Box[0].Z, Box[1].Z), Box[2].Z), Box[3].Z);
  MaxZ := dep_0043A23C(dep_0043A23C(dep_0043A23C(Box[0].Z, Box[1].Z), Box[2].Z), Box[3].Z);
  R1 := dep_00765B30(MinX, MinZ);
  Dec(R1.X);
  Dec(R1.Y);
  R2 := dep_00765B30(MaxX, MaxZ);
  Inc(R2.X);
  Inc(R2.Y);
  if R1.X < 0 then R1.X := 0;
  if R1.X >= FA0 then R1.X := FA0 - 1;
  if R1.Y < 0 then R1.Y := 0;
  if R1.Y >= FA4 then R1.Y := FA4 - 1;
  if R2.X < 0 then R2.X := 0;
  if R2.X >= FA0 then R2.X := FA0 - 1;
  if R2.Y < 0 then R2.Y := 0;
  if R2.Y >= FA4 then R2.Y := FA4 - 1;
  S33 := 4 in P.F64.F8C;
  S34 := 8 in P.F64.F8C;
  S35 := 20 in P.F64.F8C;
  S31 := P.F64.F131;
  S32 := P.F64.F133;
  S36 := 2 in P.F64.F8C;
  dep_004AFBBC($B00, @Col);
  P.F64.dep_0088EFE8(4);
  P.F64.dep_0088EFE8(8);
  P.F64.dep_0088EFE8($14);
  P.F64.dep_0088FB78(True, True);
  P.F64.dep_0088EF90(2);
  dep_004AFC9C(FCC, FD0, FD4, FD8);
  for I := R1.X to R2.X do
    for J := R1.Y to R2.Y do
      if FA8[J][I] <> 0 then
      begin
        dep_004AFC6C(5);
        V := dep_00765B74(J, I);
        V.Y := FC4.FC8.dep_0082EDCC(I, FA4 - J);
        dep_004AFE94(V.X, V.Y + FC8, V.Z);
        V := dep_00765B74(J + 1, I);
        V.Y := FC4.FC8.dep_0082EDCC(I, FA4 - J - 1);
        dep_004AFE94(V.X, V.Y + FC8, V.Z);
        V := dep_00765B74(J, I + 1);
        V.Y := FC4.FC8.dep_0082EDCC(I + 1, FA4 - J);
        dep_004AFE94(V.X, V.Y + FC8, V.Z);
        V := dep_00765B74(J + 1, I + 1);
        V.Y := FC4.FC8.dep_0082EDCC(I + 1, FA4 - J - 1);
        dep_004AFE94(V.X, V.Y + FC8, V.Z);
        dep_004AFCD4;
      end;
  Lo := FAC;
  Lo.Z := -Lo.Z;
  Hi := FB8;
  Hi.Z := -Hi.Z;
  if Lo.X > Hi.X then
  begin
    Lo.X := Lo.X + Hi.X;
    Hi.X := Lo.X - Hi.X;
    Lo.X := Lo.X - Hi.X;
  end;
  if Lo.Z > Hi.Z then
  begin
    Lo.Z := Lo.Z + Hi.Z;
    Hi.Z := Lo.Z - Hi.Z;
    Lo.Z := Lo.Z - Hi.Z;
  end;
  Lo.X := dep_004A6AA0(Lo.X);
  Hi.X := dep_004A6AA0(Hi.X) + 1;
  Lo.Z := dep_004A6AA0(Lo.Z);
  Hi.Z := dep_004A6AA0(Hi.Z) + 1;
  NX := dep_004A6A5C(Hi.X - Lo.X) + 1;
  NZ := dep_004A6A5C(Hi.Z - Lo.Z) + 1;
  dep_004AFC9C(1, 0, 1, 1);
  dep_004AFC6C(3);
  for J := 0 to NX - 1 do
  begin
    V.X := J + Lo.X;
    V.Z := Lo.Z;
    V.Y := FC4.FC8.dep_0082EDCC(dep_004A6A5C(FC4.FC8.F4 / 2 + V.X), dep_004A6A5C(-V.Z + FC4.FC8.F8 / 2));
    dep_004AFE94(V.X, V.Y, V.Z);
  end;
  dep_004AFCD4;
  dep_004AFC6C(3);
  for J := 0 to NX - 1 do
  begin
    V.X := J + Lo.X;
    V.Z := Hi.Z;
    V.Y := FC4.FC8.dep_0082EDCC(dep_004A6A5C(FC4.FC8.F4 / 2 + V.X), dep_004A6A5C(-V.Z + FC4.FC8.F8 / 2));
    dep_004AFE94(V.X, V.Y, V.Z);
  end;
  dep_004AFCD4;
  dep_004AFC6C(3);
  for I := 0 to NZ - 1 do
  begin
    V.X := Lo.X;
    V.Z := I + Lo.Z;
    V.Y := FC4.FC8.dep_0082EDCC(dep_004A6A5C(FC4.FC8.F4 / 2 + V.X), dep_004A6A5C(-V.Z + FC4.FC8.F8 / 2));
    dep_004AFE94(V.X, V.Y, V.Z);
  end;
  dep_004AFCD4;
  dep_004AFC6C(3);
  for I := 0 to NZ - 1 do
  begin
    V.X := Hi.X;
    V.Z := I + Lo.Z;
    V.Y := FC4.FC8.dep_0082EDCC(dep_004A6A5C(FC4.FC8.F4 / 2 + V.X), dep_004A6A5C(-V.Z + FC4.FC8.F8 / 2));
    dep_004AFE94(V.X, V.Y, V.Z);
  end;
  dep_004AFCD4;
  dep_004AFCA4(@Col);
  P.F64.dep_0088F0E0(2, S36);
  P.F64.dep_0088FB78(S31, S32);
  P.F64.dep_0088F0E0($14, S35);
  P.F64.dep_0088F0E0(8, S34);
  P.F64.dep_0088F0E0(4, S33);
  dep_004CBF58(P, C, D);
  end;
  if False then R9 := R0;
end;
end.
