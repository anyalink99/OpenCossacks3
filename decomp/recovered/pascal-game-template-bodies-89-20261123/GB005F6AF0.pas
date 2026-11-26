unit GB005F6AF0;
//SYM TX.sub_005F6AF0
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TX;
  Pad1: array[0..$174-$5C-1] of Byte;
  F174: Pointer;
  procedure dep_005F6B10(P: Pointer);
  procedure sub_005F6AF0(P: TX);
end;
implementation
procedure TX.dep_005F6B10(P: Pointer); begin end;
procedure TX.sub_005F6AF0(P: TX);
begin
  if P = nil then dep_005F6B10(nil)
  else if P.F58 = Self then dep_005F6B10(P.F174);
end;
end.
