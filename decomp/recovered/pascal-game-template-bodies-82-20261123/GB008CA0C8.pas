unit GB008CA0C8;
interface
type
TNotify = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$22E-5] of Byte;
  F22E: Boolean;
  Pad1: array[0..$358-$22F-1] of Byte;
  F358: TNotify;
  procedure dep_008C9988(S: TObject);
  procedure sub_008CA0C8(V: TNotify);
end;
implementation
procedure TX.dep_008C9988(S: TObject); begin end;
procedure TX.sub_008CA0C8(V: TNotify);
begin
  if not Assigned(V) then
    dep_008C9988(Self);
  F358 := V;
  if not F22E then
    dep_008C9988(Self);
end;
end.
