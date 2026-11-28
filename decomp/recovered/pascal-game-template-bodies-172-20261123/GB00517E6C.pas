unit GB00517E6C;
interface
function sub_00517E6C(A: Integer): Byte;
implementation
function sub_00517E6C(A: Integer): Byte;
begin
  case A of
    1: Result := 1;
    2: Result := 2;
    4: Result := 3;
    8: Result := 4;
    10: Result := 5;
    16: Result := 6;
  else
    Result := 0;
  end;
end;
end.
