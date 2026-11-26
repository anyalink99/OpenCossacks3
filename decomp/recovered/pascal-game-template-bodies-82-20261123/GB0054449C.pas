unit GB0054449C;
interface
type
TE = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TX = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
  function sub_0054449C(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0054449C(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to FC - 1 do
    if dep_0040BE30(F8^[I].F18, S) then begin
      Result := I;
      Break;
    end;
end;
end.
