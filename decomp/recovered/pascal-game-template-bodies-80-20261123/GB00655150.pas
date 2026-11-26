unit GB00655150;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TQ = class(TObject)
  function dep_007CD1FC(const A, B: TVec4; var P, N: TVec4): Integer;
end;
TR = class(TObject)
  function dep_00706090(D: Integer): TQ;
end;
function dep_00705944: TR;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function sub_00655150(D: Integer; X1, Y1, Z1, X2, Y2, Z2: Single; var NX, NY, NZ, PX, PY, PZ: Single): Integer; stdcall;
implementation
function TQ.dep_007CD1FC(const A, B: TVec4; var P, N: TVec4): Integer; begin Result := 0; end;
function TR.dep_00706090(D: Integer): TQ; begin Result := nil; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function sub_00655150(D: Integer; X1, Y1, Z1, X2, Y2, Z2: Single; var NX, NY, NZ, PX, PY, PZ: Single): Integer; stdcall;
var N, P: TVec4; O: TQ;
begin
  Result := Result;
  O := dep_00705944.dep_00706090(D);
  if O <> nil then
  begin
    Result := O.dep_007CD1FC(dep_004A21E8(X1, Y1, Z1, 1), dep_004A21E8(X2, Y2, Z2, 0), N, P);
    NX := N.X;
    NY := N.Y;
    NZ := N.Z;
    PX := P.X;
    PY := P.Y;
    PZ := P.Z;
  end;
end;
end.
