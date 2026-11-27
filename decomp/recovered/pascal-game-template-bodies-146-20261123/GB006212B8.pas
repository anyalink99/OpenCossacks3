unit GB006212B8;
interface
uses GC006212B8;
type
TProgressTimes = record deltaTime, newTime: Double; end;
TV3O = class
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TOwn = class
  Pad0: array[0..$44-5] of Byte;
  F44: TV3O; F48: TV3O; F4C: TV3O;
end;
TClk = class function dep_00872DBC: Single; end;
TTer = class
  function dep_0080FFE0(X, Z: Single): Single;
  function dep_00811284(X, Z: Single): TVec3;
end;
TG = class function dep_007101F8: TTer; end;
TX006212B8 = class
  Pad0: array[0..$C-5] of Byte;
  FC: Single; F10: Single; F14: Single; F18: Integer; F1C: Integer; F20: Single; F24: Integer; F28: TVec3;
  F34: Single; F38: Single; F3C: Single; F40: Single; F44: Single; F48: Boolean; F49: Boolean; F4A: Boolean;
  Pad1: Byte; F4C: Single;
  function dep_004CC5C8: TOwn;
  procedure sub_006212B8(const PT: TProgressTimes);
end;
function dep_00872CE4: TClk;
function dep_004A698C(X: Single): Integer;
function dep_004A69FC(X: Single): Single;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single);
var dep_008FC414: ^TG;
implementation
function TV3O.dep_00890D28: TVec3; begin end;
procedure TV3O.dep_00890D00(const V: TVec3); begin end;
function TClk.dep_00872DBC: Single; begin Result := 0 end;
function TTer.dep_0080FFE0(X, Z: Single): Single; begin Result := 0 end;
function TTer.dep_00811284(X, Z: Single): TVec3; begin end;
function TG.dep_007101F8: TTer; begin Result := nil end;
function TX006212B8.dep_004CC5C8: TOwn; begin Result := nil end;
function dep_00872CE4: TClk; begin Result := nil end;
function dep_004A698C(X: Single): Integer; begin Result := 0 end;
function dep_004A69FC(X: Single): Single; begin Result := 0 end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0 end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single); begin end;
procedure TX006212B8.sub_006212B8(const PT: TProgressTimes);
var Ang, H, Bv, C, K, E, A, L, D1, D2, T, Fr: Single; V2, Ax, P, Nrm: TVec3; Own: TOwn; B: Boolean;
begin
  if F49 then begin
    B := True;
    F34 := F34 + dep_00872CE4.dep_00872DBC * PT.deltaTime / F38;
    if F34 > 1 then begin
      Own := dep_004CC5C8;
      T := dep_004A698C(F34) * F38;
      P := Own.F44.dep_00890D28;
      P := dep_004A2338(P, dep_004A368C(F28, FC * T));
      H := dep_008FC414^.dep_007101F8.dep_0080FFE0(P.X, -P.Z) + F4C;
      if FC > 0 then FC := FC - F10 * T;
      if FC < 0 then FC := 0;
      A := Sqr(FC) / 2;
      Bv := Sqr(F14) / 2;
      if F20 < H then F20 := H;
      if (A > 0) or (Bv > 0) or (F20 > H) then begin
        B := False;
        C := F3C * F20;
        F20 := F20 - F18 * F14 * T - Sqr(T) * F3C / 2;
        F14 := F14 + F24 * F3C * T;
        Nrm := dep_008FC414^.dep_007101F8.dep_00811284(P.X, -P.Z);
        D1 := dep_004A29D0(F28, Nrm);
        D2 := dep_004A29D0(dep_008F4A74, Nrm);
        D1 := Abs(D1);
        D2 := Abs(D2);
        if F20 < H then begin
        F20 := H;
        E := F3C * F20;
        K := Bv + C - E;
        K := (1 - D2 * F40) * K;
        L := (1 - D1 * F40) * A;
        if L < 0 then L := 0;
        if K < 0 then K := 0;
        F14 := Sqrt(2 * K);
        FC := Sqrt(2 * L);
        F24 := -F24;
        F18 := -F18;
        end;
        if F14 < 0 then begin
          F14 := 0;
          E := Bv + C;
          F20 := E / F3C;
          F24 := -F24;
          F18 := -F18;
        end;
      end;
      P.Y := F20;
      Own.F44.dep_00890D00(P);
      if F48 and (FC > 0) then begin
        B := False;
        Ax := dep_004A2A60(F28, dep_008F4A74);
        dep_004A328C(Ax);
        Ang := F44 * T;
        V2 := dep_004CC5C8.F48.dep_00890D28;
        dep_004A3A84(V2, Ax, Ang);
        dep_004CC5C8.F48.dep_00890D00(V2);
        V2 := dep_004CC5C8.F4C.dep_00890D28;
        dep_004A3A84(V2, Ax, Ang);
        dep_004CC5C8.F4C.dep_00890D00(V2);
      end;
      Fr := dep_004A69FC(F34);
      F34 := Fr;
      if B and F4A then Free;
    end;
  end;
end;
end.
