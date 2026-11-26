unit GB0051F1E8;
interface
type
TOb = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TOb;
  Pad1: array[0..$2D-$1C-1] of Byte;
  F2D: Byte;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  function V6: Byte; virtual; abstract;
end;
function sub_0051F1E8(O: TOb): Byte;
implementation
function sub_0051F1E8(O: TOb): Byte;
begin
  Result := 0;
  if O <> nil then
    if O.V6 = 6 then Result := O.F2D
    else if O.V6 in [4..5] then Result := O.F18.F2D;
end;
end.
