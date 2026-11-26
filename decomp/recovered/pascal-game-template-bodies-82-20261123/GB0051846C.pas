unit GB0051846C;
interface
function sub_0051846C(X: Integer): Byte;
implementation
function sub_0051846C(X: Integer): Byte;
begin
  case X of
    1: Result := 1;
    2: Result := 2;
    4: Result := 3;
    8: Result := 4;
    $10: Result := 5;
    $20: Result := 6;
    $40: Result := 7;
  else
    Result := 0;
  end;
end;
end.
