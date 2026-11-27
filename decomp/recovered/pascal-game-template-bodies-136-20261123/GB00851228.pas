unit GB00851228;
interface
type
TI = class(TObject)
  Pad0: array[0..$390-5] of Byte;
  F390: AnsiString;
end;
TX = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
  function sub_00851228(const S: AnsiString): Integer;
end;
function dep_0040BD8C(const A, B: AnsiString): Integer;
implementation
function TX.dep_00424D50(I: Integer): TI; begin Result := nil; end;
function dep_0040BD8C(const A, B: AnsiString): Integer; begin Result := 0; end;
function TX.sub_00851228(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F8 - 1 do
    if dep_00424D50(I) <> nil then if dep_0040BD8C(dep_00424D50(I).F390, S) = 0 then begin
      Result := I;
      Break;
    end;
end;
end.
