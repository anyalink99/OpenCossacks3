unit GB007E70E4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TS = class
  F4: TVec4; F14: TVec4;
  F24, F28, F2C, F30, F34: Single;
  F38: Boolean;
  F3C: TVec4; F4C: TVec4; F5C: TVec4;
  F6C: Boolean;
end;
TA = class procedure dep_00890CD0(const V: TVec4); end;
TB = class procedure dep_004E9A90(const V: TVec4); end;
TP = class
  Pad: array[0..$44-5] of Byte;
  F44: TA;
  Pad2: array[0..$A4-$48-1] of Byte;
  FA4: TA;
  Pad3: array[0..$C0-$A8-1] of Byte;
  FC0, FC4, FC8: TB;
  procedure dep_004CF6D4(V: Single);
  procedure dep_004CF6F4(V: Single);
  procedure dep_004CF78C(V: Single);
  procedure dep_004CF7AC(V: Single);
  procedure dep_004CF7CC(V: Single);
  procedure dep_004CF69C(V: Boolean);
  procedure dep_004CF74C(V: Boolean);
end;
TX = class
  procedure sub_007E70E4(P1: TP; P2: TS; A0: TS; T: Single);
end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A6A5C(V: Single): Integer;
implementation
procedure TA.dep_00890CD0(const V: TVec4); begin end;
procedure TB.dep_004E9A90(const V: TVec4); begin end;
procedure TP.dep_004CF6D4(V: Single); begin end;
procedure TP.dep_004CF6F4(V: Single); begin end;
procedure TP.dep_004CF78C(V: Single); begin end;
procedure TP.dep_004CF7AC(V: Single); begin end;
procedure TP.dep_004CF7CC(V: Single); begin end;
procedure TP.dep_004CF69C(V: Boolean); begin end;
procedure TP.dep_004CF74C(V: Boolean); begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
procedure TX.sub_007E70E4(P1: TP; P2: TS; A0: TS; T: Single);
begin
  if (P1 = nil) or ((P2 = nil) and (A0 = nil)) then Exit;
  if P2 = nil then begin
    P1.F44.dep_00890CD0(A0.F4);
    P1.FA4.dep_00890CD0(A0.F14);
    P1.dep_004CF6D4(A0.F24);
    P1.dep_004CF6F4(A0.F28);
    P1.dep_004CF78C(A0.F2C);
    P1.dep_004CF7AC(A0.F30);
    P1.dep_004CF7CC(A0.F34);
    P1.dep_004CF69C(A0.F38);
    P1.FC0.dep_004E9A90(A0.F3C);
    P1.FC4.dep_004E9A90(A0.F4C);
    P1.FC8.dep_004E9A90(A0.F5C);
    P1.dep_004CF74C(A0.F6C);
  end else if A0 = nil then begin
    P1.F44.dep_00890CD0(P2.F4);
    P1.FA4.dep_00890CD0(P2.F14);
    P1.dep_004CF6D4(P2.F24);
    P1.dep_004CF6F4(P2.F28);
    P1.dep_004CF78C(P2.F2C);
    P1.dep_004CF7AC(P2.F30);
    P1.dep_004CF7CC(P2.F34);
    P1.dep_004CF69C(P2.F38);
    P1.FC0.dep_004E9A90(P2.F3C);
    P1.FC4.dep_004E9A90(P2.F4C);
    P1.FC8.dep_004E9A90(P2.F5C);
    P1.dep_004CF74C(P2.F6C);
  end else begin
    P1.F44.dep_00890CD0(dep_004A2DB0(P2.F4, A0.F4, T));
    P1.FA4.dep_00890CD0(dep_004A2DB0(P2.F14, A0.F14, T));
    P1.dep_004CF6D4(dep_004A2B6C(P2.F24, A0.F24, T));
    P1.dep_004CF6F4(dep_004A2B6C(P2.F28, A0.F28, T));
    P1.dep_004CF78C(dep_004A2B6C(P2.F2C, A0.F2C, T));
    P1.dep_004CF7AC(dep_004A2B6C(P2.F30, A0.F30, T));
    P1.dep_004CF7CC(dep_004A2B6C(P2.F34, A0.F34, T));
    P1.dep_004CF69C(dep_004A6A5C(dep_004A2B6C(Byte(P2.F38), Byte(A0.F38), T)) = 1);
    P1.FC0.dep_004E9A90(dep_004A2DB0(P2.F3C, A0.F3C, T));
    P1.FC4.dep_004E9A90(dep_004A2DB0(P2.F4C, A0.F4C, T));
    P1.FC8.dep_004E9A90(dep_004A2DB0(P2.F5C, A0.F5C, T));
    if T > 0.5 then P1.dep_004CF74C(A0.F6C) else P1.dep_004CF74C(P2.F6C);
  end;
end;
end.
