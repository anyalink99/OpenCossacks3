unit GB00869EF0;
//SYM TX.sub_00869EF0
interface
type
TEv = procedure(Sender: TObject; var P: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$150-5] of Byte;
  F150: TEv;
  procedure sub_00869EF0(var P: Integer);
end;
implementation
procedure TX.sub_00869EF0(var P: Integer);
begin
  if Assigned(F150) then F150(Self, P);
end;
end.
