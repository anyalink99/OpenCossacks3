unit GB00819E58;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TCell = record X, Y, F8, FC: Single; Pad: array[0..2] of Integer; N1C: record X, Y: Single; end; N: TVec3; end;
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
  Pad1: array[0..183] of Byte;
  F15C: Boolean;
  property FA0b: TMap read FA0;
end;
TEv = procedure(var H, C: Single; X, Y: Single; var N: Single) of object;
TTer = class(TObject)
  Pad0: array[0..15] of Byte;
  F14, F18, F1C, F20, F24, F28, F2C, F30: Single;
  Pad1: array[0..19] of Byte;
  F48: TEv;
  Pad2: array[0..375] of Byte;
  F1C8: TS1C8;
  procedure dep_0081AF84(Row: Integer; var A: TCacheCellsLine);
end;
TD004C05A4 = class(TObject)
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TV2 = record X, Y: Single; end;
TPV = procedure(P: Pointer); stdcall;
PPV = ^TPV;
TP00819E58 = class(TObject)
  F4, F8, FC, F10: Single;
  F14, F18: Integer;
  Pad0: array[0..3] of Byte;
  F20: TD004C05A4;
  Pad1: array[0..7] of Byte;
  F2C: Integer;
  function dep_0081A85C: Cardinal;
  procedure dep_00818824(N: Integer; const C, A: TCacheCellsLine; P: TTer);
  procedure M(P1: TTer);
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
var dep_004BF33C: TD004C05A4C;
var dep_008FC358: PVec3;
var dep_008FC144: ^Integer;
implementation
function TMap.dep_0082F1C8(X, Y: Integer): TMapCell; begin end;
procedure TTer.dep_0081AF84(Row: Integer; var A: TCacheCellsLine); begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function TP00819E58.dep_0081A85C: Cardinal; begin end;
procedure TP00819E58.dep_00818824(N: Integer; const C, A: TCacheCellsLine; P: TTer); begin end;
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
procedure TP00819E58.M(P1: TTer);
var
  I, L10, L14: Integer;
  A, B, C: TCacheCellsLine;
  L24, L28: Integer;
  N1, N2: Integer;
  S1, S2: Single;
  V: TV2;
  CX, CY, Sign: Single;
  M: TMap;
  J: Integer;
begin
  F20.Free;
  F20 := nil;
  F2C := 0;
  F4 := P1.F14;
  F8 := P1.F18;
  FC := P1.F1C;
  F10 := P1.F20;
  F14 := dep_004A6A5C((P1.F1C - P1.F14) / P1.F24);
  J := dep_004A6A5C((P1.F20 - P1.F18) / P1.F28);
  F18 := J;
  Inc(J, 2);
  L14 := J;
  L10 := F14 + 2;
  if not P1.F1C8.F15C then Sign := -1 else Sign := 1;
  CY := P1.F18 - P1.F28;
  for I := 0 to L14 do begin
    P1.dep_0081AF84(I, A);
    CX := P1.F14 - P1.F24;
    for J := 0 to L10 do begin
      with A[J] do begin
        X := CX;
        Y := CY;
        with N1C do begin
          X := CX;
          Y := CY;
        end;
        P1.F48(F8, FC, X, Y, N1C.X);
      end;
      CX := CX + P1.F24;
    end;
    CY := CY + P1.F28;
  end;
  Dec(L10);
  Dec(L14);
  for I := 1 to L14 do begin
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
    for J := 1 to L10 do begin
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
    if I > 1 then dep_00818824(L10, C, A, P1);
  end;
  F20 := dep_004BF33C.dep_004C05A4;
  F20.dep_004C06C0;
  dep_004AFD84(dep_0081A85C, $1300);
  dep_004AFC6C(5);
  S1 := dep_0043A1F4(TTer(P1).F1C8.FA0.F4, P1.F1C8.FA0.F8);
  for I := 1 to L14 - 1 do
    if I mod 2 <> 0 then begin
      P1.dep_0081AF84(I, A);
      P1.dep_0081AF84(I + 2, B);
      for J := 1 to L10 do
        if J mod 2 <> 0 then begin
          dep_004AFD94(@B[J].N);
          V.X := (S1 / 2 + B[J].X) / S1;
          V.Y := (S1 / 2 + B[J].Y) / S1;
          TPV(dep_008FC144^ + 0)(@V);
          dep_004AFEA4(B[J].X, B[J].Y, B[J].F8, 1);
          dep_004AFD94(@A[J].N);
          V.X := (S1 / 2 + A[J].X) / S1;
          V.Y := (S1 / 2 + A[J].Y) / S1;
          TPV(dep_008FC144^ + 0)(@V);
          dep_004AFEA4(A[J].X, A[J].Y, A[J].F8, 1);
        end;
      if L14 - 2 > I then begin
        dep_004AFEA4(A[L10].X, A[L10].Y, A[L10].F8, 1);
        P1.dep_0081AF84(I + 4, B);
        dep_004AFEA4(B[1].X, B[1].Y, B[1].F8, 1);
      end;
      Inc(F2C, L10 * 2);
    end;
  dep_004AFCD4;
  dep_004AFCDC;
end;

end.
