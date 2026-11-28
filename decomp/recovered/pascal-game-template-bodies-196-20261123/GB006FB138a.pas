unit GB006FB138a;
interface
type
TG = class(TObject)
  Pad: array[0..$2B0-5] of Byte;
  F2B0: UInt64;
end;
function dep_00703BFC: TG;
function dep_004A6A5C(S: Single): Integer;
function sub_006FB138: Integer;
implementation
function dep_00703BFC: TG; begin Result := nil; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function sub_006FB138: Integer;
begin
  if dep_00703BFC <> nil then
    Result := dep_004A6A5C(dep_00703BFC.F2B0 / 1024)
  else
    Result := 0;
end;
end.
