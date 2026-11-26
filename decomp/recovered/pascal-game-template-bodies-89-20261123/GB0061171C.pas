unit GB0061171C;
interface
function sub_0061171C(A, B, C: Integer; X: Int64): Integer;
function dep_00608080(var L: Int64; B, C: Integer): Integer;
implementation
function dep_00608080(var L: Int64; B, C: Integer): Integer; begin Result := 0; end;
function sub_0061171C(A, B, C: Integer; X: Int64): Integer;
var L: Int64;
begin
  L := X;
  Result := dep_00608080(L, B, C);
end;
end.
