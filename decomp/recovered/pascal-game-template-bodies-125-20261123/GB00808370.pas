unit GB00808370;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPoly = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
  procedure dep_004A9DB8(I: Integer; const V: TVec3);
end;
TPar = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  function dep_00809634: Extended;
  procedure sub_00808370(P: TPar; var L: TPoly);
end;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_005103E0(const A, B: TVec3): Extended;
function dep_004A6AA0(S: Single): Integer;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A6B7C(A, B: Single): Extended;
implementation
function TPoly.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TPoly.dep_004A9DB8(I: Integer; const V: TVec3); begin end;
function TX.dep_00809634: Extended; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Extended; begin end;
function dep_004A6AA0(S: Single): Integer; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A6B7C(A, B: Single): Extended; begin end;
procedure TX.sub_00808370(P: TPar; var L: TPoly);
var Len, Step, Off, T, T2, Amp: Single; V3a, V3b, R, D, Pa, Pb: TVec3; J, N, I: Integer;
begin
  if P = nil then Exit;
  if L.F8 < 2 then Exit;
  for J := L.F8 - 1 downto 1 do
  begin
    Pa := L.dep_004A9D98(J - 1);
    Pb := L.dep_004A9D98(J);
    D := dep_004A2504(Pa, Pb);
    D.Y := 0;
    dep_004A328C(D);
    R := dep_004A3C30(D, Pi / 2);
    Len := dep_005103E0(Pa, Pb);
    N := dep_004A6AA0(Len / (P.F14 * P.F1C));
    Step := Len / (N + 1);
    V3b := Pb;
    for I := 0 to N - 1 do
    begin
      V3a := dep_004A2338(V3b, dep_004A368C(D, Step));
      T := (I + 1) * Step;
      T2 := Len - T;
      if (T > P.F24) and (T2 > P.F24) then
        Amp := P.F20
      else
        Amp := dep_004A6B7C(T, T2) / P.F24 * P.F20;
      Off := (dep_00809634 - 0.5) * (Amp * P.F14);
      V3b := V3a;
      V3a := dep_004A2338(V3a, dep_004A368C(R, Off));
      L.dep_004A9DB8(J, V3a);
    end;
  end;
end;
end.
