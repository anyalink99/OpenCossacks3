unit GB0056A93C;
interface
type
TI = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
end;
TIArr = array[0..1023] of TI;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TIArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function sub_0056A93C(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0056A93C(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(F4.F8^[I].F20, S) then begin
      Result := I;
      Exit;
    end;
end;
end.
