unit GB008508EC;
interface
type
TI = class(TObject)
  Pad0: array[0..$390-5] of Byte;
  F390: AnsiString;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
  function sub_008508EC(const S: AnsiString): Integer;
end;
implementation
function TX.dep_00424D50(I: Integer): TI; begin Result := nil; end;
function TX.sub_008508EC(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F8 - 1 do
    if dep_00424D50(I).F390 = S then begin
      Result := I;
      Break;
    end;
end;
end.
