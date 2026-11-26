unit GB008701F0;
interface
type
TI = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
end;
TX = class(TObject)
  function dep_008700B0: Integer;
  function dep_0087006C(I: Integer): TI;
  function sub_008701F0(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_008700B0: Integer; begin Result := 0; end;
function TX.dep_0087006C(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_008701F0(const S: AnsiString): Integer;
begin
  for Result := dep_008700B0 - 1 downto 0 do
    if dep_0040BE30(dep_0087006C(Result).F14, S) then Exit;
  Result := -1;
end;
end.
