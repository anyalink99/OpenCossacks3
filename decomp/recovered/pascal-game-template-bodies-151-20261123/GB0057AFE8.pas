unit GB0057AFE8;
interface
type
TX = class(TObject)
  Pad0: array[0..220] of Byte;
  FE1: Byte;
  procedure sub_0057AFE8;
end;
procedure dep_00579554(B: Byte);
implementation
procedure dep_00579554(B: Byte); begin end;
procedure TX.sub_0057AFE8;
begin
  dep_00579554(FE1);
end;
end.
