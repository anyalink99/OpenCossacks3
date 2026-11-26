unit GB00869C40;
interface
type
TI = class(TObject)
  Pad: array[0..$174-4-1] of Byte;
  F174: AnsiString;
end;
TX = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TI;
  function sub_00869C40(S: AnsiString): TI;
end;
var dep_0086724C: TClass;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00869C40(S: AnsiString): TI;
var I: Integer;
begin
  for I := 0 to dep_004C9D90 - 1 do
  begin
    Result := dep_004C9D70(I);
    if (Result is dep_0086724C) and dep_0040BE30(Result.F174, S) then Exit;
  end;
  Result := nil;
end;
end.
