unit GB0057D950;
interface

type
TArr = array[0..63] of Pointer;
TX = class(TObject)
  procedure M;
end;
var dep_008F7080: TArr;
procedure dep_00895358(var A: TArr; I: Integer; O: TObject; F: Boolean);
implementation
procedure dep_00895358(var A: TArr; I: Integer; O: TObject; F: Boolean); begin end;
procedure TX.M;
begin
  repeat
    dep_00895358(dep_008F7080, 2, Self, False);
  until True;
end;
end.
