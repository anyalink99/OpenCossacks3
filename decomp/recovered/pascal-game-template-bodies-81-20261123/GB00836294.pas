unit GB00836294;
interface
type
TI = class(TObject)
  F4: AnsiString;
end;
TX = class(TObject)
  function dep_008364A4: Integer;
  function dep_00836280(I: Integer): TI;
  function sub_00836294(S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_008364A4: Integer; begin Result := 0; end;
function TX.dep_00836280(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00836294(S: AnsiString): TI;
var I: Integer;
begin
  for I := 0 to dep_008364A4 - 1 do begin
    Result := dep_00836280(I);
    if dep_0040BE30(Result.F4, S) then Exit;
  end;
  Result := nil;
end;
end.
