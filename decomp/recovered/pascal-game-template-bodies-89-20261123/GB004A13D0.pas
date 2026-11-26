unit GB004A13D0;
interface
type
TBArr = array[0..0] of Byte;
PBArr = ^TBArr;
var dep_008F465C: array[0..255] of Cardinal;
function sub_004A13D0(P: PBArr; N: Integer): Cardinal;
implementation
function sub_004A13D0(P: PBArr; N: Integer): Cardinal;
var I: Integer; R: Cardinal;
begin
  R := $FFFFFFFF;
  for I := 0 to N - 1 do
    R := dep_008F465C[Byte(P^[I] xor Byte(R))] xor (R shr 8);
  R := R xor $FFFFFFFF;
  Result := R;
end;
end.
