unit GB008915BC;
interface
function dep_008915A8: Integer;
function sub_008915BC(A: Integer): Integer;
implementation
function dep_008915A8: Integer; begin Result := 0; end;
function sub_008915BC(A: Integer): Integer;
begin
  case A and $7F of
    0, 8: Result := dep_008915A8;
    1: Result := 1;
    2: Result := 4;
    4: Result := $F;
    3: Result := 8;
    5: Result := $10;
    7: Result := $20;
  else
    Result := $18;
  end;
end;
end.
