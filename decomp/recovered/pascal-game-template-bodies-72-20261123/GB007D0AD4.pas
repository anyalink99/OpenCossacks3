//extra GC007D0AD4
unit GB007D0AD4;
{$G+}
interface
uses GC007D0AD4;
type
TW44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TW8 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TW44;
  function dep_007CC45C: TVec3;
end;
TT = class(TObject)
  function dep_00872DBC: Single;
end;
TV007D0AD4 = class(TObject)
  F4: Integer;
  F8: TW8;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: TVec3;
  Pad1: array[0..$34-$2C-1] of Byte;
  F34: Integer;
  F38: Single;
  procedure dep_007D0910(S: Single);
  function sub_007D0AD4(S: Single; D: Double): Boolean;
end;
function dep_004A2520(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A6E64(X, AMin, AMax: Single): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_00872CE4: TT;
implementation
function TW44.dep_00890D28: TVec3; begin Result.X := 0; end;
function TW8.dep_007CC45C: TVec3; begin Result.X := 0; end;
function TT.dep_00872DBC: Single; begin Result := 0; end;
procedure TV007D0AD4.dep_007D0910(S: Single); begin end;
function dep_004A2520(const A, B: TVec3): TVec3; begin Result.X := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(X, AMin, AMax: Single): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_00872CE4: TT; begin Result := nil; end;
function TV007D0AD4.sub_007D0AD4(S: Single; D: Double): Boolean;
var M, K: Single; V1, V2: TVec3;
begin

  V1 := dep_004A2520(F20, F8.F44.dep_00890D28);
  V1.Y := 0;
  V2 := F8.dep_007CC45C;
  V2.Y := 0;
  dep_004A328C(V2);
  if dep_0050FD4C(V1, dep_008F4A98) then V1 := V2;
  M := dep_004A6520(dep_004A67B8(dep_004A6E64(dep_004A3528(V1, V2), -1, 1)));
  K := D * 1000 * dep_00872CE4.dep_00872DBC * F38 / F34;
  Result := K < M;
  if Result then
    dep_007D0910(K * S)
  else
    dep_007D0910(M * S);
end;
end.
