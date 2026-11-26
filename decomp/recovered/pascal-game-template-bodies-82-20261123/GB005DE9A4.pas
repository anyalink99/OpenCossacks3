unit GB005DE9A4;
interface
type
TRec = record Name: AnsiString; V: Integer; end;
TArr = array of TRec;
TX = class(TObject)
  F4: TArr;
  function sub_005DE9A4(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005DE9A4(const S: AnsiString): Integer;
var I: Integer;
begin
  for I := High(F4) downto 0 do
    if dep_0040BE30(F4[I].Name, S) then begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;
end.
