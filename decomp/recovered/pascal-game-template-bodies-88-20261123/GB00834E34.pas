unit GB00834E34;
interface
type
TI = class(TObject)
  Pad: array[0..$10-4-1] of Byte;
  F: AnsiString;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(I: Integer): TI;
  function sub_00834E34(S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00834E0C(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00834E34(S: AnsiString): TI;
var I: Integer;
begin
  for I := 0 to dep_00425DDC - 1 do
  begin
    Result := dep_00834E0C(I);
    if dep_0040BE30(Result.F, S) then Exit;
  end;
  Result := nil;
end;
end.
