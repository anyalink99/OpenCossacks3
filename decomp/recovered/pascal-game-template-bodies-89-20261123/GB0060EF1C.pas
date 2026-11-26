unit GB0060EF1C;
interface
function sub_0060EF1C(C: Char): Byte;
implementation
function sub_0060EF1C(C: Char): Byte;
begin
  case C of
    '0'..'9': Result := Ord(C) - $30;
    'A'..'F': Result := Ord(C) - $37;
    'a'..'f': Result := Ord(C) - $57;
  else
    Result := $FF;
  end;
end;
end.
