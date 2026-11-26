unit GB0084A188;
interface
type
TBArr = array[0..0] of Byte;
PBArr = ^TBArr;
TPArr = array[0..0] of PBArr;
PPArr = ^TPArr;
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  F4: PPArr;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: TEv;
  procedure sub_0084A188;
end;
implementation
procedure TX.sub_0084A188;
var I, J: Integer;
begin
  for I := 0 to FC - 1 do
    for J := 0 to F8 - 1 do
      F4^[I]^[J] := 0;
  if Assigned(F18) then F18(Self);
end;
end.
