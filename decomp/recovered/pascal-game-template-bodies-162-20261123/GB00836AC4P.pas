unit GB00836AC4P;
interface
type
TC = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  Pad1: array[0..$38-$10-1] of Byte;
  F38: Boolean;
  F39: Byte;
  procedure sub_00836AC4(V: Boolean);
end;
implementation
procedure TX.sub_00836AC4(V: Boolean);
var B: Boolean;
begin
  if V <> F38 then
  begin
    F38 := Boolean(Byte(V));
    if Boolean(Byte(V)) then F39 := 0 else F39 := $FF;
    if FC <> nil then FC.F50 := F39;
  end;
end;
end.
