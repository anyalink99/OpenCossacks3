unit GB00576FD8;
interface
type
TIt = class(TObject)
  F4: AnsiString;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TIt;
  function sub_00576FD8(const S: AnsiString): Integer;
end;
implementation
function TX.dep_00424D50(I: Integer): TIt; begin Result := nil; end;
function TX.sub_00576FD8(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F8 - 1 do
    if dep_00424D50(I).F4 = S then begin
      Result := I;
      Break;
    end;
end;
end.
