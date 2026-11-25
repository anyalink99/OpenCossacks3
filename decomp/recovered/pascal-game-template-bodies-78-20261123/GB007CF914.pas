unit GB007CF914;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TO44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TV007CF914 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
  Pad1: array[0..$10C-$48-1] of Byte;
  F10C: Boolean;
  procedure dep_007CC45C(var V: TVec3);
  procedure dep_007CCA74(A: Single);
  procedure sub_007CF914;
end;
var dep_008FC308: PVec3;
function dep_004A2520(const V1, V2: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_0050FD4C(var V1; const V2): Boolean;
function dep_004A3528(const V1, V2: TVec3): Single;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A2A60(const V1, V2: TVec3): TVec3;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
implementation
function TO44.dep_00890D28: TVec3; begin end;
procedure TV007CF914.dep_007CC45C(var V: TVec3); begin end;
procedure TV007CF914.dep_007CCA74(A: Single); begin end;
function dep_004A2520(const V1, V2: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_0050FD4C(var V1; const V2): Boolean; begin Result := False; end;
function dep_004A3528(const V1, V2: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A2A60(const V1, V2: TVec3): TVec3; begin end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
procedure TV007CF914.sub_007CF914;
var S: Single; A, B: TVec3;
begin
  A := dep_004A2520(dep_008FC308^, F44.dep_00890D28);
  A.Y := 0;
  dep_007CC45C(B);
  B.Y := 0;
  dep_004A328C(B);
  if dep_0050FD4C(A, dep_008FC308^) then
    A := B;
  S := dep_004A6E64(dep_004A3528(A, B), -1, 1);
  if dep_004A2A60(A, B).Y > 0 then
    dep_007CCA74(dep_004A6520(dep_004A67B8(S)))
  else
    dep_007CCA74(-dep_004A6520(dep_004A67B8(S)));
  F10C := True;
end;
end.
