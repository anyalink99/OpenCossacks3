//@TS.sub_00745340
unit GB00745340;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject)
  F4: Integer;
  F8: TVec3;
  F14: TVec3;
  function sub_00745340: Boolean;
end;
function dep_004A31FC(const V: TVec3): Single;
implementation
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function TS.sub_00745340: Boolean;
begin
  Result := False;
  if (dep_004A31FC(F14) > 20000) or (dep_004A31FC(F8) > 20000) then
    Result := True;
end;
end.
