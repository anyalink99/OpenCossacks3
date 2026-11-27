unit GB00576FA8g;
interface
type
TC005769FC = class(TObject)
  constructor dep_00576D04;
  procedure dep_00576E30(P: Integer);
end;
TX = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: TC005769FC;
  F18: Integer;
  procedure sub_00576FA8;
end;
implementation
constructor TC005769FC.dep_00576D04; begin end;
procedure TC005769FC.dep_00576E30(P: Integer); begin end;
procedure TX.sub_00576FA8;
var B: Byte;
begin
  if F14 = nil then
  begin
    F14 := TC005769FC.dep_00576D04;
    F14.dep_00576E30(F18);
    for B := 1 to 4 do ;
  end;
end;
end.
