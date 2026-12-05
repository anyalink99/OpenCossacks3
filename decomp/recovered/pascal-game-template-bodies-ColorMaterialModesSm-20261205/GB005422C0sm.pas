unit GB005422C0sm;
interface
uses GC005422C0m;
type
TVec2 = record X, Y: Single; end;
TVec3 = record X, Y, Z: Single; end;
TItem = record
  F0: array[0..15] of Byte;
  F10: Single;
  F14: TVec2;
  F1C: TVec3;
end;
TItems = array[0..0] of TItem;
PItems = ^TItems;
TCB = procedure(var A: Single; var B; X, Z: Single; var C: TVec2) of object;
TGL = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: set of 0..7;
  Pad1: array[0..$B0-$8D-1] of Byte;
  FB0: Integer;
  FB4: Integer;
  Pad2: array[0..$150-$B8-1] of Byte;
  F150: Integer;
  F154: Integer;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F35C(A, B: Integer);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
  procedure dep_0088F3E8(Face: Integer; const Emission, Ambient, Diffuse, Specular: TVector; Shininess: Integer);
  procedure dep_0088F0E0(B: Byte; V: Boolean);
end;
TPRec = packed record
  Pad0: array[0..$63] of Byte;
  F64: TGL;
end;
TGrid = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
  function dep_00541FD8: Boolean;
  function dep_00541FB8: Integer;
  function dep_00541F40: Single;
end;
TA018 = class(TObject) Pad0: array[0..$28-5] of Byte; F28: Byte; end;
TA0 = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TA018; end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: set of 0..7;
  Pad1: array[0..$A0-$1D-1] of Byte;
  FA0: TA0;
  Pad2: array[0..3] of Byte;
  FA8: TCB;
  FB0: TCB;
  FB8: TGrid;
  FBC: TGrid;
  Pad3: array[0..$C8-$C0-1] of Byte;
  FC8: set of 0..7;
  Pad4: array[0..2] of Byte;
  FCC: Integer;
  FD0: Byte;
  procedure dep_00542A00(var A: Single; var B; X, Z: Single; var C: TVec2);
  procedure dep_00542994(var A: Single; var B; X, Z: Single; var C: TVec2);
  procedure sub_005422C0(const P: TPRec);
end;
const
  { glColorMaterial modes by colour-material mode 1..4 (0 = none): GL_EMISSION, GL_AMBIENT, GL_DIFFUSE,
    GL_AMBIENT_AND_DIFFUSE (identifier not evidenced; value, type and placement proved by the compile, owner
    decision Q-DATA9-1). }
  ColorMaterialModes: array[1..4] of Integer = ($1600, $1200, $1201, $1602);
var
  dep_008F6158: array[0..255] of Integer;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
implementation
procedure TGL.dep_0088EFE8(B: Byte); begin end;
procedure TGL.dep_0088F35C(A, B: Integer); begin end;
procedure TGL.dep_0088EF90(B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TGL.dep_0088F3E8(Face: Integer; const Emission, Ambient, Diffuse, Specular: TVector; Shininess: Integer); begin end;
procedure TGL.dep_0088F0E0(B: Byte; V: Boolean); begin end;
function TGrid.dep_00541FD8: Boolean; begin Result := False; end;
function TGrid.dep_00541FB8: Integer; begin Result := 0; end;
function TGrid.dep_00541F40: Single; begin Result := 0; end;
procedure TX.dep_00542A00(var A: Single; var B; X, Z: Single; var C: TVec2); begin end;
procedure TX.dep_00542994(var A: Single; var B; X, Z: Single; var C: TVec2); begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
procedure TX.sub_005422C0(const P: TPRec);
var
  X8, XC, X10, S14: Single;
  N18: Integer;
  S1C: Single;
  L24, L28, L2C, L30: Integer;
  B31, B32: Boolean;
  L38: Integer;
  S3C: Single;
  D40: Integer;
  S44, S48, S4C, S50, S54: Single;
  R58, R5C, R60: PItems;
  M: TCB;
  Buf: array[0..2] of PItems;
  V80: TVec3;
  I: Integer;
  procedure dep_005421CC(A, B: PItems);
  begin
    FCC := 0;
    X8 := X8 + XC + X10 + S14 + N18 + S1C;
    if P.F64 = nil then A := B;
  end;
begin

  if not FB8.dep_00541FD8 then Exit;
  if not FBC.dep_00541FD8 then Exit;
  if Assigned(FA8) and not (4 in F1C) then M := FA8
  else if Assigned(FB0) and not (4 in F1C) then M := dep_00542A00
  else M := dep_00542994;
  L38 := (FB8.dep_00541FB8 + 1) * 40;
  for I := 0 to 2 do
  begin
    GetMem(Buf[I], L38);
    FillChar(Buf[I]^, L38, 0);
  end;
  try
    S14 := FB8.dep_00541F40;
    S1C := FB8.F24;
    S50 := 1 / S1C;
    S44 := FBC.F24;
    S54 := 1 / S44;
    if not (not (1 in FC8) and (FD0 = 0)) then
    begin
      if 1 in FC8 then
      begin
        L24 := P.F64.FB0;
        L28 := P.F64.FB4;
        B31 := 4 in P.F64.F8C;
        P.F64.dep_0088EFE8(4);
        P.F64.dep_0088F35C($408, dep_008F6158[FA0.F18.F28]);
      end;
      if FD0 <> 0 then
      begin
        B32 := 3 in P.F64.F8C;
        L2C := P.F64.F150;
        L30 := P.F64.F154;
        P.F64.dep_0088EF90(3);
        P.F64.dep_0088FC8C($408, ColorMaterialModes[FD0]);
        P.F64.dep_0088F3E8($404, dep_008F58CC, dep_008F58DC, dep_008F58FC, dep_008F58CC, 0);
        P.F64.dep_0088F3E8($405, dep_008F58CC, dep_008F58DC, dep_008F58FC, dep_008F58CC, 0);
      end;
    end;
    dep_004AFC6C(5);
    R60 := nil;
    R5C := nil;
    L38 := 0;
    S3C := FBC.dep_00541F40;
    XC := S3C;
    X10 := S3C;
    while S3C <= FBC.F1C do
    begin
      R58 := R5C;
      R5C := R60;
      R60 := Buf[L38 mod 3];
      X8 := S14;
      N18 := 0;
      while X8 < FB8.F1C do
      begin
        with R60^[N18] do
        begin
          with F14 do
          begin
            X := X8;
            Y := S3C;
          end;
          M(F10, F0, X8, S3C, F14);
        end;
        Inc(N18);
        X8 := X8 + S1C;
      end;
      if R5C <> nil then
        for I := 0 to N18 - 1 do
        begin
          if I > 0 then S48 := (R5C^[I - 1].F10 - R5C^[I].F10) * S50 else S48 := 0;
          if I < N18 - 1 then S48 := (R5C^[I].F10 - R5C^[I + 1].F10) * S50 + S48;
          if R58 <> nil then S4C := (R58^[I].F10 - R5C^[I].F10) * S54 else S4C := 0;
          if R60 <> nil then S4C := (R5C^[I].F10 - R60^[I].F10) * S54 + S4C;
          V80 := dep_004A3308(dep_004A2144(S48, S4C, 1));
          R5C^[I].F1C := V80;
        end;
      if L38 > 1 then dep_005421CC(R58, R5C);
      Inc(L38);
      X10 := XC;
      XC := S3C;
      S3C := S3C + S44;
    end;
    for I := 0 to N18 - 1 do
    begin
      if I > 0 then S48 := (R60^[I - 1].F10 - R60^[I].F10) * S50 else S48 := 0;
      if I < N18 - 1 then S48 := (R60^[I].F10 - R60^[I + 1].F10) * S50 + S48;
      if R5C <> nil then S4C := (R5C^[I].F10 - R60^[I].F10) * S54 else S4C := 0;
      V80 := dep_004A3308(dep_004A2144(S48, S4C, 1));
      R60^[I].F1C := V80;
    end;
    if (R5C <> nil) and (R60 <> nil) then dep_005421CC(R5C, R60);
    dep_004AFCD4;
    FCC := (L38 - 1) * 2 * (N18 - 1);
    if (1 in FC8) or (FD0 <> 0) then
    begin
      if 1 in FC8 then
      begin
        P.F64.dep_0088F0E0(4, B31);
        P.F64.dep_0088F35C($404, L24);
        P.F64.dep_0088F35C($405, L28);
      end;
      if FD0 <> 0 then
      begin
        P.F64.dep_0088F0E0(3, B32);
        P.F64.dep_0088FC8C(L2C, L30);
      end;
    end;
  finally
    FreeMem(Buf[0]);
    FreeMem(Buf[1]);
    FreeMem(Buf[2]);
  end;
end;
end.
