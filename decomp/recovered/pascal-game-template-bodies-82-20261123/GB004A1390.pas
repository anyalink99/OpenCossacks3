unit GB004A1390;
interface
var
  dep_008F465C: array[0..255] of Cardinal;
function sub_004A1390(const S: AnsiString): Cardinal;
implementation
function sub_004A1390(const S: AnsiString): Cardinal;
var I: Integer; C: Cardinal;
begin
  C := $FFFFFFFF;
  for I := 0 to Length(S) - 1 do
    C := dep_008F465C[Byte(Ord(S[I + 1]) xor C)] xor (C shr 8);
  C := C xor $FFFFFFFF;
  Result := C;
end;
end.
