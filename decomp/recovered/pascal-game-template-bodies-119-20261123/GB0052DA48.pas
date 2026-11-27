unit GB0052DA48;
interface
type
TS = set of 0..15;
PSub = ^TSub;
TSub = packed record
  F0, F1, F2, F3, F4, F5, F6, F7, F8: Byte;
  F9: Integer;
  FD: Integer;
  F11: array[0..2] of Byte;
  F14: Integer;
  F18: Byte;
end;
PInfo = ^TInfo;
TInfo = packed record
  Pad: array[0..7] of Byte;
  F8: Byte;
  F9: TS;
  FB: Byte;
  FC: Byte;
end;
PP2 = ^TP2;
TP2 = packed record
  A: TSub;
  B: TSub;
  Pad: array[0..1] of Byte;
  F34: PInfo;
  F38: Byte;
end;
TX = packed class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: TS;
  F2E: Byte;
  F2F: Byte;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Byte;
  F34: Byte;
  F35: Byte;
  F36: Integer;
  F3A: Integer;
  F3E: TS;
  F40: Byte;
  Pad1: array[0..2] of Byte;
  F44: Integer;
  F48: Byte;
  Pad2: array[0..2] of Byte;
  F4C: Integer;
  function dep_0052E3E4(P: Integer): Boolean;
  function dep_0052E02C: Boolean;
  function M(var P2: TP2): Boolean;
end;
const
  dep_0052DE28: TS = [];
  dep_0052DE2C: TS = [5, 6, 7];
  dep_0052DE30: TS = [8, 9, 10];
procedure dep_0052D820(var R);
procedure dep_0052D9FC(var S: TSub);
function dep_0051F238(P: Integer): Boolean;
function dep_0051F3AC(P: Integer): Boolean;
function dep_0051B28C(K: Integer): Byte;
function dep_0051B46C(var R: Integer; B: Boolean): Byte;
function dep_0051B288(K: Byte): Byte;
function dep_0051B528(K: Byte): Byte;
function dep_0052D7B8(K: Byte): Byte;
implementation
function TX.dep_0052E3E4(P: Integer): Boolean; begin Result := False; end;
function TX.dep_0052E02C: Boolean; begin Result := False; end;
procedure dep_0052D820(var R); begin end;
procedure dep_0052D9FC(var S: TSub); begin end;
function dep_0051F238(P: Integer): Boolean; begin Result := False; end;
function dep_0051F3AC(P: Integer): Boolean; begin Result := False; end;
function dep_0051B28C(K: Integer): Byte; begin Result := 0; end;
function dep_0051B46C(var R: Integer; B: Boolean): Byte; begin Result := 0; end;
function dep_0051B288(K: Byte): Byte; begin Result := 0; end;
function dep_0051B528(K: Byte): Byte; begin Result := 0; end;
function dep_0052D7B8(K: Byte): Byte; begin Result := 0; end;
function TX.M(var P2: TP2): Boolean;
label LX;
var R: record V: Boolean end; S4, S8, X, Y: PSub; K: Byte;
begin
  R.V := False;
  dep_0052D820(F2C);
  dep_0052D9FC(P2.A);
  dep_0052D9FC(P2.B);
  if P2.F38 = 4 then R.V := True
  else if P2.F38 = 5 then R.V := True
  else if Integer(P2.F34) = 0 then begin
    if (P2.F38 = 2) and (dep_0051F238(P2.A.F14) or dep_0051F3AC(P2.A.F14)) then
      R.V := dep_0052E3E4(P2.A.F14)
    else R.V := True;
  end else begin
    S4 := nil;
    S8 := nil;
    X := nil;
    Y := nil;
    K := P2.F34.F8;
    if K in [1..8] then begin
      if (P2.A.F0 = 2) and not (P2.B.F0 in [1..2]) then begin S8 := @P2.A; X := @P2.A; end
      else if (P2.A.F0 = 1) and not (P2.B.F0 in [1..2]) then S8 := @P2.A;
      if P2.B.F0 = 3 then Y := @P2.B;
    end else if K = 9 then begin
      if (P2.A.F0 = 2) and (P2.B.F0 = 1) then begin S4 := @P2.B; S8 := @P2.A; X := @P2.A; end
      else if (P2.A.F0 = 1) and (P2.B.F0 in [1..2]) then begin
        S4 := @P2.A;
        S8 := @P2.B;
        if P2.B.F0 = 2 then X := @P2.B;
      end;
    end else if K = 10 then begin
      if (P2.A.F0 = 1) and not (P2.B.F0 in [1..2]) then begin S4 := @P2.A; S8 := nil; end;
      if P2.B.F0 = 3 then Y := @P2.B;
    end else begin
      if (P2.A.F0 = 2) and (P2.B.F0 <> 2) then X := @P2.A
      else if (P2.B.F0 = 2) and (P2.A.F0 <> 2) then X := @P2.B;
      if (P2.A.F0 = 3) and (P2.B.F0 <> 3) then Y := @P2.A
      else if (P2.B.F0 = 3) and (P2.A.F0 <> 3) then Y := @P2.B;
    end;
    F2C := P2.F34.F9;
    if F2C <> dep_0052DE28 then Include(F3E, 0);
    if P2.F34.FB <> 0 then begin
      F2E := P2.F34.FB;
      Include(F3E, 1);
    end;
    F2F := P2.F34.FC;
    Include(F3E, 2);
    if Y <> nil then begin
      if Y.F1 <= 1 then Include(F3E, 8)
      else if Y.F1 <= 2 then Include(F3E, 9)
      else Include(F3E, 10);
    end;
    if P2.F34.F8 in [1..9] then begin
      if P2.F34.F8 = 9 then begin
        if (S4 = nil) or (S8 = nil) then goto LX;
        F31 := S4.F3;
      end else begin
        if (S4 <> nil) or (S8 = nil) then goto LX;
        F31 := dep_0051B28C(P2.F34.F8 - 1);
      end;
      Include(F3E, 3);
      if X = nil then begin
        F32 := S8.F3;
        F30 := 3;
      end else begin
        if (S8.F6 <> 0) or ((S8.F4 <> 0) and (S8.F5 = 4)) then Include(F3E, 4);
        if S8.F4 = 0 then begin
          F32 := 5;
          F30 := 0;
          Include(F3E, 7);
        end else if S8.F5 = 5 then begin
          F32 := 5;
          if dep_0051B46C(S8.F9, True) <= 1 then begin
            F30 := 1;
            Include(F3E, 5);
          end else begin
            F30 := 2;
            Include(F3E, 7);
          end;
        end else begin
          F32 := S8.F5;
          case dep_0051B46C(S8.F9, True) of
            0: F30 := 0;
            1: begin F30 := 1; Include(F3E, 5); end;
            2..3: begin F30 := 2; Include(F3E, 7); end;
          else goto LX;
          end;
        end;
      end;
    end else if P2.F34.F8 = 10 then begin
      if (S4 = nil) or (S8 <> nil) then goto LX;
      F2F := F2F + dep_0051B288(S4.F3);
    end;
    if 4 in F3E then begin
      F35 := X.F5;
      if (X.F6 = 0) or (X.F8 = 0) then F34 := 4
      else begin
        F34 := X.F7;
        F33 := dep_0052D7B8(dep_0051B528(X.F8));
      end;
    end;
    if dep_0052DE2C * F3E <> dep_0052DE28 then begin
      F36 := X.F9;
      if X.F18 <> 0 then begin
        F44 := X.F14;
        F40 := X.F18;
      end;
    end;
    if dep_0052DE30 * F3E <> dep_0052DE28 then begin
      F3A := Y.FD;
      if Y.F18 <> 0 then begin
        F4C := Y.F14;
        F48 := Y.F18;
      end;
    end;
    R.V := dep_0052E02C;
  end;
LX:
  Result := R.V;
end;
end.
