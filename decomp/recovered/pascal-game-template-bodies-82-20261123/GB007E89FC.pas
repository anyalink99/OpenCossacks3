unit GB007E89FC;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function sub_007E89FC(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_007E89FC(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(S, F4.F8^[I].FC) then begin
      Result := I;
      Break;
    end;
end;
end.
