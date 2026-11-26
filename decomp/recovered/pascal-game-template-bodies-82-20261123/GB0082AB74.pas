unit GB0082AB74;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  F: array[0..5] of TVec4;
  function sub_0082AB74(X: Single; Y: Single; Z: Single): Boolean;
end;
function dep_004A2188(X: Single; Y: Single; Z: Single): TVec3;
function dep_004A582C(const A: TVec4; const B: TVec3): Single;
implementation
function dep_004A2188(X: Single; Y: Single; Z: Single): TVec3; begin end;
function dep_004A582C(const A: TVec4; const B: TVec3): Single; begin Result := 0; end;
function TX.sub_0082AB74(X: Single; Y: Single; Z: Single): Boolean;
var V: TVec3; I: Byte;
begin
  V := dep_004A2188(X, Y, Z);
  for I := 0 to 5 do
    if dep_004A582C(F[I], V) <= 0 then begin
      Result := False;
      Exit;
    end;
  Result := True;
end;
end.
