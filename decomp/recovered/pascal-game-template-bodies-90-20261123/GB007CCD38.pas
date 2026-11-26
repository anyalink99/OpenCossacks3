unit GB007CCD38;
interface
type
TX = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  function dep_007C7D48: AnsiString;
  function sub_007CCD38(S: AnsiString; B: Boolean): TX;
end;
implementation
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
function TX.dep_007C7D48: AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_007CCD38(S: AnsiString; B: Boolean): TX;
var I: Integer;
begin
  Result := nil;
  for I := 1 to dep_004C9D90 - 1 do begin
    if dep_0040BE30(dep_004C9D70(I).dep_007C7D48, S) then begin
      Result := dep_004C9D70(I);
      Break;
    end else if B then begin
      Result := dep_004C9D70(I).sub_007CCD38(S, B);
      if Result <> nil then Break;
    end;
  end;
end;
end.
