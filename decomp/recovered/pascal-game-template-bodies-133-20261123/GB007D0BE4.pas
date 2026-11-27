unit GB007D0BE4;
interface
uses GC007D0BE4;
type
TF8 = class(TObject)
  function dep_007CC45C: TVec3;
end;
TT = class(TObject)
  function dep_00872DBC: Single;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TF8;
  Pad1: array[0..$34-$C-1] of Byte;
  F34: Integer;
  F38: Single;
  procedure dep_007D0910(A: Single);
  function sub_007D0BE4(P: TVec3; S: Single; D: Double): Boolean;
end;
procedure dep_004A328C(var A: TVec3);
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_00872CE4: TT;
implementation
function TF8.dep_007CC45C: TVec3; begin end;
function TT.dep_00872DBC: Single; begin Result := 0; end;
procedure TX.dep_007D0910(A: Single); begin end;
procedure dep_004A328C(var A: TVec3); begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_00872CE4: TT; begin Result := nil; end;
function TX.sub_007D0BE4(P: TVec3; S: Single; D: Double): Boolean;
var Ang, Lim: Single; V: TVec3;
begin
  P.Y := 0;
  V := F8.dep_007CC45C;
  V.Y := 0;
  dep_004A328C(V);
  if dep_0050FD4C(P, dep_008F4A98) then P := V;
  Ang := dep_004A6520(dep_004A67B8(dep_004A6E64(dep_004A3528(P, V), -1, 1)));
  Lim := dep_00872CE4.dep_00872DBC * (D * 1000) * F38 / F34;
  Result := Lim < Ang;
  if Result then
    dep_007D0910(Lim * S)
  else
    dep_007D0910(Ang * S);
end;
end.
