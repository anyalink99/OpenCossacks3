unit GB00776850;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record A, B, C, D: Single; end;
TMat = record M: array[0..15] of Single; end;
TPt = record X, Y: Integer; end;
TCorners = array[0..3] of TV3;
TBS = set of 0..31;
TFrust = record N: TCorners; F: TCorners; end;
TCell = record Pad0: array[0..$B] of Byte; FC: Integer; Pad1: array[0..$1C-$10-1] of Byte; F1C: Integer; end;
PCell = ^TCell;
TCellRow = array[0..0] of PCell;
PCellRow = ^TCellRow;
TRows = array[0..0] of PCellRow;
PRows = ^TRows;
TItem = record Pad0: array[0..$13] of Byte; F14: Single; F18: Single; end;
PItem = ^TItem;
TItemArr = array of PItem;
TF60 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TItemArr;
  function dep_007DAFB8(I, J: Integer): Integer;
end;
TMapX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: PRows;
  Pad0: array[0..$60-$10-1] of Byte;
  F60: TF60;
  function dep_007D93CC(J, I: Integer): TV3;
end;
TCam = class(TObject)
  procedure dep_0082AC38(const A, B: TMat);
  function dep_0082B4D0: TCorners;
end;
TGLS = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TBS;
  Pad1: array[0..$131-$90-1] of Byte;
  F131: Boolean;
  F132: Byte;
  F133: Boolean;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088FB78(A, B: Boolean);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088F0E0(B: Byte; C: Boolean);
end;
TRec = record
  Pad0: array[0..$63] of Byte;
  F64: TGLS;
end;
TP = class(TObject)
  procedure dep_004CBF58(var P1: TRec; P2: Byte; P3: Byte);
end;
TX = class(TP)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A0-$65-1] of Byte;
  FA0: TMapX;
  FA4: Pointer;
  FA8: Pointer;
  FAC: Single;
  FB0, FB4, FB8, FBC: Single;
  FC0: TCam;
  FC4: Single;
  FC8, FCC, FD0, FD4: Single;
  FD8: Boolean;
  FD9: Boolean;
  function dep_007772A8(X, Z: Single): Single;
  function dep_00777550(X, Z: Single): TPt;
  procedure sub_00776850(var P1: TRec; P2: Byte; P3: Byte);
end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC9C(A, B, C, D: Single); stdcall;
procedure dep_004AFC6C(A: Integer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
function dep_0043A184(A, B: Single): Single;
function dep_0043A23C(A, B: Single): Single;
function dep_0043A3CC(V, A, B: Double): Boolean;
implementation
function TF60.dep_007DAFB8(I, J: Integer): Integer; begin Result := 0; end;
function TMapX.dep_007D93CC(J, I: Integer): TV3; begin end;
procedure TCam.dep_0082AC38(const A, B: TMat); begin end;
function TCam.dep_0082B4D0: TCorners; begin end;
procedure TGLS.dep_0088EFE8(B: Byte); begin end;
procedure TGLS.dep_0088FB78(A, B: Boolean); begin end;
procedure TGLS.dep_0088EF90(B: Byte); begin end;
procedure TGLS.dep_0088F0E0(B: Byte; C: Boolean); begin end;
procedure TP.dep_004CBF58(var P1: TRec; P2: Byte; P3: Byte); begin end;
function TX.dep_007772A8(X, Z: Single): Single; begin Result := 0; end;
function TX.dep_00777550(X, Z: Single): TPt; begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC9C(A, B, C, D: Single); stdcall; begin end;
procedure dep_004AFC6C(A: Integer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
function dep_0043A184(A, B: Single): Single; begin Result := 0; end;
function dep_0043A23C(A, B: Single): Single; begin Result := 0; end;
function dep_0043A3CC(V, A, B: Double): Boolean; begin Result := False; end;
procedure TX.sub_00776850(var P1: TRec; P2: Byte; P3: Byte);
var
  LC, L10, L14, L18: Single;
  A, B: TPt;
  L2C: Integer;
  L30: Single;
  L31, L32, L33, L34, L35, L36: Boolean;
  I, J, K: Integer;
  M80, MC0: TMat;
  T: TCorners;
  Q: TFrust;
  V: TV3;
  C16C: TV4;
begin
  if F64 and (FD8 or FD9) and (FA4 <> nil) and (FA0 <> nil) and (FA8 <> nil) then
  begin
    dep_004AFBBC(2983, @M80);
    dep_004AFBBC(2982, @MC0);
    FC0.dep_0082AC38(M80, MC0);
    T := FC0.dep_0082B4D0;
    Q.N := T;
    LC := dep_0043A184(dep_0043A184(dep_0043A184(Q.N[0].X, Q.N[1].X), Q.N[2].X), Q.N[3].X);
    L10 := dep_0043A23C(dep_0043A23C(dep_0043A23C(Q.N[0].X, Q.N[1].X), Q.N[2].X), Q.N[3].X);
    L14 := dep_0043A184(dep_0043A184(dep_0043A184(Q.N[0].Z, Q.N[1].Z), Q.N[2].Z), Q.N[3].Z);
    L18 := dep_0043A23C(dep_0043A23C(dep_0043A23C(Q.N[0].Z, Q.N[1].Z), Q.N[2].Z), Q.N[3].Z);
    A := Self.dep_00777550(LC, L14);
    Dec(A.X);
    Dec(A.Y);
    B := Self.dep_00777550(L10, L18);
    Inc(B.X);
    Inc(B.Y);
    if A.X < 0 then A.X := 0;
    if A.X >= FA0.F4 then A.X := FA0.F4 - 1;
    if A.Y < 0 then A.Y := 0;
    if A.Y >= FA0.F8 then A.Y := FA0.F8 - 1;
    if B.X < 0 then B.X := 0;
    if B.X >= FA0.F4 then B.X := FA0.F4 - 1;
    if B.Y < 0 then B.Y := 0;
    if B.Y >= FA0.F8 then B.Y := FA0.F8 - 1;
    L33 := 4 in P1.F64.F8C;
    L34 := 8 in P1.F64.F8C;
    L35 := 20 in P1.F64.F8C;
    L31 := P1.F64.F131;
    L32 := P1.F64.F133;
    L36 := 2 in P1.F64.F8C;
    dep_004AFBBC(2816, @C16C);
    P1.F64.dep_0088EFE8(4);
    P1.F64.dep_0088EFE8(8);
    P1.F64.dep_0088EFE8(20);
    P1.F64.dep_0088FB78(True, True);
    P1.F64.dep_0088EF90(2);
    if FD8 then
    begin
      dep_004AFC9C(FB0, FB4, FB8, FBC);
      for I := A.X to B.X do
        for J := A.Y to B.Y do
          if ((FA0.FC^[J]^[I]^.F1C <> 1) and (FA0.FC^[J]^[I]^.FC > 0)) or (FA0.FC^[J]^[I]^.F1C > 1) then
          begin
            dep_004AFC6C(5);
            V := FA0.dep_007D93CC(J, I);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FAC, V.Z);
            V := FA0.dep_007D93CC(J+1, I);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FAC, V.Z);
            V := FA0.dep_007D93CC(J, I+1);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FAC, V.Z);
            V := FA0.dep_007D93CC(J+1, I+1);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FAC, V.Z);
            dep_004AFCD4;
          end;
    end;
    if FD9 and (FA0.F60 <> nil) then
    begin
      dep_004AFC9C(FC8, FCC, FD0, FD4);
      dep_004AFC6C(1);
      for I := A.X to B.X do
        for J := A.Y to B.Y do
        begin
          L2C := FA0.F60.dep_007DAFB8(I, J);
          if (I > 0) and (FA0.F60.dep_007DAFB8(I - 1, J) <> L2C) then
          begin
            V := FA0.dep_007D93CC(J, I);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FC4, V.Z);
            V := FA0.dep_007D93CC(J+1, I);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FC4, V.Z);
          end;
          if (J > 0) and (FA0.F60.dep_007DAFB8(I, J - 1) <> L2C) then
          begin
            V := FA0.dep_007D93CC(J, I);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FC4, V.Z);
            V := FA0.dep_007D93CC(J, I+1);
            V.X := V.X - 0.25;
            V.Z := V.Z - 0.25;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X, V.Y + FC4, V.Z);
          end;
        end;
      dep_004AFCD4;
      L30 := 0.03;
      with FA0.F60 do
        for K := 0 to High(F4C) do
          if dep_0043A3CC(F4C[K].F14, LC, L10) and dep_0043A3CC(F4C[K].F18, L14, L18) then
          begin
            dep_004AFC6C(5);
            V.X := F4C[K].F14;
            V.Z := F4C[K].F18;
            V.Y := dep_007772A8(V.X, V.Z);
            dep_004AFE94(V.X - L30, V.Y + FC4, V.Z - L30);
            dep_004AFE94(V.X + L30, V.Y + FC4, V.Z - L30);
            dep_004AFE94(V.X - L30, V.Y + FC4, V.Z + L30);
            dep_004AFE94(V.X + L30, V.Y + FC4, V.Z + L30);
            dep_004AFCD4;
          end;
    end;
    dep_004AFCA4(@C16C);
    P1.F64.dep_0088F0E0(2, L36);
    P1.F64.dep_0088FB78(L31, L32);
    P1.F64.dep_0088F0E0(20, L35);
    P1.F64.dep_0088F0E0(8, L34);
    P1.F64.dep_0088F0E0(4, L33);
    dep_004CBF58(P1, P2, P3);
  end;
end;
end.
