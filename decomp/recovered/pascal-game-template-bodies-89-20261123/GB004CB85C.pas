unit GB004CB85C;
interface
type
TS = set of 0..7;
TNE = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TS;
  Pad1: array[0..$88-$55-1] of Byte;
  F88: TNE;
  procedure sub_004CB85C;
end;
implementation
procedure TX.sub_004CB85C;
begin
  if not (3 in F54) then Include(F54, 3);
  if Assigned(F88) then F88(Self);
end;
end.
