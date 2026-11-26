//85C838 155 XPath.sub_0085C838 TX.sub_0085C838
unit GB0085C838;
interface
type
TCell = record F0, F4, F8: Integer; end;
TRows = array of array of TCell;
PRows = ^TRows;
T4 = class(TObject)
  function dep_007D94A0: PRows;
  procedure dep_007D95A0;
  procedure dep_007D958C;
end;
T8 = class(TObject)
  function dep_0084A958(Y, X: Integer): Boolean;
end;
TX = class(TObject)
  F4: T4;
  F8: T8;
  procedure sub_0085C838(X1, Y1, X2, Y2: Integer);
end;
implementation
function T4.dep_007D94A0: PRows; begin Result := nil; end;
procedure T4.dep_007D95A0; begin end;
procedure T4.dep_007D958C; begin end;
function T8.dep_0084A958(Y, X: Integer): Boolean; begin Result := False; end;
procedure TX.sub_0085C838(X1, Y1, X2, Y2: Integer);
var L: PRows; X, Y: Integer;
begin
  L := F4.dep_007D94A0;
  F4.dep_007D95A0;
  F4.dep_007D958C;
  for X := X1 to X2 do
    for Y := Y1 to Y2 do
      if not F8.dep_0084A958(Y, X) then
        L^[X][Y].F4 := -2
      else
        L^[X][Y].F4 := $7FFF;
end;
end.
