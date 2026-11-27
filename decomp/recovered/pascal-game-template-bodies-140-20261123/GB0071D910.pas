unit GB0071D910;
// sym: TX.sub_0071D910
interface
type
TArr = array of array of Boolean;
TX = class(TObject)
  procedure sub_0071D910(var A: TArr);
end;
implementation
procedure TX.sub_0071D910(var A: TArr);
var I, J: Integer;
begin
  for I := High(A) - 1 downto 0 do
    for J := High(A[0]) - 1 downto 0 do
      A[I][J] := False;
end;
end.
