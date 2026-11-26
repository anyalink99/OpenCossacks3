unit GB0077C264;
interface
type
TCol4 = record R, G, B, A: Single; end;
TItem = packed record F0: Integer; F4: Byte; F5, F9, FD, F11, F15, F19, F1D, F21, F25, F29, F2D, F31, F35, F39, F3D, F41: Single; Pad: array[0..2] of Byte; end;
TArr = array[0..4] of TItem;
TGLMT = procedure(T: Cardinal; S, U: Single); stdcall;
TGLU = procedure(X: Cardinal); stdcall;
TGLS = class(TObject) Pad0: array[0..$8C-5] of Byte; F8C: set of 0..31; Pad1: array[0..$115-$90-1] of Byte; F115: Byte;
  Pad2: array[0..$131-$116-1] of Byte; F131: Byte; F132: Byte; F133: Byte; Pad3: array[0..$150-$134-1] of Byte; F150, F154: Integer;
  procedure dep_0088F2D0(X: Integer); procedure dep_0088FB14(B: Byte); procedure dep_0088EFE8(B: Byte); procedure dep_0088EF90(B: Byte);
  procedure dep_0088FC8C(A, B: Integer); procedure dep_0088FB78(A, B: Byte); procedure dep_0088F7BC; procedure dep_0088F318(X: Integer);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
end;
TP1 = packed record Pad0: array[0..$3C-1] of Byte; F3C, F40: Integer; Pad1: array[0..$64-$44-1] of Byte; F64: TGLS; end;
T4F = class(TObject)
  procedure dep_004F00DC(const P: TP1); procedure dep_004F0304(const P: TP1; const C: TCol4); procedure dep_004F025C(const P: TP1); procedure dep_004F047C(const P: TP1);
end;
T34 = class(TObject) function dep_004F0BE4(X: Integer): T4F; end;
TAC = class(TObject) Pad0: array[0..$34-5] of Byte; F34: T34; end;
T872 = class(TObject) Pad0: array[0..$44-5] of Byte; F44: TCol4; Pad1: array[0..$84-$54-1] of Byte; F84: Boolean; end;
TCC = class(TObject) Pad0: array[0..$AC-5] of Byte; FAC: TAC; function dep_0081872C: T872; end;
T114 = class(TObject) Pad0: array[0..$CC-5] of Byte; FCC: TCC; end;
TV24 = class(TObject)
  procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract;
  procedure V4; virtual; abstract; procedure V5; virtual; abstract; procedure V6; virtual; abstract; procedure V7; virtual; abstract;
  procedure V8; virtual; abstract; procedure V9; virtual; abstract; procedure V10; virtual; abstract; procedure V11; virtual; abstract;
  class function V12: Cardinal; virtual; abstract;
end;
TE = class(TObject) Pad0: array[0..$24-5] of Byte; F24: TV24;
  procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract;
  procedure V4; virtual; abstract; procedure V5; virtual; abstract;
  function dep_004ED140: Boolean; function dep_004ED284: Boolean; procedure dep_004EC794(const P: TP1); procedure dep_004ECB24(const P: TP1);
end;
TP3 = class(TObject) function dep_004EF158: TE; end;
TP2 = class(TObject) F4, F8: Integer; procedure dep_0059B808(I, J: Integer; var C: TCol4); end;
TX = class(TObject) Pad0: array[0..$114-5] of Byte; F114: T114;
  procedure dep_0077B99C(P: TP3);
  function dep_007891DC: Boolean;
  procedure dep_0077BEB8(P: TP2; var A: TArr; X, Y: Single; var N: Byte);
  procedure sub_0077C264(const P1: TP1; P2: TP2; P3: TP3; P4: Integer);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFB1C(M: Cardinal); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004A35F4(var C: TCol4; S: Single);
var dep_008FC914: ^Boolean; dep_008FC39C: ^Integer; dep_008FBB90: ^Integer; dep_008FA570: array[Boolean] of Integer;
implementation
procedure TGLS.dep_0088F2D0(X: Integer); begin end;
procedure TGLS.dep_0088FB14(B: Byte); begin end;
procedure TGLS.dep_0088EFE8(B: Byte); begin end;
procedure TGLS.dep_0088EF90(B: Byte); begin end;
procedure TGLS.dep_0088FC8C(A, B: Integer); begin end;
procedure TGLS.dep_0088FB78(A, B: Byte); begin end;
procedure TGLS.dep_0088F7BC; begin end;
procedure TGLS.dep_0088F318(X: Integer); begin end;
procedure TGLS.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure T4F.dep_004F00DC(const P: TP1); begin end;
procedure T4F.dep_004F0304(const P: TP1; const C: TCol4); begin end;
procedure T4F.dep_004F025C(const P: TP1); begin end;
procedure T4F.dep_004F047C(const P: TP1); begin end;
function T34.dep_004F0BE4(X: Integer): T4F; begin Result := nil; end;
function TCC.dep_0081872C: T872; begin Result := nil; end;
function TE.dep_004ED140: Boolean; begin Result := False; end;
function TE.dep_004ED284: Boolean; begin Result := False; end;
procedure TE.dep_004EC794(const P: TP1); begin end;
procedure TE.dep_004ECB24(const P: TP1); begin end;
function TP3.dep_004EF158: TE; begin Result := nil; end;
procedure TP2.dep_0059B808(I, J: Integer; var C: TCol4); begin end;
procedure TX.dep_0077B99C(P: TP3); begin end;
function TX.dep_007891DC: Boolean; begin Result := False; end;
procedure TX.dep_0077BEB8(P: TP2; var A: TArr; X, Y: Single; var N: Byte); begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFB1C(M: Cardinal); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004A35F4(var C: TCol4; S: Single); begin end;
procedure TX.sub_0077C264(const P1: TP1; P2: TP2; P3: TP3; P4: Integer);
var L5: Boolean; LC, L10: Integer; L11, L12, L13: Byte; L14, L15, L16, L17: Boolean; J, I: Integer; X, Y, SX, SY: Single; Cnt: Byte;
  Arr: TArr; Col: TCol4; N, K: Integer;
begin
  dep_0077B99C(P3);
  if not P3.dep_004EF158.dep_004ED140 then P3.dep_004EF158.V5;
  if not dep_008FC914^ then Exit;
  dep_004AFD74($1700); dep_004AFDCC; dep_004AFD4C; dep_004AFDEC(1 / 256, 1 / 256, 1);
  dep_004AFD74($1701); dep_004AFDCC; dep_004AFD4C; dep_004AFC5C(0, 0, 512, 512);
  L5 := dep_007891DC;
  with P1.F64 do begin
    L13 := F115;
    L15 := 8 in F8C;
  end;
  L16 := 7 in P1.F64.F8C;
  L14 := 3 in P1.F64.F8C;
  with P1.F64 do begin
    LC := F150; L10 := F154; L11 := F131; L12 := F133;
  end;
  L17 := 20 in P1.F64.F8C;
  P1.F64.dep_0088F2D0(P4);
  dep_004AFB1C($4100);
  P1.F64.dep_0088FB14(3);
  SX := 512 / P2.F4;
  N := P2.F8;
  SY := 512 / N;
  for I := 0 to N - 1 do begin
    Y := I * SY + -256;
    for J := 0 to P2.F4 - 1 do begin
      X := J * SX + -256;
      dep_0077BEB8(P2, Arr, J - P2.F4 div 2, I - P2.F8 div 2, Cnt);
      for K := 0 to Cnt - 1 do begin
        if F114.FCC.dep_0081872C.F84 then F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F00DC(P1)
        else F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F0304(P1, F114.FCC.dep_0081872C.F44);
        P1.F64.dep_0088EFE8(8);
        P1.F64.dep_0088EFE8(7);
        dep_004AFC6C(7);
        TGLMT(dep_008FC39C^ + 0)($84C0, Arr[K].F1D, Arr[K].F21); TGLMT(dep_008FC39C^ + 0)($84C1, Arr[K].F25, Arr[K].F29); dep_004AFE7C(X, Y);
        TGLMT(dep_008FC39C^ + 0)($84C0, Arr[K].F15, Arr[K].F19); TGLMT(dep_008FC39C^ + 0)($84C1, Arr[K].F2D, Arr[K].F31); dep_004AFE7C(X + SX, Y);
        TGLMT(dep_008FC39C^ + 0)($84C0, Arr[K].FD, Arr[K].F11); TGLMT(dep_008FC39C^ + 0)($84C1, Arr[K].F35, Arr[K].F39); dep_004AFE7C(X + SX, Y + SY);
        TGLMT(dep_008FC39C^ + 0)($84C0, Arr[K].F5, Arr[K].F9); TGLMT(dep_008FC39C^ + 0)($84C1, Arr[K].F3D, Arr[K].F41); dep_004AFE7C(X, Y + SY);
        dep_004AFCD4;
        if F114.FCC.dep_0081872C.F84 then F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F025C(P1)
        else F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F047C(P1);
      end;
    end;
  end;
  P1.F64.dep_0088F7BC;
  if L5 then
    for I := 0 to P2.F8 - 1 do begin
      Y := I * SY + -256;
      for J := 0 to P2.F4 - 1 do begin
        X := J * SX + -256;
        dep_0077BEB8(P2, Arr, J - P2.F4 div 2, I - P2.F8 div 2, Cnt);
        for K := 0 to Cnt - 1 do begin
          if F114.FCC.dep_0081872C.F84 then F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F00DC(P1)
          else F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F0304(P1, F114.FCC.dep_0081872C.F44);
          P1.F64.dep_0088EFE8(8);
          P1.F64.dep_0088EFE8(7);
          P1.F64.dep_0088EF90(3);
          P1.F64.dep_0088FC8C($408, dep_008FA570[L5]);
          P2.dep_0059B808(I, J, Col);
          dep_004A35F4(Col, 0.5);
          P1.F64.dep_0088EFE8($14);
          P1.F64.dep_0088FB78(4, 6);
          dep_004AFC6C(7);
          dep_004AFCA4(@Col); dep_004AFE7C(X, Y);
          dep_004AFCA4(@Col); dep_004AFE7C(X + SX, Y);
          dep_004AFCA4(@Col); dep_004AFE7C(X + SX, Y + SY);
          dep_004AFCA4(@Col); dep_004AFE7C(X, Y + SY);
          dep_004AFCD4;
          P1.F64.dep_0088EFE8(3);
          P1.F64.dep_0088EF90($14);
          if F114.FCC.dep_0081872C.F84 then F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F025C(P1)
          else F114.FCC.FAC.F34.dep_004F0BE4(Arr[K].F0).dep_004F047C(P1);
        end;
      end;
    end;
  P1.F64.dep_0088F7BC;
  P1.F64.dep_0088FB14(L13);
  P1.F64.dep_0088F318(P4);
  P1.F64.dep_0088F0E0(7, L16);
  P1.F64.dep_0088F0E0(8, L15);
  if L5 then begin
    P1.F64.dep_0088FB78(L11, L12);
    P1.F64.dep_0088F0E0($14, L17);
    P1.F64.dep_0088F0E0(3, L14);
    P1.F64.dep_0088FC8C(LC, L10);
  end;
  dep_004AFC5C(0, 0, P1.F3C, P1.F40);
  dep_004AFD74($1701); dep_004AFDBC; dep_004AFD74($1700); dep_004AFDBC;
  if P3.dep_004EF158.dep_004ED284 then begin
    P3.dep_004EF158.dep_004EC794(P1);
    TGLU(dep_008FBB90^ + 0)(P3.dep_004EF158.F24.V12);
    P3.dep_004EF158.dep_004ECB24(P1);
  end;
end;
end.
