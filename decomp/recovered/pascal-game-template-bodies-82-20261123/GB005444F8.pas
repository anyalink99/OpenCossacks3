unit GB005444F8;
interface
type
TI = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
end;
TIArr = array[0..0] of Pointer;
PIArr = ^TIArr;
TX = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
  Pad0: array[0..$1C-$10-1] of Byte;
  F1C: TI;
  function sub_005444F8(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005444F8(const S: AnsiString): TI;
var I: Integer;
begin
  Result := F1C;
  for I := 0 to FC - 1 do
    if (F8^[I] <> nil) and dep_0040BE30(TI(F8^[I]).F18, S) then begin
      Result := F8^[I];
      Break;
    end;
end;
end.
