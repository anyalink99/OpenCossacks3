unit GB0082C86C;
interface
type
TAff = record X, Y, Z: Single; end;
TPosObj = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C, F20, F24: Single;
  function dep_00890D28: TAff;
end;
TFCC = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: TAff;
  F1C: Boolean;
  F20: TAff;
  Pad2: array[0..$3C-$2C-1] of Byte;
  F3C: Single;
  function dep_007D1CF8: Boolean;
  procedure dep_007D2310(const V: TAff);
  procedure dep_007D23CC(B: Boolean);
end;
TS = class;
TP = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TPosObj;
  Pad2: array[0..$54-$48-1] of Byte;
  F54: set of 0..7;
  Pad3: array[0..$CC-$55-1] of Byte;
  FCC: TFCC;
  Pad4: array[0..$198-$D0-1] of Byte;
  F198: TS;
end;
TS = class(TObject)
  F4: TP;
  F8: Boolean;
  FC, F10, F14, F18, F1C, F20, F24, F28: Single;
  Pad: array[0..$38-$2C-1] of Byte;
  F38, F3C, F40, F44: Integer;
  F48, F54, F60: TAff;
  Pad2: array[0..$84-$6C-1] of Byte;
  F84, F88: Integer;
  F8C, F8D: Boolean;
  F90, F94, F98, F9C: TP;
  FA0: Integer;
  FA4, FA5: Boolean;
  FA8, FAC: TP;
  FB0: Boolean;
  procedure dep_0082C5C4;
  procedure dep_0082C320(P: TP; B: Boolean);
  procedure dep_0082C41C(P: TP; B: Boolean);
  procedure sub_0082C86C(P: TP);
end;
const
  dep_0082CF14: set of 0..7 = [4];
var
  dep_008FC428: ^Single;
function dep_005103E0(const A, B: TAff): Single;
function dep_004A3988(const A, B: TAff): Single;
function dep_004A2504(const A, B: TAff): TAff;
function dep_004A3264(const A: TAff): Single;
function dep_004A64E4(A: Single): Single;
function dep_004A3528(const A, B: TAff): Single;
procedure dep_004A328C(var A: TAff);
function dep_004A368C(const A: TAff; S: Single): TAff;
implementation
function TPosObj.dep_00890D28: TAff; begin end;
function TFCC.dep_007D1CF8: Boolean; begin Result := False; end;
procedure TFCC.dep_007D2310(const V: TAff); begin end;
procedure TFCC.dep_007D23CC(B: Boolean); begin end;
procedure TS.dep_0082C5C4; begin end;
procedure TS.dep_0082C320(P: TP; B: Boolean); begin end;
procedure TS.dep_0082C41C(P: TP; B: Boolean); begin end;
function dep_005103E0(const A, B: TAff): Single; begin Result := 0; end;
function dep_004A3988(const A, B: TAff): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TAff): TAff; begin end;
function dep_004A3264(const A: TAff): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function dep_004A3528(const A, B: TAff): Single; begin Result := 0; end;
procedure dep_004A328C(var A: TAff); begin end;
function dep_004A368C(const A: TAff; S: Single): TAff; begin end;

procedure TS.sub_0082C86C(P: TP);
var Flag: Boolean; S4, S8, Dist: Single; V10, V1C, V28: TAff; B: TS; A: TP;
begin
  if not F8D then dep_0082C5C4;
  Dist := dep_005103E0(P.F44.dep_00890D28, F4.F44.dep_00890D28);
  B := P.F198;
  if (F44 < F40) and (F10 + B.F10 > Dist) then begin
    Inc(F44);
    if P = F9C then FA4 := True;
    if not B.F8 or (B.F84 > 0) then Inc(FA0);
    if (F38 - 1 <= F84) and (not B.F8 or B.F8C) then
      if (FA8 = nil) or (FAC = nil) then begin
        if P <> F90 then
          if F90 <> nil then begin
            FAC := F90;
            FA8 := P;
          end else if FA8 = nil then FA8 := P
          else if FAC = nil then FAC := P;
      end else if dep_005103E0(FAC.F44.dep_00890D28, P.F44.dep_00890D28) > dep_005103E0(FAC.F44.dep_00890D28, FA8.F44.dep_00890D28) then
        FA8 := P;
    if P = F9C then begin
      if F8 then
        if FC <= B.FC then B.dep_0082C320(F4, True)
        else B.dep_0082C41C(F4, True);
      Exit;
    end;
    if B.F8 then begin
      if B.FC <= FC then begin
        if F8C then begin
          dep_0082C320(P, True);
          if B.F9C = nil then B.F9C := F4;
        end else if B.F8C then begin
          if F8 then B.dep_0082C320(F4, True);
          if F9C = nil then F9C := P;
        end else begin
          dep_0082C320(P, True);
          if B.F9C = nil then B.F9C := F4;
        end;
      end else begin
        if F8C then begin
          dep_0082C41C(P, True);
          if B.F9C = nil then B.F9C := F4;
        end else if B.F8C then begin
          if F8 then B.dep_0082C41C(F4, True);
          if F9C = nil then F9C := P;
        end else begin
          dep_0082C41C(P, True);
          if B.F9C = nil then B.F9C := F4;
        end;
      end;
    end else if F8 then begin
      B.dep_0082C320(F4, False);
      FA5 := True;
      F8C := True;
      with F4 do F54 := F54 - dep_0082CF14;
    end;
    A := F4;
    if not A.FCC.dep_007D1CF8 then Exit;
    if P.FCC.dep_007D1CF8 then begin
      Flag := True;
      if not A.FCC.F1C and not P.FCC.F1C then
        if Sqr(F10 + F18) > dep_004A3988(A.F44.dep_00890D28, A.FCC.F20) then
          if Sqr(B.F10 + B.F18) > dep_004A3988(P.F44.dep_00890D28, P.FCC.F20) then begin
            A.FCC.dep_007D2310(A.F44.dep_00890D28);
            P.FCC.dep_007D2310(P.F44.dep_00890D28);
            Flag := False;
          end else if (dep_004A3988(F54, A.FCC.F20) > dep_004A3988(F60, A.FCC.F20)) and
                      (dep_004A3988(B.F54, P.FCC.F20) > dep_004A3988(B.F60, P.FCC.F20)) then begin
            A.FCC.dep_007D2310(A.F44.dep_00890D28);
            Flag := False;
          end;
      if not Flag then Exit;
      V1C := F48;
      V28 := dep_004A2504(P.F44.dep_00890D28, F4.F44.dep_00890D28);
      V28.Y := 0;
      if dep_004A3264(V28) < dep_008FC428^ * dep_008FC428^ then begin
        V28 := F48;
        V28.Y := 0;
      end;
      if not (Cos(dep_004A64E4(F24)) < dep_004A3528(V1C, V28)) then Exit;
      if A.FCC.F1C then begin
        S4 := dep_005103E0(P.F44.dep_00890D28, A.FCC.F10) + A.FCC.F3C;
        S8 := F10 + B.F10;
        if S4 < S8 then begin
          A.FCC.dep_007D23CC(False);
          FB0 := False;
        end;
      end;
      V10.X := V28.Z;
      V10.Y := 0;
      V10.Z := -V28.X;
      dep_004A328C(V10);
      V10 := dep_004A368C(V10, F28);
      with A.F44 do begin
        F1C := F1C + V10.X;
        F24 := F24 + V10.Z;
      end;
    end else if not B.F8 then
      if (Sqr(F10 + F18 + B.F10 + B.F18) > dep_004A3988(A.F44.dep_00890D28, A.FCC.F20)) and
         (Sqr(B.F10 + B.F18 + F10 + F18) > dep_004A3988(P.F44.dep_00890D28, A.FCC.F20)) then
          A.FCC.dep_007D2310(A.F44.dep_00890D28);
  end;
end;
end.
