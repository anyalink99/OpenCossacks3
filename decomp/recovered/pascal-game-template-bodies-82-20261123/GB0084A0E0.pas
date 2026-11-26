unit GB0084A0E0;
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
  Pad0: array[0..$18-$10-1] of Byte;
  FOn: TEv;
  procedure dep_0084A1C8(A, B: Integer);
  procedure sub_0084A0E0;
end;
implementation
procedure TX.dep_0084A1C8(A, B: Integer); begin end;
procedure TX.sub_0084A0E0;
var I, J: Integer;
begin
  dep_0084A1C8(FC, F8);
  for I := 0 to FC - 1 do
    for J := 0 to F8 - 1 do
      F4^[I]^[J] := 0;
  if Assigned(FOn) then FOn(Self);
end;
end.
