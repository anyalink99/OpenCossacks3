unit GB0057BA2C;
interface
type
TE = procedure(Sender: TObject) of object;
TQ = class(TObject)
  Pad0: array[0..$140-5] of Byte;
  F140: TE;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TQ;
  Pad1: array[0..$90-$60-1] of Byte;
  F90: TE;
  procedure SetV(V: TE);
end;
implementation
procedure TX.SetV(V: TE);
begin
  if F5C <> nil then F5C.F140 := V;
  F90 := V;
end;
end.
