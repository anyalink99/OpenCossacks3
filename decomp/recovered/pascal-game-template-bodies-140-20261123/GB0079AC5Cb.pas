unit GB0079AC5Cb;
interface
type
TI = class(TObject)
  F4: Integer;
end;
TArr = array[0..1000] of TI;
TX = class(TObject)
  Pad: array[4..7] of Byte;
  F8: ^TArr;
  FC: Integer;
  procedure dep_0089E128(I: Integer);
  procedure sub_0079AC5C(V: Integer);
end;
implementation
procedure TX.dep_0089E128(I: Integer); begin end;
procedure TX.sub_0079AC5C(V: Integer);
var I: Integer;
begin
  for I := 0 to FC - 1 do
    if V = F8^[I].F4 then
    begin
      dep_0089E128(I);
      Break;
    end;
end;
end.
