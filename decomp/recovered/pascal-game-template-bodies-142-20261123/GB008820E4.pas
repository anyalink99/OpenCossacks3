unit GB008820E4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TMat = array[0..15] of Single;
TOnH = procedure(X: Single; var Y: Single; Z: Single) of object;
TItem = class F4: TVec3; F10: Single; F14: Integer; F18: Single; F1C: TVec3; F28: Single; F2C: TVec3; F38: TVec4; end;
TItemArr = array[0..65535] of TItem;
PItemArr = ^TItemArr;
TIList = class Pad0: array[0..3] of Byte; F8: PItemArr; FC: Integer;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V48; virtual; abstract;
  function dep_0089DFCC: TItem;
  function dep_0089DF30(I: Integer): TItem;
  procedure dep_0089DDF4(L: TIList);
  procedure dep_0089DEC0(A, B: Integer); end;
TKey = class F4: TVec4; F14: Single; F18: Single; F1C: Single; F20: Single; F24: Single; F28: Single; F2C: Single; end;
TF4C = class Pad0: array[0..$C-5] of Byte; FC: Integer; end;
TF4 = class Pad0: array[0..$4C-5] of Byte; F4C: TF4C; F50: TIList; Pad1: array[0..3] of Byte; F58: Byte; Pad2: array[0..$60-$59-1] of Byte; F60: TOnH; Pad3: array[0..$8C-$68-1] of Byte; F8C: TVec3; F98: Single; Pad4: Byte; F9D: Boolean; Pad5: array[0..1] of Byte; FA0: Boolean; Pad6: array[0..2] of Byte; FA4: Single; FA8: Single; FAC: TVec4; FBC: TVec4;
  function dep_00883180(I: Integer): TKey; end;
TCam = class Pad0: array[0..3] of Byte; F8: TVec3; end;
TP2 = class Pad0: array[0..$A4-5] of Byte; FA4: TVec3; FB0: TVec3; FBC: TVec4; end;
TL = class F4: TF4; Pad0: array[0..$14-8-1] of Byte; F14: TIList; Pad1: array[0..$24-$18-1] of Byte; F24: Single; F28: Single; Pad2: array[0..$44-$2C-1] of Byte; F44: TKey;
  procedure sub_008820E4(P1: TCam; P2: TP2); end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC6C(A: Integer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A3950(const A, B: TVec3): Single;
function dep_004A3264(const A: TVec3): Single;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_00510528(const A, B: TVec3): TVec3;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
function dep_004A3308(const A: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
procedure dep_004A35D4(var A: TVec3; S: Single);
function dep_004A3F34(const Q: TVec4; A: Single): TMat;
function dep_004A4910(const A: TVec3; const M: TMat): TVec3;
implementation
function TIList.dep_0089DFCC: TItem; begin Result := nil; end;
function TIList.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TIList.dep_0089DDF4(L: TIList); begin end;
procedure TIList.dep_0089DEC0(A, B: Integer); begin end;
function TF4.dep_00883180(I: Integer): TKey; begin Result := nil; end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(A: Integer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3950(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3264(const A: TVec3): Single; begin Result := 0; end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure dep_004A35D4(var A: TVec3; S: Single); begin end;
function dep_004A3F34(const Q: TVec4; A: Single): TMat; begin end;
function dep_004A4910(const A: TVec3; const M: TMat): TVec3; begin end;
procedure TL.sub_008820E4(P1: TCam; P2: TP2);
var J: Integer; Cur: TKey; Nxt: TKey; L10: Integer; S14, Len, S1C, S20, S24: Single; B28: Boolean; L2C: TIList;
  I, N: Integer; It: TItem;
  V34, V44: TVec4; V54, V60, V6C, V78, V84, V90, V9C, VA8, VB4: TVec3; M: TMat; SavedC: TVec4; SavedN: TVec3;
begin
  L10 := F4.F4C.FC;
  N := F14.FC;
  if (N <= 1) or (L10 <= 0) then Exit;
  Len := 0;
  for I := 0 to N - 2 do
    Len := Len + dep_004A3910(F14.F8^[I].F4, F14.F8^[I + 1].F4);
  if Len <= 0 then Exit;
  dep_004AFBBC($B00, @SavedC);
  dep_004AFBBC($B02, @SavedN);
  case F4.F58 of
    1: dep_004AFC6C(5);
    0: dep_004AFC6C(3);
    2: dep_004AFC6C(4);
  end;
  S14 := 0;
  S20 := F28;
  S24 := F24 * 2 * Pi;
  V90 := dep_00510528(F14.dep_0089DFCC.F4, F14.F8^[F14.FC - 2].F4);
  B28 := True;
  for I := F14.FC - 1 downto 0 do begin
    It := F14.F8^[I];
    Cur := F4.dep_00883180(It.F14 mod L10);
    Nxt := F4.dep_00883180((It.F14 + 1) mod L10);
    S14 := S14 + It.F28;
    V84 := dep_00510528(It.F4, PVec3(Integer(P1) + 8)^);
    V84 := dep_004A3308(dep_004A2C00(F4.F8C, V84, F4.F98));
    if I > 0 then begin
      V9C := It.F1C;
      if (dep_004A3264(V9C) > 0) and (dep_004A3264(V90) > 0) and ((dep_004A29D0(V9C, V90) > 0) xor B28) then
        B28 := not B28;
      V90 := V9C;
    end;
    if B28 then VA8 := dep_004A2A60(V84, V9C) else VA8 := dep_004A2A60(V9C, V84);
    S1C := dep_004A2B6C(Cur.F20, Nxt.F20, It.F10) + F44.F20;
    if S1C <> 0 then begin
      S24 := 2 * Pi * It.F28 / S1C + S24;
      VB4 := dep_004A2338(It.F4, dep_004A368C(VA8, (dep_004A2B6C(Cur.F24, Nxt.F24, It.F10) + F44.F24) * (Sin(S14 / Len * Pi) * Cos(S24))));
    end else
      VB4 := It.F4;
    V34 := dep_004A238C(F44.F4, dep_004A2DB0(Cur.F4, Nxt.F4, It.F10));
    if S14 < F4.FA4 then begin
      S1C := S14 / F4.FA4;
      V44 := dep_004A2DB0(V34, F4.FAC, F4.FAC.W);
      V34 := dep_004A2DB0(V34, V44, S1C);
      V34.W := S1C;
    end;
    if Len - F4.FA8 < S14 then begin
      S1C := (Len - S14) / F4.FA8;
      V44 := dep_004A2DB0(V34, F4.FBC, F4.FBC.W);
      V34 := dep_004A2DB0(V34, V44, S1C);
      V34.W := S1C;
    end;
    case F4.F58 of
      1: begin
        dep_004AFCA4(@V34);
        dep_004AFD94(@V84);
        dep_004A35D4(VA8, dep_004A2B6C(Cur.F1C, Nxt.F1C, It.F10) + F44.F1C);
        V54 := dep_004A2338(VB4, VA8);
        V60 := dep_004A2504(VB4, VA8);
        S1C := dep_004A2B6C(Cur.F18, Nxt.F18, It.F10) + F44.F18;
        if S1C <> 0 then S20 := It.F28 / S1C + S20;
        if F4.F9D and Assigned(F4.F60) then begin
          F4.F60(V54.X, V54.Y, V54.Z);
          F4.F60(V60.X, V60.Y, V60.Z);
        end;
        dep_004AFDFC(0, S20);
        dep_004AFE9C(@V54);
        dep_004AFDFC(1, S20);
        dep_004AFE9C(@V60);
      end;
      0: begin
        dep_004AFCA4(@V34);
        if F4.F9D and Assigned(F4.F60) then
          F4.F60(VB4.X, VB4.Y, VB4.Z);
        dep_004AFE9C(@VB4);
      end;
      2: begin
        It.F2C := VB4;
        It.F38 := V34;
      end;
    end;
  end;
  if F4.F58 = 2 then begin
    if F4.FA0 then begin
      L2C := F4.F50;
      L2C.V48;
      L2C.dep_0089DDF4(F14);
      for I := 0 to L2C.FC - 1 do begin
        with L2C.F8^[I] do S14 := dep_004A3950(F4, P1.F8);
        for J := I + 1 to L2C.FC - 2 do begin
          It := L2C.F8^[J];
          S1C := dep_004A3950(It.F4, PVec3(Integer(P1) + 8)^);
          if S1C < S14 then begin
            S14 := S1C;
            L2C.dep_0089DEC0(I, J);
          end;
        end;
      end;
    end else
      L2C := F14;
    for I := L2C.FC - 1 downto 0 do begin
      It := L2C.dep_0089DF30(I);
      Cur := F4.dep_00883180(It.F14 mod L10);
      Nxt := F4.dep_00883180((It.F14 + 1) mod L10);
      VA8 := P2.FA4;
      V9C := P2.FB0;
      dep_004A35D4(VA8, (dep_004A2B6C(Cur.F1C, Nxt.F1C, It.F10) + F44.F1C) * 0.5);
      dep_004A35D4(V9C, (dep_004A2B6C(Cur.F1C, Nxt.F1C, It.F10) + F44.F1C) * 0.5);
      S1C := dep_004A2B6C(Cur.F28, Nxt.F28, It.F10) * It.F18 + dep_004A2B6C(Cur.F2C, Nxt.F2C, It.F10);
      M := dep_004A3F34(P2.FBC, S1C);
      VA8 := dep_004A4910(VA8, M);
      V9C := dep_004A4910(V9C, M);
      V54 := dep_004A2504(It.F2C, VA8);
      V54 := dep_004A2504(V54, V9C);
      V60 := dep_004A2504(It.F2C, VA8);
      V60 := dep_004A2338(V60, V9C);
      V6C := dep_004A2338(It.F2C, VA8);
      V6C := dep_004A2338(V6C, V9C);
      V78 := dep_004A2338(It.F2C, VA8);
      V78 := dep_004A2504(V78, V9C);
      dep_004AFCA4(@It.F38);
      dep_004AFDFC(0, 0);
      dep_004AFE9C(@V54);
      dep_004AFDFC(1, 0);
      dep_004AFE9C(@V60);
      dep_004AFDFC(1, 1);
      dep_004AFE9C(@V6C);
      dep_004AFDFC(0, 0);
      dep_004AFE9C(@V54);
      dep_004AFDFC(1, 1);
      dep_004AFE9C(@V6C);
      dep_004AFDFC(0, 1);
      dep_004AFE9C(@V78);
    end;
  end;
  dep_004AFCD4;
  dep_004AFD94(@SavedN);
  dep_004AFCA4(@SavedC);
end;
end.
