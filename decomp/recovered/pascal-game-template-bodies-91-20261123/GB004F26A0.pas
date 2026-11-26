unit GB004F26A0;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TI;
  function sub_004F26A0(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00425DE4(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_004F26A0(const S: AnsiString): Integer;
begin
  for Result := dep_00425DDC - 1 downto 0 do
    if dep_0040BE30(dep_00425DE4(Result).F10, S) then Exit;
  Result := -1;
end;
end.
