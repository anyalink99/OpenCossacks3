unit GB005DE0D0;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function dep_005DE178(I: Integer): TI;
  function sub_005DE0D0(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_005DE178(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005DE0D0(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    with dep_005DE178(I) do
      if dep_0040BE30(S, FC) then begin
        Result := I;
        Break;
      end;
end;
end.
