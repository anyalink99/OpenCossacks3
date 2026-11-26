unit GB007FFC54;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TOSWAtmosphere = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC;
  function IsStoredHighAtmColor: Boolean;
end;
function dep_004A21E8(A, B, C, D: Single): TVec4;
function dep_004A3830(const V1, V2: TVec4): Boolean;
implementation
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
function dep_004A3830(const V1, V2: TVec4): Boolean; begin Result := False; end;
function TOSWAtmosphere.IsStoredHighAtmColor: Boolean;
begin
  Result := not dep_004A3830(FC8.F18, dep_004A21E8(0, 0, 1, 1));
end;
end.