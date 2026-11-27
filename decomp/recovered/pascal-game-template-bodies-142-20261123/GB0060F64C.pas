unit GB0060F64C;
interface
var
  dep_009048D4: Integer;
  dep_009048D8: Integer;
  G: Int64 absolute dep_009048D4;
function sub_0060F64C: Single;
implementation
function sub_0060F64C: Single;
begin
  G := (64525 * G + $3C6EF35F) mod $100000000;
  Result := G / 4294967296.0;
end;
initialization
  dep_009048D8 := 0;
end.
