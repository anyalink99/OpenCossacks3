//6550B8 151 _Unit388.sub_006550B8 sub_006550B8
unit GB006550B8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TVec3 = record X, Y, Z: Single; end;
TOb = class(TObject)
  function dep_007CD1E0(const A, B: TVec4; var C, D: TVec4): Integer;
end;
TR = class(TObject) end;
function dep_00705944: TR;
function dep_00706090(R: TR; N: Integer): TOb;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function sub_006550B8(R1, R2, R3: Integer; var V1, V2, V3, V4, V5, V6: Single; F1, F2, F3, F4, F5, F6: Single; N: Integer): Integer;
implementation
function TOb.dep_007CD1E0(const A, B: TVec4; var C, D: TVec4): Integer; begin Result := 0; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_00706090(R: TR; N: Integer): TOb; begin Result := nil; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function sub_006550B8(R1, R2, R3: Integer; var V1, V2, V3, V4, V5, V6: Single; F1, F2, F3, F4, F5, F6: Single; N: Integer): Integer;
var A, B: TVec4; O: TOb;
begin
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  O := dep_00706090(dep_00705944, N);
  if O <> nil then
  begin
    Result := O.dep_007CD1E0(dep_004A21E8(F6, F5, F4, 1), dep_004A21E8(F3, F2, F1, 0), A, B);
    V6 := A.X; V5 := A.Y; V4 := A.Z;
    V3 := B.X; V2 := B.Y; V1 := B.Z;
  end;
end;
end.
