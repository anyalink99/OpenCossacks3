unit GB00814770;
interface
{$G+}
uses GC00814770;
type
TGL = class;
TP = packed record Pad0: array[0..$64-$0-1] of Byte; F64: TGL; end;
TSet8 = set of 0..7;
TR44 = record A: array[0..15] of Integer; end;
TRCC = record A: array[0..23] of Integer; end;
TV1C = record A, B: Single; end;
TM1 = procedure(X, Y: Single; var H: Single; var C: TVec4; var E: TV1C) of object;
TV = record PX, PY, PH: Single; PC: TVec4; PE: TV1C; PN: TVec3; end;
TCellB = class(TObject) Pad0: array[0..$A4-$4-1] of Byte; FA4: Integer; end;
TR89 = class(TObject) F4, F8, FC, F10: Single; F14, F18: Integer; end;
TM2 = procedure of object;
TX = class;
T190 = class(TObject) Pad0: array[0..$81-$4-1] of Byte; F81: Byte; Pad1: array[0..$84-$82-1] of Byte; F84: Integer;
  function dep_0085ABF8: Integer;
  procedure dep_0085AB7C(B: Byte); end;
TGL = class(TObject) Pad0: array[0..$8C-$4-1] of Byte; F8C: TSet8; F8D: TSet8; Pad1: array[0..$B0-$8E-1] of Byte; FB0: Cardinal; FB4: Cardinal; Pad2: array[0..$115-$B8-1] of Byte; F115: Byte; Pad3: array[0..$134-$116-1] of Byte; F134: Single; Pad4: array[0..$150-$138-1] of Byte; F150: Integer; F154: Integer;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F35C(A, B: Integer);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
  procedure dep_0088F7BC;
  procedure dep_0088FB14(B: Byte);
  procedure dep_0088FBC0(S: Single);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
  procedure dep_0088F244(A: T190; const B: TP);
  procedure dep_0088F1B8(A: T190; const B: TP; C: TX); end;
TList89 = class(TObject) Pad0: array[0..$C-$4-1] of Byte; FC: Integer;
  function dep_0089DF30(I: Integer): TList89;
  procedure dep_0089DD90(O: TObject);
  function dep_0081A8E4: Cardinal; end;
T12C = class(TObject) Pad0: array[0..$34-$4-1] of Byte; F34: TList89; F38: TList89; Pad1: array[0..$40-$3C-1] of Byte; F40: TM2; F48: TM1;
  procedure dep_0081AC98(A: Integer; B, C: Single);
  procedure dep_0081AE94(I: Integer; A, B: Single);
  procedure dep_0081AEAC(I: Integer; A, B: Single);
  function dep_0081AC70(I: Integer): Boolean; end;
TO8b = class(TObject) Pad0: array[0..$8-$4-1] of Byte; F8: Integer; end;
TO8 = class(TObject) F4: Integer; F8: TO8b; end;
TCell = class(TObject) Pad0: array[0..$24-$4-1] of Byte; F24: Boolean; Pad1: array[0..$28-$25-1] of Byte; F28: Integer;
  procedure dep_00818920(A: T12C; B: Byte);
  function dep_0081881C: Integer;
  function dep_00818808(K: Integer): TO8; end;
TFA0 = class(TObject) F4: Integer; F8: Integer;
  function dep_0082F1C8(X, Y: Integer): TCellB; end;
T40 = class(TObject) procedure dep_004F00DC(const P: TP);
  procedure dep_004F0304(const P: TP; var R: TR44);
  procedure dep_004F025C(const P: TP);
  procedure dep_004F047C(const P: TP); end;
TL4F = class(TObject) function dep_004F0BE4(I: Integer): T40; end;
TFAC = class(TObject) Pad0: array[0..$34-$4-1] of Byte; F34: TL4F; end;
TF18 = class(TObject) Pad0: array[0..$44-$4-1] of Byte; F44: TR44; F84: Boolean; end;
TFA8 = class(TObject) Pad0: array[0..$18-$4-1] of Byte; F18: TF18; end;
T178 = class(TObject) Pad0: array[0..$190-$4-1] of Byte; F190: T190; end;
TX = class(TObject) Pad0: array[0..$A0-$4-1] of Byte; FA0: TFA0; Pad1: array[0..$A8-$A4-1] of Byte; FA8: TFA8; FAC: TFAC; FB0: TM2; FB8: TM1; FC0: TM1; Pad2: array[0..$C9-$C8-1] of Byte; FC9: Byte; FCA: TSet8; Pad3: array[0..$CC-$CB-1] of Byte; FCC: TRCC; F12C: T12C; F130: array of array of TCell; Pad4: array[0..$13C-$134-1] of Byte; F13C: Integer; Pad5: array[0..$148-$140-1] of Byte; F148: TSet8; F149: TSet8; Pad6: array[0..$14C-$14A-1] of Byte; F14C: Integer; F150: Byte; Pad7: array[0..$154-$151-1] of Byte; F154: Single; F158: Single; F15C: Boolean; Pad8: array[0..$168-$15D-1] of Byte; F168: Byte; Pad9: array[0..$178-$169-1] of Byte; F178: T178; Pad10: array[0..$18C-$17C-1] of Byte; F18C: TVec3; F198: TVec3;
  procedure dep_008185C0(X, Y: Single; var H: Single; var C: TVec4; var E: TV1C);
  procedure dep_00818554(X, Y: Single; var H: Single; var C: TVec4; var E: TV1C);
  procedure dep_00812E34;
  procedure dep_0081805C;
  function dep_0081827C(S: Single): Integer;
  function dep_008182CC(S: Single): Integer;
  procedure sub_00814EF8(const P: TP);
end;
procedure dep_00828E3C(var A: TRCC; var B, C: TVec3);
procedure dep_004AFC4C(A, B, C: Integer); stdcall;
procedure dep_004AFBBC(A: Integer; P: Pointer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC7C(A: Cardinal); stdcall;
procedure dep_004AFC94(P: Pointer); stdcall;
procedure dep_004AFC6C(A: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
function dep_004A6A5C(S: Single): Integer;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A3308(const A: TVec3): TVec3;
var dep_008FA6A0: array[0..255] of Integer;
implementation
procedure dep_00828E3C(var A: TRCC; var B, C: TVec3); begin end;
procedure dep_004AFC4C(A, B, C: Integer); stdcall; begin end;
procedure dep_004AFBBC(A: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC7C(A: Cardinal); stdcall; begin end;
procedure dep_004AFC94(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
function T190.dep_0085ABF8: Integer; begin Result := 0; end;
procedure T190.dep_0085AB7C(B: Byte); begin end;
procedure TGL.dep_0088EFE8(B: Byte); begin end;
procedure TGL.dep_0088F35C(A, B: Integer); begin end;
procedure TGL.dep_0088EF90(B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TGL.dep_0088F7BC; begin end;
procedure TGL.dep_0088FB14(B: Byte); begin end;
procedure TGL.dep_0088FBC0(S: Single); begin end;
procedure TGL.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure TGL.dep_0088F244(A: T190; const B: TP); begin end;
procedure TGL.dep_0088F1B8(A: T190; const B: TP; C: TX); begin end;
function TList89.dep_0089DF30(I: Integer): TList89; begin Result := nil; end;
procedure TList89.dep_0089DD90(O: TObject); begin end;
function TList89.dep_0081A8E4: Cardinal; begin Result := 0; end;
procedure T12C.dep_0081AC98(A: Integer; B, C: Single); begin end;
procedure T12C.dep_0081AE94(I: Integer; A, B: Single); begin end;
procedure T12C.dep_0081AEAC(I: Integer; A, B: Single); begin end;
function T12C.dep_0081AC70(I: Integer): Boolean; begin Result := False; end;
procedure TCell.dep_00818920(A: T12C; B: Byte); begin end;
function TCell.dep_0081881C: Integer; begin Result := 0; end;
function TCell.dep_00818808(K: Integer): TO8; begin Result := nil; end;
procedure T40.dep_004F00DC(const P: TP); begin end;
procedure T40.dep_004F0304(const P: TP; var R: TR44); begin end;
procedure T40.dep_004F025C(const P: TP); begin end;
procedure T40.dep_004F047C(const P: TP); begin end;
function TL4F.dep_004F0BE4(I: Integer): T40; begin Result := nil; end;
procedure TX.dep_008185C0(X, Y: Single; var H: Single; var C: TVec4; var E: TV1C); begin end;
procedure TX.dep_00818554(X, Y: Single; var H: Single; var C: TVec4; var E: TV1C); begin end;
function TFA0.dep_0082F1C8(X, Y: Integer): TCellB; begin Result := nil; end;
procedure TX.dep_00812E34; begin end;
procedure TX.dep_0081805C; begin end;
function TX.dep_0081827C(S: Single): Integer; begin Result := 0; end;
function TX.dep_008182CC(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00814EF8(const P: TP);
var Y0, X0, Y1, X1, I, J: Integer; L21: Byte; L28: Single; L29, L2A: Boolean; L30, L34: Cardinal; L38, L3C: Integer;
  L40: T40; L44: Integer; L45: Byte; L60: TVec4;
  Cell: TCell; O: TO8; K, K2, K3, R: Integer; L: TList89; B3: Boolean;

  procedure dep_008145E4(A, B: Integer; C: TVec4; D: Single);
  begin
    if Self.F12C.F38.FC = A then P.F64.dep_0088F7BC;
    if Y0 + X0 + Y1 + X1 + I + J = 0 then Exit;
  end;

  procedure sub_00814770(C: TVec4; D: Single);
  var I4: Integer; L8: TR89; SX, SY, H1, H3, H2, H4, S1, S2: Single; N1, N2, Dir: Integer; V: TV;
  begin
    with V do begin
    dep_004AFC94(@C);
    if not F15C then Dir := -1 else Dir := 1;
    for I4 := F12C.F38.FC - 1 downto 0 do begin
      L8 := TR89(F12C.F38.dep_0089DF30(I4));
      SX := (L8.FC - L8.F4) / L8.F14;
      SY := (L8.F10 - L8.F8) / L8.F18;
      PX := L8.F4;
      while PX <= L8.FC do begin
        dep_004AFC6C(1);
        PY := L8.F8;
        with Self.FA0 do
        while PY <= L8.F10 do begin
        F12C.F48(PX, PY, PH, PC, PE);
        F12C.F48(PX - SX, PY, H1, PC, PE);
        F12C.F48(PX + SX, PY, H2, PC, PE);
        F12C.F48(PX, PY - SY, H3, PC, PE);
        F12C.F48(PX, PY + SY, H4, PC, PE);
        N1 := 0;
        N2 := 0;
        S1 := 0;
        S2 := 0;
        if (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)).FA4 = 0) or
          (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)).FA4 = 0) then begin
          S1 := (H1 - PH) * 1.0;
          Inc(N1);
        end;
        if (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)).FA4 = 0) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)).FA4 = 0) then begin
          S1 := (PH - H2) * 1.0 + S1;
          Inc(N1);
        end;
        if (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)).FA4 = 0) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY)).FA4 = 0) then begin
          S2 := (H3 - PH) * 1.0;
          Inc(N2);
        end;
        if (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX - 1.0) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)).FA4 = 0) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)) = nil) or
          (dep_0082F1C8(dep_004A6A5C(PX) + F4 div 2, F8 div 2 - dep_004A6A5C(PY + 1.0)).FA4 = 0) then begin
          S2 := (PH - H4) * 1.0 + S2;
          Inc(N2);
        end;
        if (N1 > 0) and (N2 > 0) then PN := dep_004A3308(dep_004A2144(S1 / N1, S2 / N2, Dir))
        else PN := dep_008F4A80;
        dep_004AFE94(PX, PY, PH);
        dep_004AFE94(PX + PN.X * D, PY + PN.Y * D, PH + PN.Z * D);
        PY := PY + SY;
        end;
        dep_004AFCD4;
        PX := PX + SX;
      end;
    end;
    end;
  end;

begin
  if (FA0 = nil) or (FA0.F4 = 0) or (FA0.F8 = 0) or (FAC = nil) then Exit;
  if Assigned(FB8) then F12C.F48 := FB8
  else if Assigned(FC0) then F12C.F48 := dep_008185C0
  else F12C.F48 := dep_00818554;
  if Assigned(FB0) then F12C.F40 := FB0
  else F12C.F40 := dep_00812E34;
  if 0 in F148 then dep_0081805C;
  dep_00828E3C(FCC, F18C, F198);
  X0 := dep_0081827C(F18C.X);
  Y0 := dep_008182CC(F18C.Z);
  X1 := dep_0081827C(F198.X);
  Y1 := dep_008182CC(F198.Z);
  F12C.dep_0081AC98(F13C, F154, F158);
  if F130 <> nil then
    for I := X0 to X1 do begin
      F12C.dep_0081AE94(I, F13C * I - FA0.F4 div 2, (I + 1) * F13C - FA0.F4 div 2);
      for J := Y0 to Y1 do begin
        Cell := F130[I][J];
        if Cell.F24 then begin
          F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
          Cell.dep_00818920(F12C, F168);
        end;
        for K := Cell.dep_0081881C - 1 downto 0 do begin
          O := Cell.dep_00818808(K);
          if (O.F8 = nil) or (O.F8.F8 = 0) then begin
            Cell.F24 := True;
            Break;
          end;
          if (O.F4 >= 0) and (O.F4 < F12C.F34.FC) then
            F12C.F34.dep_0089DF30(O.F4).dep_0089DD90(O);
        end;
        if Cell.F24 then begin
          F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
          Cell.dep_00818920(F12C, F168);
          for K := Cell.dep_0081881C - 1 downto 0 do begin
            O := Cell.dep_00818808(K);
            if (O.F4 >= 0) and (O.F4 < F12C.F34.FC) then
              F12C.F34.dep_0089DF30(O.F4).dep_0089DD90(O);
          end;
        end;
        F12C.F38.dep_0089DD90(Cell);
        F14C := F14C + Cell.F28;
      end;
    end;
  if (1 in F149) or (F150 <> 0) then begin
    if 1 in F149 then begin
      L2A := 4 in P.F64.F8C;
      L30 := P.F64.FB0;
      L34 := P.F64.FB4;
      P.F64.dep_0088EFE8(4);
      P.F64.dep_0088F35C($408, $1B02);
    end;
    if F150 <> 0 then begin
      L29 := 3 in P.F64.F8C;
      L38 := P.F64.F150;
      L3C := P.F64.F154;
      P.F64.dep_0088EF90(3);
      P.F64.dep_0088FC8C($408, dep_008FA6A0[F150]);
      P.F64.dep_0088F7BC;
    end;
  end;
  if FC9 <> 2 then begin
    L21 := P.F64.F115;
    P.F64.dep_0088FB14(3);
    for K2 := 0 to F12C.F34.FC - 1 do begin
      L := F12C.F34.dep_0089DF30(K2);
      if L.FC > 0 then begin
        L40 := FAC.F34.dep_004F0BE4(K2);
        if FA8.F18.F84 then L40.dep_004F00DC(P)
        else L40.dep_004F0304(P, FA8.F18.F44);
        if not F12C.dep_0081AC70(K2) then begin
          dep_004AFC4C($DE1, $2802, $812F);
          dep_004AFC4C($DE1, $2803, $812F);
        end;
        if FC9 = 1 then P.F64.dep_0088F35C($408, $1B01);
        for K3 := L.FC - 1 downto 0 do begin
          dep_004AFC7C(L.dep_0089DF30(K3).dep_0081A8E4);
          Inc(dep_008F6200);
        end;
        if FA8.F18.F84 then L40.dep_004F025C(P)
        else L40.dep_004F047C(P);
      end;
    end;
    P.F64.dep_0088FB14(L21);
    Inc(dep_008F61FC, F14C);
  end;
  if not (0 in FCA) and (FCA <> []) then begin
    R := F178.F190.dep_0085ABF8;
    L44 := F178.F190.F84;
    L45 := F178.F190.F81;
    if R <> 0 then P.F64.dep_0088F244(F178.F190, P);
    B3 := 0 in P.F64.F8D;
    L28 := P.F64.F134;
    L21 := P.F64.F115;
    dep_004AFBBC($B00, @L60);
    P.F64.dep_0088EFE8(8);
    P.F64.dep_0088FBC0(1);
    P.F64.dep_0088FB14(3);
    if 4 in FCA then dep_008145E4(1, 1, dep_008F590C, 0.05);
    if 3 in FCA then dep_008145E4(2, 2, dep_008F592C, 0.05);
    if 2 in FCA then dep_008145E4(4, 4, dep_008F597C, 0.05);
    if 1 in FCA then dep_008145E4(F13C, F13C, dep_008F595C, 0.05);
    if 5 in FCA then sub_00814770(dep_008F58CC, 1.5);
    dep_004AFCA4(@L60);
    P.F64.dep_0088FB14(L21);
    P.F64.dep_0088FBC0(L28);
    P.F64.dep_0088F0E0(8, B3);
    if R <> 0 then begin
      F178.F190.F84 := L44;
      F178.F190.dep_0085AB7C(L45);
      P.F64.dep_0088F1B8(F178.F190, P, Self);
    end;
  end;
  if (1 in F149) or (F150 <> 0) then begin
    if 1 in F149 then begin
      P.F64.dep_0088F0E0(4, L2A);
      if L30 > 0 then P.F64.dep_0088F35C($404, L30);
      if L34 > 0 then P.F64.dep_0088F35C($405, L34);
    end;
    if F150 <> 0 then begin
      P.F64.dep_0088F0E0(3, L29);
      P.F64.dep_0088FC8C(L38, L3C);
    end;
  end;
end;

end.
