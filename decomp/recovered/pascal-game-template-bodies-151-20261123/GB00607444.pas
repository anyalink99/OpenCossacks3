unit GB00607444;
interface
function sub_00607444(B: Byte): Integer;
implementation
function sub_00607444(B: Byte): Integer;
begin
  case B of
    1: Result := 1;
    2: Result := 2;
    3: Result := 4;
    4: Result := 3;
  else
    Result := 0;
  end;
end;
end.
