unit GB0059D330;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TS8 = set of 0..7;

TM = class(TObject)
  function dep_004CA428: TVec4;
  procedure dep_004CA444(const V: TVec4);
end;
TOb = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Single;
  procedure dep_004E9A90(const V: TVec4);
  procedure dep_004E9A9C(N: Integer; S: Single);
  function dep_00890CD0(const V: TVec4): Integer;
end;
TNV = class(TObject)
  Pad0: array[0..19] of Byte;
  V18: TVec4;
end;
TN = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TN;
  function dep_004EF108: TN;
end;
TQ = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TN;
  Pad1: array[0..91] of Byte;
  F78: Integer;
end;
TA0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TQ;
end;
TAC = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TA0;
  Pad1: array[0..47] of Byte;
  FD4: TQ;
  Pad2: array[0..3] of Byte;
  FDC: Boolean;
end;
TR = class(TM)
  Pad0: array[0..159] of Byte;
  FA4: TOb;
  Pad1: array[0..23] of Byte;
  FC0: TOb;
  FC4: TOb;
  FC8: TOb;
  FCC: Byte;
end;
TC4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Boolean;
  function dep_00592B18: TM;
  function dep_00592AE0: TM;
  function dep_00592A6C: TR;
end;
TYA = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TYX = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TYA;
end;
TCC = class(TObject)
  Pad0: array[0..255] of Byte;
  F104: Boolean;
  F105: Boolean;
  function dep_00777A30: TYX;
end;
TCam = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TOb;
  F20: Single;
  F24: Single;
  F28: Byte;
  procedure dep_004D0BC8(S: Single);
  procedure dep_004D0BE4(S: Single);
  procedure dep_004D0C9C(B: Byte);
end;
TW50 = class(TObject)
  Pad0: array[0..279] of Byte;
  F11C: TOb;
  Pad1: array[0..11] of Byte;
  F12C: TCam;
end;
TW4C = class(TM)
  Pad0: array[0..179] of Byte;
  FB8: TVec4;
  procedure dep_007AE320(B: Boolean; var A, C, D: Single);
end;
TC007A4F58 = class(TW4C)
  Pad0: array[0..755] of Byte;
  F3BC: Boolean;
  Pad1: array[0..2] of Byte;
  F3C0: Single;
  F3C4: Single;
  F3C8: Single;
end;
TW5C = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW4C;
  F50: TW50;
end;
TF100 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Single;
end;
TB4 = class(TObject)
  Pad0: array[0..203] of Byte;
  FD0: TVec4;
end;
TA8 = class(TObject)
  function dep_00588988: TVec4;
  function dep_00588E80: TVec4;
  function dep_0058901C: TVec4;
  function dep_005891C4: TVec4;
  function dep_00589360: TVec4;
  function dep_005894FC: TVec4;
  function dep_005896A4: TVec4;
  function dep_0058A9E8(const V: TVec4): TVec4;
  function dep_0058AAD8(const V: TVec4): TVec4;
  function dep_0058ABC8: TVec4;
  function dep_0058AC98: TVec4;
  function dep_005887E0: TVec4;
  function dep_0058A3A0: TVec4;
  function dep_00589E40: Single;
  function dep_0058A0C8: Single;
  function dep_00589BB8: Single;
  function dep_0058A010: Byte;
  function dep_005899E8: Single;
  function dep_00589D88: Byte;
  function dep_0058A234: Single;
  function dep_00588B30: TVec4;
  function dep_0058A548: TVec4;
end;
TP0059D330 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW5C;
  Pad1: array[0..67] of Byte;
  FA4: Pointer;
  FA8: TA8;
  FAC: TAC;
  Pad2: array[0..3] of Byte;
  FB4: TB4;
  FB8: TM;
  FBC: TM;
  FC0: TM;
  FC4: TC4;
  Pad3: array[0..3] of Byte;
  FCC: TCC;
  FD0: Word;
  FD2: Word;
  FD4: Single;
  FD8: Single;
  FDC: Single;
  FE0: Word;
  FE2: Word;
  FE4: Single;
  FE8: Single;
  FEC: Single;
  Pad4: array[0..11] of Byte;
  FFC: Single;
  F100: TF100;
  function dep_005A193C(W1: Word; P3, P4: Integer; W2: Word; P6, P7: Integer; P8, P9: Single): TVec4;
  function dep_005A1A1C: Word;
  procedure M;
end;
function dep_004A36CC(const V: TVec4; S: Single): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
procedure dep_004A21A0(var V: TVec3; const S: TVec4);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A3418(var V: TVec4);
function dep_004A2A08(const A, B: TVec3): Single;
function dep_0043A1F4(A, B: Integer): Integer;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function dep_004A36CC(const V: TVec4; S: Single): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
procedure dep_004A21A0(var V: TVec3; const S: TVec4); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A2A08(const A, B: TVec3): Single; begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin end;
function TM.dep_004CA428: TVec4; begin end;
procedure TM.dep_004CA444(const V: TVec4); begin end;
procedure TOb.dep_004E9A90(const V: TVec4); begin end;
procedure TOb.dep_004E9A9C(N: Integer; S: Single); begin end;
function TOb.dep_00890CD0(const V: TVec4): Integer; begin end;
function TN.dep_004EF108: TN; begin end;
function TC4.dep_00592B18: TM; begin end;
function TC4.dep_00592AE0: TM; begin end;
function TC4.dep_00592A6C: TR; begin end;
function TCC.dep_00777A30: TYX; begin end;
procedure TCam.dep_004D0BC8(S: Single); begin end;
procedure TCam.dep_004D0BE4(S: Single); begin end;
procedure TCam.dep_004D0C9C(B: Byte); begin end;
procedure TW4C.dep_007AE320(B: Boolean; var A, C, D: Single); begin end;
function TA8.dep_00588988: TVec4; begin end;
function TA8.dep_00588E80: TVec4; begin end;
function TA8.dep_0058901C: TVec4; begin end;
function TA8.dep_005891C4: TVec4; begin end;
function TA8.dep_00589360: TVec4; begin end;
function TA8.dep_005894FC: TVec4; begin end;
function TA8.dep_005896A4: TVec4; begin end;
function TA8.dep_0058A9E8(const V: TVec4): TVec4; begin end;
function TA8.dep_0058AAD8(const V: TVec4): TVec4; begin end;
function TA8.dep_0058ABC8: TVec4; begin end;
function TA8.dep_0058AC98: TVec4; begin end;
function TA8.dep_005887E0: TVec4; begin end;
function TA8.dep_0058A3A0: TVec4; begin end;
function TA8.dep_00589E40: Single; begin end;
function TA8.dep_0058A0C8: Single; begin end;
function TA8.dep_00589BB8: Single; begin end;
function TA8.dep_0058A010: Byte; begin end;
function TA8.dep_005899E8: Single; begin end;
function TA8.dep_00589D88: Byte; begin end;
function TA8.dep_0058A234: Single; begin end;
function TA8.dep_00588B30: TVec4; begin end;
function TA8.dep_0058A548: TVec4; begin end;
function TP0059D330.dep_005A193C(W1: Word; P3, P4: Integer; W2: Word; P6, P7: Integer; P8, P9: Single): TVec4; begin end;
function TP0059D330.dep_005A1A1C: Word; begin end;
procedure TP0059D330.M;
var
  S0, S4, S8, SC, S10, S14, S18, S1C, S20, S24, S28: Single;
  A, B, C, D, E, F: TVec4;
  G, H: TVec3;
  I, J: TVec4;
  R: TR;
  CC: TCC;
  P: TW4C;
  Q: TW5C;
  C2: TCam;
  Cam: TCam;
  C1: TCam;
begin
  if (FA8 <> nil) and (F5C <> nil) and (F5C.F50 <> nil) and (FA4 <> nil) and (FC4 <> nil) then begin
    F5C.F50.F11C.dep_004E9A90(FA8.dep_00588988);
    if FC4.dep_00592B18 <> nil then A := FC4.dep_00592B18.dep_004CA428
    else A := dep_004A36CC(dep_005A193C(FE0, 0, 0, FE2, 0, 0, FE8, FEC), FE4);
    FC0.dep_004CA444(dep_004A238C(A, F5C.F4C.dep_004CA428));
    if FC4.dep_00592AE0 <> nil then B := FC4.dep_00592AE0.dep_004CA428
    else B := dep_004A36CC(dep_005A193C(FD0, 0, 0, FD2, 0, 0, FD8, FDC), FD4);
    C := dep_004A238C(B, F5C.F4C.dep_004CA428);
    FB8.dep_004CA444(C);
    FBC.dep_004CA444(C);
    R := FC4.dep_00592A6C;
    if R <> nil then begin
      if (dep_005A1A1C >= FD0) and (dep_005A1A1C < FD2) then begin
        if FC4.F1C then R.dep_004CA444(B);
        R.FC0.dep_004E9A90(FA8.dep_00588E80);
        R.FC4.dep_004E9A90(FA8.dep_0058901C);
        R.FC8.dep_004E9A90(FA8.dep_005891C4);
      end;
      if (dep_005A1A1C >= FE0) or (dep_005A1A1C < FE2) then begin
        if FC4.F1C then R.dep_004CA444(A);
        R.FC0.dep_004E9A90(FA8.dep_00589360);
        R.FC4.dep_004E9A90(FA8.dep_005894FC);
        R.FC8.dep_004E9A90(FA8.dep_005896A4);
      end;
      if R.FCC = 2 then R.FA4.dep_00890CD0(R.dep_004CA428);
    end;
    if (FAC.FA0.F44 <> nil) and (FAC.FA0.F44.F78 = 1) then begin
      if (F100 <> nil) and FAC.FDC and (FAC.FD4 <> nil) and (FAC.FD4.F78 = 1) then begin
        D := dep_004A2DB0(TNV(FAC.FA0.F44.F18.F18.F18).V18, TNV(FAC.FD4.F18.F18.F18).V18, F100.F28);
        E := dep_004A2DB0(TNV(FAC.FA0.F44.F18.dep_004EF108.F18).V18, TNV(FAC.FD4.F18.dep_004EF108.F18).V18, F100.F28);
      end else begin
        D := FA8.dep_0058A9E8(TNV(FAC.FA0.F44.F18.F18.F18).V18);
        E := FA8.dep_0058AAD8(TNV(FAC.FA0.F44.F18.dep_004EF108.F18).V18);
      end;
    end else if (F100 <> nil) and FAC.FDC and (FAC.FD4 <> nil) and (FAC.FD4.F78 = 1) then begin
      D := dep_004A2DB0(FA8.dep_0058ABC8, TNV(FAC.FD4.F18.F18.F18).V18, F100.F28);
      E := dep_004A2DB0(FA8.dep_0058AC98, TNV(FAC.FD4.F18.dep_004EF108.F18).V18, F100.F28);
    end else begin
      D := FA8.dep_005887E0;
      E := FA8.dep_0058A3A0;
    end;
    if (FCC <> nil) and FCC.F104 then begin
      F5C.F50.F12C.dep_004D0BC8(FA8.dep_00589E40);
      CC := FCC;
      if CC.F105 then
        F5C.F50.F12C.dep_004D0BE4(dep_0043A1F4(CC.dep_00777A30.FA0.F4, FCC.dep_00777A30.FA0.F8) * FA8.dep_0058A0C8)
      else
        F5C.F50.F12C.dep_004D0BE4(FA8.dep_00589BB8 * FA8.dep_0058A0C8);
      if F5C.F50.F12C.F28 <> FA8.dep_0058A010 then F5C.F50.F12C.dep_004D0C9C(FA8.dep_0058A010);
    end else begin
      F5C.F50.F12C.dep_004D0BC8(FA8.dep_005899E8);
      F5C.F50.F12C.dep_004D0BE4(FA8.dep_00589BB8 * FA8.dep_0058A0C8);
      if F5C.F50.F12C.F28 <> FA8.dep_00589D88 then F5C.F50.F12C.dep_004D0C9C(FA8.dep_00589D88);
    end;
    I := F5C.F4C.dep_004CA428;
    J := F5C.F4C.FB8;
    dep_004A21A0(G, FB8.dep_004CA428);
    H := dep_004A2504(G, PVec3(@I)^);
    H.Y := 0;
    S4 := dep_004A31FC(H);
    J.W := 0;
    dep_004A3418(J);
    S0 := dep_004A2A08(PVec3(@J)^, H);
    FFC := (S0 + S4) / (S4 * 2);
    F := dep_004A2DB0(E, D, FFC);
    F.W := FA8.dep_0058A234 * F.W;
    FB4.FD0 := dep_004A2DB0(FA8.dep_0058A548, FA8.dep_00588B30, FFC);
    F5C.F50.F12C.F1C.dep_004E9A90(F);
    if (F5C.F4C is TC007A4F58) and TC007A4F58(F5C.F4C).F3BC then begin
      F5C.F4C.dep_007AE320(True, S8, SC, S10);
      C1 := F5C.F50.F12C;
      Q := F5C;
      C2 := C1;
      S14 := C2.F20;
      S1C := C2.F24;
      S24 := C2.F1C.F24;
      with TC007A4F58(Q.F4C) do begin
        S18 := S14 * F3C0;
        S20 := S1C * F3C4;
        S28 := S24 * F3C8;
      end;
      Cam := F5C.F50.F12C;
      Cam.dep_004D0BC8(dep_004A2B6C(S14, S18, S10));
      Cam.dep_004D0BE4(dep_004A2B6C(S1C, S20, S10));
      if Cam.F20 > Cam.F24 then Cam.dep_004D0BE4(Cam.F20);
      Cam.F1C.dep_004E9A9C(3, dep_004A2B6C(S24, S28, S10));
    end;
  end;
end;

end.
