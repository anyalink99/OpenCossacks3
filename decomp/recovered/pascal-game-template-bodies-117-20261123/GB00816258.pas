unit GB00816258;
{$G+}
interface
uses GC00816258;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMat = array[0..15] of Single; PMat = ^TMat;
TR90 = record A: array[0..5] of Single; end;
TR = class(TObject) Pad: array[4..7] of Byte; F8: Integer; end;
TQ = class(TObject)
  F4: TR;
  Pad0: array[8..$B] of Byte;
  FC: TR;
  F10: Single;
  Pad1: array[$14..$17] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  Pad2: array[$24..$2B] of Byte;
  F2C: Integer;
end;
TOb = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Integer;
  function dep_0057611C: Integer;
  function dep_00576130(I: Integer): TQ;
end;
TL = class(TObject)
  function dep_00576250: Integer;
  function dep_00576264(I: Integer): TOb;
end;
TC18 = class(TObject) Pad: array[4..$F] of Byte; F10: Integer; end;
TP = packed record
  Pad0: array[0..7] of Byte;
  F8: TVec3;
  Pad1: array[$14..$8F] of Byte;
  F90: TR90;
end;
TB = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Single;
  Pad1: array[$10..$13] of Byte;
  F14: TL;
  F18: TC18;
  procedure dep_005762E4(const P: TP);
  procedure dep_005764F0(const P: TP);
end;
TA = class(TObject)
  Pad0: array[4..$BC] of Byte;
  FBD: Boolean;
  function dep_0081C014: Boolean;
end;
TDim = class(TObject) F4: Integer; F8: Integer; end;
{$A1}
TX = class(TObject)
  Pad0: array[4..$9F] of Byte;
  FA0: TDim;
  Pad1: array[$A4..$177] of Byte;
  F178: TA;
  F17C: TB;
  Pad2: array[$180..$180] of Byte;
  F181: Boolean;
  F182: Byte;
  function dep_004CA154: PMat;
  function dep_00815868(X, Y: Single): TOb;
  procedure sub_00816258(const P: TP; const Min, Max: TVec3);
end;
{$A8}
var
  dep_008FBB2C: PInteger;
procedure dep_004AFB6C(X: Cardinal); stdcall;
procedure dep_004AFB8C(X: Cardinal); stdcall;
function dep_004A6AA0(S: Single): Integer;
procedure dep_004A225C(var V: TVec4; A, B, C, D: Single);
function dep_004A4814(const V: TVec4; const M: TMat): TVec4;
function dep_004A3930(const A: TVec4; const B: TVec3): Single;
function dep_004A7FD0(const A: TVec4; const B: TR90; R: Single): Boolean;
function dep_004A6410(A, B: Single): Single;
function dep_004A698C(S: Single): Integer;
function dep_004A69D8(X: Extended): Extended;
function dep_004A69FC(S: Single): Single;
implementation
procedure dep_004AFB6C(X: Cardinal); stdcall; begin end;
procedure dep_004AFB8C(X: Cardinal); stdcall; begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure dep_004A225C(var V: TVec4; A, B, C, D: Single); begin end;
function dep_004A4814(const V: TVec4; const M: TMat): TVec4; begin end;
function dep_004A3930(const A: TVec4; const B: TVec3): Single; begin Result := 0; end;
function dep_004A7FD0(const A: TVec4; const B: TR90; R: Single): Boolean; begin Result := False; end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
function TOb.dep_0057611C: Integer; begin Result := 0; end;
function TOb.dep_00576130(I: Integer): TQ; begin Result := nil; end;
function TL.dep_00576250: Integer; begin Result := 0; end;
function TL.dep_00576264(I: Integer): TOb; begin Result := nil; end;
procedure TB.dep_005762E4(const P: TP); begin end;
procedure TB.dep_005764F0(const P: TP); begin end;
function TA.dep_0081C014: Boolean; begin Result := False; end;
function TX.dep_004CA154: PMat; begin Result := nil; end;
function TX.dep_00815868(X, Y: Single): TOb; begin Result := nil; end;
procedure TX.sub_00816258(const P: TP; const Min, Max: TVec3);
var
  HX, HZ: Integer;
  L1C: TVec4;
  K: Integer;
  Q: TQ;
  N, M, Z38: Integer;
  F3C, F40, F44, F48, F4C: Single;
  I, J: Integer;
  Obj: TOb;
  L6C: TVec4;
  function dep_00815AC4(X, Z: Integer): Single;
  begin
    Result := 0;
    if Self = nil then Exit;
    if HX = 0 then Exit;
    if HZ = 0 then Exit;
    if L1C.X = 0 then Exit;
    if K = 0 then Exit;
    if Q = nil then Exit;
    if P.F8.X = 0 then Exit;
    if Min.X = 0 then Exit;
    if N = 0 then Exit;
    if M = 0 then Exit;
    if Z38 = 0 then Exit;
    if F3C = 0 then Exit;
    if F40 = 0 then Exit;
    if F44 = 0 then Exit;
    if F48 = 0 then Exit;
    if F4C = 0 then Exit;
  end;
  procedure dep_00815BA0(var A, B: Single);
  begin
    if Self = nil then Exit;
  end;
begin
  if not F181 and F178.dep_0081C014 and not F178.FBD then begin
    dep_00902170($84C3);
    dep_004AFB6C($DE1);
    dep_00902170($84C0);
  end;
  HX := FA0.F4 div 2;
  HZ := FA0.F8 div 2;
  F17C.dep_005762E4(P);
  for I := dep_004A6AA0(Min.X) to dep_004A6AA0(Max.X) do
    for J := dep_004A6AA0(Min.Z) to dep_004A6AA0(Max.Z) do begin
      dep_004A225C(L1C, I, -J, dep_00815AC4(HX + I, -J + HZ), 0);
      L6C := dep_004A4814(L1C, dep_004CA154^);
      F48 := dep_004A3930(L6C, P.F8);
      if (F48 < F17C.FC) and dep_004A7FD0(L6C, P.F90, 1) then begin
        Obj := dep_00815868(I, J);
        if (Obj <> nil) and (F17C.F14.dep_00576250 > Obj.F8) then Obj := F17C.F14.dep_00576264(Obj.F8)
        else Obj := nil;
        if (Obj <> nil) and (Obj.dep_0057611C > 0) then
          for K := 0 to Obj.dep_0057611C - 1 do
            if Obj.dep_00576130(K).F2C = F182 then begin
              Q := Obj.dep_00576130(K);
              if (Q.F4.F8 > 0) and (Q.FC.F8 > 0) then begin
                if F48 > Q.F20 then F4C := 0
                else F4C := Sqr(1 / (dep_004A6410(F48 / Q.F20, Q.F1C) * (Q.F18 - Q.F10) + Q.F10));
                if F4C > 0 then begin
                  N := dep_004A698C(F4C);
                  if (Abs(dep_004A69D8((I + J) * F4C)) < dep_004A69FC(F4C)) and (F4C < 1) then Inc(N);
                  for M := 0 to N - 1 do begin
                    F44 := Abs(Sin(Sqr(I + 1000) * (M + 1) + Sqr(J + 1000))) * 0.3 + 0.4;
                    if Abs(Sin((M + 1) * (I + 1000) * (J + 1000))) > 0.1 then begin
                      F3C := Abs(Sin((M + 1) * (I + 1000) * (J + 1000))) * F44 + 0.5;
                      F40 := Cos((M + 1) * (I + 1000) * (J + 1000)) * F44 + 0.5;
                    end else begin
                      F3C := Abs(Sin((M + 1) * (I + 1000) * (J + 1000) + 0.21 * Pi)) * F44 + 0.5;
                      F40 := Cos((M + 1) * (I + 1000) * (J + 1000) + 0.21 * Pi) * F44 + 0.5;
                    end;
                    F3C := F3C + I;
                    F40 := F40 + J;
                    dep_00815BA0(F3C, F40);
                  end;
                end;
              end;
            end;
      end;
    end;
  F17C.dep_005764F0(P);
  Inc(dep_008FBB2C^, F17C.F18.F10);
  if not F181 and F178.dep_0081C014 and not F178.FBD then begin
    dep_00902170($84C3);
    dep_004AFB8C($DE1);
    dep_00902170($84C0);
  end;
end;
end.
//EXTRA src/GC00816258.pas
