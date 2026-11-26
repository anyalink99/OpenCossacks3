unit GB00893880;
interface
type
TI = class(TObject)
  F4: AnsiString;
end;
TArr = array[0..0] of TI;
TL = class(TObject)
  F4: Integer;
  F8: ^TArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$24-4-1] of Byte;
  F24: TL;
  function sub_00893880(S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00893880(S: AnsiString): Integer;
var I: Integer; It: TI;
begin
  Result := -1;
  for I := 0 to F24.FC - 1 do
  begin
    It := F24.F8^[I];
    if dep_0040BE30(S, It.F4) then
    begin
      Result := I;
      Break;
    end;
  end;
end;
end.
