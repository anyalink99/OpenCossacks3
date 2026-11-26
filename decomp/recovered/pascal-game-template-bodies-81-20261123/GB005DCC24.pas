unit GB005DCC24;
interface
type
TI = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TI;
  function sub_005DCC24(S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00425DE4(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005DCC24(S: AnsiString): Integer;
begin
  for Result := 0 to dep_00425DDC - 1 do
    if dep_0040BE30(dep_00425DE4(Result).FC, S) then Exit;
  Result := -1;
end;
end.
