unit GB007FFC88;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TCol = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TOSWAtmosphere = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: TCol;
  function IsStoredLowAtmColor: Boolean;
end;
function dep_004A21E8(A, B, C, D: Single): TVec4;
function dep_004A3830(const A, B: TVec4): Boolean;
implementation
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
function dep_004A3830(const A, B: TVec4): Boolean; begin Result := False; end;
function TOSWAtmosphere.IsStoredLowAtmColor: Boolean;
begin
  Result := not dep_004A3830(FC4.F18, dep_004A21E8(1, 1, 1, 1));
end;
end.
