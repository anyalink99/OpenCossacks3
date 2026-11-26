unit GB007FF81C;
//SYM TX.sub_007FF81C
interface
type
TX = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Byte;
  procedure sub_007FF81C;
end;
implementation
procedure TX.sub_007FF81C;
begin
  if FB4 = 1 then FB4 := 0 else FB4 := 1;
end;
end.
