unit GB00818920;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TSArr = array[0..100000] of Single;
PSArr = ^TSArr;
TCell = record X, Y, F8, FC: Single; Pad: array[0..2] of Integer; N1C: record X, Y: Single; end; N: TVec3; end;
TV8 = record A, B: Single; end;
TE80 = record F0, F4, F8, FC: Integer; F10, F18, F20, F28, F30, F38, F40, F48: TV8; end;
TE80Arr = array[0..1000] of TE80;
PE80Arr = ^TE80Arr;
TG16 = record F0: Integer; F4: Boolean; F8: PE80Arr; FC: Integer; end;
TG16Arr = array[0..1000] of TG16;
PG16Arr = ^TG16Arr;
TVx = record X, Y, Z: Single; Pad: Single; F10: TVec3; Pad2: Single; F20: TVec3; end;
TVxArr = array[0..1000] of TVx;
PVxArr = ^TVxArr;
TCacheCellsLine = array of TCell;
TMapCell = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Pointer;
end;
TMap = class(TObject)
  F4, F8: Integer;
  function dep_0082F1C8(X, Y: Integer): TMapCell;
end;
TS1C8 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TMap;
  Pad1: array[0..171] of Byte;
  F150: Boolean;
  Pad2: array[0..10] of Byte;
  F15C: Boolean;
  function dep_0081827C(S: Single): Integer;
  procedure dep_0081831C(X, Y, Z: Single; const A; const B: TV8; const C: TVec3);
  procedure dep_00818428(X, Y, Z: Single; const A; const B: TV8; const D: TV8; const C: TVec3);
  property FA0b: TMap read FA0;
end;
TEv = procedure(var H, C: Single; X, Y: Single; var N: Single) of object;
TTer = class(TObject)
  Pad0: array[0..15] of Byte;
  F14, F18, F1C, F20, F24, F28, F2C, F30: Single;
  Pad1: array[0..19] of Byte;
  F48: TEv;
  Pad2: array[0..359] of Byte;
  F1B8: PVxArr;
  Pad3: Integer;
  F1C0: PG16Arr;
  F1C4: Integer;
  F1C8: TS1C8;
  procedure dep_0081AF84(Row: Integer; var A: TCacheCellsLine);
  function dep_0081AC70(N: Integer): Boolean;
end;
TD004C05A4 = class(TObject)
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TV2 = record X, Y: Single; end;
TPV = procedure(P: Pointer); stdcall;
TL10 = class(TObject)
  F4: Integer;
  function dep_0081A8E4: Cardinal;
end;
TV1C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
end;
PPV = ^TPV;
TP00818920 = class(TObject)
  F4, F8, FC, F10: Single;
  F14, F18: Integer;
  F1C: TV1C;
  F20: TD004C05A4;
  F24: Boolean;
  F28: Integer;
  F2C: Integer;
  function dep_008187E4: TL10;
  function dep_0081A85C: Cardinal;
  procedure dep_00818824(N: Integer; const C, A: TCacheCellsLine; P: TTer);
  procedure M(P1: TTer; P3: Boolean);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A2144(A, B, C: Single): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
function dep_0043A1F4(A, B: Integer): Integer;
procedure dep_004AFD84(A: Cardinal; B: Cardinal); stdcall;
procedure dep_004AFC6C(A: Cardinal); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFEA4(X, Y, Z, W: Single); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
var dep_008FC6B8: PBoolean;
var dep_004BF33C: TD004C05A4C;
var dep_008FC358: PVec3;
var dep_008FC144: ^Integer;
implementation
function TMap.dep_0082F1C8(X, Y: Integer): TMapCell; begin end;
procedure TTer.dep_0081AF84(Row: Integer; var A: TCacheCellsLine); begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function TP00818920.dep_0081A85C: Cardinal; begin end;
procedure TP00818920.dep_00818824(N: Integer; const C, A: TCacheCellsLine; P: TTer); begin end;
function dep_004A6A5C(S: Single): Integer; begin end;
function dep_004A2144(A, B, C: Single): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin end;
procedure dep_004AFD84(A: Cardinal; B: Cardinal); stdcall; begin end;
procedure dep_004AFC6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFEA4(X, Y, Z, W: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
function TS1C8.dep_0081827C(S: Single): Integer; begin end;
procedure TS1C8.dep_0081831C(X, Y, Z: Single; const A; const B: TV8; const C: TVec3); begin end;
procedure TS1C8.dep_00818428(X, Y, Z: Single; const A; const B: TV8; const D: TV8; const C: TVec3); begin end;
function TTer.dep_0081AC70(N: Integer): Boolean; begin end;
function TL10.dep_0081A8E4: Cardinal; begin end;
function TP00818920.dep_008187E4: TL10; begin end;
procedure TV1C.V0; begin end;
procedure TV1C.V1; begin end;
procedure TV1C.V2; begin end;
procedure TV1C.V3; begin end;
procedure TV1C.V4; begin end;
procedure TV1C.V5; begin end;
procedure TV1C.V6; begin end;
procedure TV1C.V7; begin end;
procedure TV1C.V8; begin end;
procedure TV1C.V9; begin end;
procedure TV1C.V10; begin end;
procedure TV1C.V11; begin end;
procedure TV1C.V12; begin end;
procedure TV1C.V13; begin end;
procedure TV1C.V14; begin end;
procedure TV1C.V15; begin end;
procedure TV1C.V16; begin end;
procedure TV1C.V17; begin end;
procedure TV1C.V18; begin end;
procedure TV1C.V19; begin end;
procedure TP00818920.M(P1: TTer; P3: Boolean);
var
  L10: record P: TL10; end;
  W, H: Integer;
  R1, R2: Integer;
  C, A, B: TCacheCellsLine;
  I, K: Integer;
  N1, N2: Integer;
  S1, S2: Single;
  CX, CY, Sign: Single;
  V: TV2;
  J: Integer;
  M: TMap;
  V4: Integer;
begin
  if F24 and dep_008FC6B8^ then begin
    F28 := 0;
    F2C := 0;
    F1C.V19;
    F20.Free;
    F20 := nil;
    F4 := P1.F14;
    F8 := P1.F18;
    FC := P1.F1C;
    F10 := P1.F20;
    F14 := dep_004A6A5C((P1.F1C - P1.F14) / P1.F24);
    F18 := dep_004A6A5C((P1.F20 - P1.F18) / P1.F28);
    R1 := P1.F1C8.dep_0081827C((F4 + FC) / 2);
    R2 := P1.F1C8.dep_0081827C((F8 + F10) / 2);
    if (R1 = 0) and (R2 = 0) then H := F18 + 2;
    H := F18 + 2;
    W := F14 + 2;
    if not P1.F1C8.F15C then Sign := -1 else Sign := 1;
    CY := P1.F18 - P1.F28;
    for I := 0 to H do begin
      P1.dep_0081AF84(I, A);
      CX := P1.F14 - P1.F24;
      for J := 0 to W do begin
        A[J].X := CX;
        A[J].Y := CY;
        A[J].N1C.X := CX;
        A[J].N1C.Y := CY;
        if -P1.F1C8.FA0.F4 * 0.5 > CX then
          P1.F48(A[J].F8, A[J].FC, A[J].X + P1.F24, A[J].Y, A[J].N1C.X)
        else if P1.F1C8.FA0.F4 * 0.5 < CX then
          P1.F48(A[J].F8, A[J].FC, A[J].X - P1.F24, A[J].Y, A[J].N1C.X)
        else if -P1.F1C8.FA0.F8 * 0.5 > CY then
          P1.F48(A[J].F8, A[J].FC, A[J].X, A[J].Y + P1.F28, A[J].N1C.X)
        else if P1.F1C8.FA0.F8 * 0.5 < CY then
          P1.F48(A[J].F8, A[J].FC, A[J].X, A[J].Y - P1.F28, A[J].N1C.X)
        else
          P1.F48(A[J].F8, A[J].FC, A[J].X, A[J].Y, A[J].N1C.X);
        CX := CX + P1.F24;
      end;
      CY := CY + P1.F28;
    end;
    Dec(W);
    Dec(H);
    for I := 1 to H do begin
      P1.dep_0081AF84(I - 1, C);
      P1.dep_0081AF84(I, A);
      P1.dep_0081AF84(I + 1, B);
      M := P1.F1C8.FA0;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      J := J;
      for J := 1 to W do begin
        N1 := 0;
        N2 := 0;
        S1 := 0;
        S2 := 0;
        if ((M.dep_0082F1C8(dep_004A6A5C(A[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J-1].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(A[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J-1].Y))).FA4 = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J-1].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J-1].Y))).FA4 = nil) then begin
          S1 := (A[J - 1].F8 - A[J].F8) * P1.F2C;
          Inc(N1);
        end;
        if ((M.dep_0082F1C8(dep_004A6A5C(A[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(A[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J].Y))).FA4 = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J].Y))).FA4 = nil) then begin
          S1 := S1 + (A[J].F8 - A[J + 1].F8) * P1.F2C;
          Inc(N1);
        end;
        if ((M.dep_0082F1C8(dep_004A6A5C(A[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J-1].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(A[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J-1].Y))).FA4 = nil) or ((M.dep_0082F1C8(dep_004A6A5C(A[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(A[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(A[J].Y))).FA4 = nil) then begin
          S2 := (C[J].F8 - A[J].F8) * P1.F30;
          Inc(N2);
        end;
        if ((M.dep_0082F1C8(dep_004A6A5C(B[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J-1].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J-1].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J-1].Y))).FA4 = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J].Y))) = nil) or ((M.dep_0082F1C8(dep_004A6A5C(B[J].X) + M.F4 div 2, M.F8 div 2 - dep_004A6A5C(B[J].Y))).FA4 = nil) then begin
          S2 := S2 + (A[J].F8 - B[J].F8) * P1.F30;
          Inc(N2);
        end;
        if (N1 > 0) and (N2 > 0) then
          A[J].N := dep_004A3308(dep_004A2144(S1 / N1, S2 / N2, Sign))
        else
          A[J].N := dep_008FC358^;
      end;
      if I > 1 then dep_00818824(W, C, A, P1);
    end;
    for K := P1.F1C4 - 1 downto 0 do begin
        if P1.F1C0[K].FC <= 0 then Continue;
        if P1.F1C0[K].F4 then Continue;
        L10.P := dep_008187E4;
        L10.P.F4 := P1.F1C0[K].F0;
        dep_004AFD84(L10.P.dep_0081A8E4, $1300);
        try
          if not P1.dep_0081AC70(L10.P.F4) then
            for J := 0 to P1.F1C0[K].FC - 1 do begin
              dep_004AFC6C(5);
              V4 := P1.F1C0[K].F8[J].F4 * 11;
              P1.F1C8.dep_0081831C(PSArr(P1.F1B8)[V4], PSArr(P1.F1B8)[V4 + 1], PSArr(P1.F1B8)[V4 + 2], PSArr(P1.F1B8)[V4 + 4], P1.F1C0[K].F8[J].F18, P1.F1B8[P1.F1C0[K].F8[J].F4].F20);
              P1.F1C8.dep_0081831C(P1.F1B8[P1.F1C0[K].F8[J].F0].X, P1.F1B8[P1.F1C0[K].F8[J].F0].Y, P1.F1B8[P1.F1C0[K].F8[J].F0].Z, TTer(P1).F1B8[P1.F1C0[K].F8[J].F0].F10, P1.F1C0[K].F8[J].F10, P1.F1B8[P1.F1C0[K].F8[J].F0].F20);
              P1.F1C8.dep_0081831C(P1.F1B8[P1.F1C0[K].F8[J].F8].X, P1.F1B8[P1.F1C0[K].F8[J].F8].Y, P1.F1B8[P1.F1C0[K].F8[J].F8].Z, TTer(P1).F1B8[P1.F1C0[K].F8[J].F8].F10, P1.F1C0[K].F8[J].F20, P1.F1B8[P1.F1C0[K].F8[J].F8].F20);
              P1.F1C8.dep_0081831C(P1.F1B8[P1.F1C0[K].F8[J].FC].X, P1.F1B8[P1.F1C0[K].F8[J].FC].Y, P1.F1B8[P1.F1C0[K].F8[J].FC].Z, TTer(P1).F1B8[P1.F1C0[K].F8[J].FC].F10, P1.F1C0[K].F8[J].F28, P1.F1B8[P1.F1C0[K].F8[J].FC].F20);
              dep_004AFCD4;
              Inc(F28, 2);
            end
          else
            for J := 0 to P1.F1C0[K].FC - 1 do begin
              dep_004AFC6C(5);
              V4 := P1.F1C0[K].F8[J].F4 * 11;
              P1.F1C8.dep_00818428(PSArr(P1.F1B8)[V4], PSArr(P1.F1B8)[V4 + 1], PSArr(P1.F1B8)[V4 + 2], PSArr(P1.F1B8)[V4 + 4], P1.F1C0[K].F8[J].F18, P1.F1C0[K].F8[J].F38, P1.F1B8[P1.F1C0[K].F8[J].F4].F20);
              P1.F1C8.dep_00818428(P1.F1B8[P1.F1C0[K].F8[J].F0].X, P1.F1B8[P1.F1C0[K].F8[J].F0].Y, P1.F1B8[P1.F1C0[K].F8[J].F0].Z, P1.F1B8[P1.F1C0[K].F8[J].F0].F10, P1.F1C0[K].F8[J].F10, P1.F1C0[K].F8[J].F30, P1.F1B8[P1.F1C0[K].F8[J].F0].F20);
              P1.F1C8.dep_00818428(P1.F1B8[P1.F1C0[K].F8[J].F8].X, P1.F1B8[P1.F1C0[K].F8[J].F8].Y, P1.F1B8[P1.F1C0[K].F8[J].F8].Z, P1.F1B8[P1.F1C0[K].F8[J].F8].F10, P1.F1C0[K].F8[J].F20, P1.F1C0[K].F8[J].F40, P1.F1B8[P1.F1C0[K].F8[J].F8].F20);
              P1.F1C8.dep_00818428(P1.F1B8[P1.F1C0[K].F8[J].FC].X, P1.F1B8[P1.F1C0[K].F8[J].FC].Y, P1.F1B8[P1.F1C0[K].F8[J].FC].Z, P1.F1B8[P1.F1C0[K].F8[J].FC].F10, P1.F1C0[K].F8[J].F28, P1.F1C0[K].F8[J].F48, P1.F1B8[P1.F1C0[K].F8[J].FC].F20);
              dep_004AFCD4;
              Inc(F28, 2);
            end;
        finally
          dep_004AFCDC;
        end;
    end;
    if P3 then begin
      S1 := dep_0043A1F4(TTer(P1).F1C8.FA0.F4, P1.F1C8.FA0.F8);
      F20 := dep_004BF33C.dep_004C05A4;
      F20.dep_004C06C0;
      dep_004AFD84(dep_0081A85C, $1300);
      dep_004AFC6C(5);
    for I := 1 to H - 1 do
      if I mod 2 <> 0 then begin
        P1.dep_0081AF84(I, A);
        P1.dep_0081AF84(I + 2, B);
        for J := 1 to W do
          if J mod 2 <> 0 then begin
            if P1.F1C8.F150 then dep_004AFCA4(@B[J].FC);
            dep_004AFD94(@B[J].N);
            V.X := (S1 / 2 + B[J].X) / S1;
            V.Y := (S1 / 2 + B[J].Y) / S1;
            TPV(dep_008FC144^ + 0)(@V);
            dep_004AFEA4(B[J].X, B[J].Y, B[J].F8, 1);
            if P1.F1C8.F150 then dep_004AFCA4(@A[J].FC);
            dep_004AFD94(@A[J].N);
            V.X := (S1 / 2 + A[J].X) / S1;
            V.Y := (S1 / 2 + A[J].Y) / S1;
            TPV(dep_008FC144^ + 0)(@V);
            dep_004AFEA4(A[J].X, A[J].Y, A[J].F8, 1);
          end;
        if H - 2 > I then begin
          dep_004AFEA4(A[W].X, A[W].Y, A[W].F8, 1);
          P1.dep_0081AF84(I + 4, B);
          dep_004AFEA4(B[1].X, B[1].Y, B[1].F8, 1);
        end;
        Inc(F2C, W * 2);
      end;
      dep_004AFCD4;
      dep_004AFCDC;
    end;
    F24 := False;
  end;
end;

end.
