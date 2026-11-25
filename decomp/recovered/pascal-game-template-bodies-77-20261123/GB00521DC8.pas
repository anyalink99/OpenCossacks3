unit GB00521DC8;
interface
type
TV00521DC8 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  function sub_00521DC8: Byte;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV00521DC8.sub_00521DC8: Byte;
begin
  Result := 0;
  if F14 = 2 then
    if dep_0040BE30(F8, '/r') then Result := 9
    else if dep_0040BE30(F8, '/+') then Result := 10
    else if dep_0040BE30(F8, '/0') then Result := 1
    else if dep_0040BE30(F8, '/1') then Result := 2
    else if dep_0040BE30(F8, '/2') then Result := 3
    else if dep_0040BE30(F8, '/3') then Result := 4
    else if dep_0040BE30(F8, '/4') then Result := 5
    else if dep_0040BE30(F8, '/5') then Result := 6
    else if dep_0040BE30(F8, '/6') then Result := 7
    else if dep_0040BE30(F8, '/7') then Result := 8;
end;
end.
