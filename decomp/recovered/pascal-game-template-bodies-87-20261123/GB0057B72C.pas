unit GB0057B72C;
interface
type
TE = procedure(Sender: TObject; var Handled: Boolean) of object;
TX = class(TObject)
  Pad0: array[0..$D0-5] of Byte;
  FD0: TE;
  procedure dep_0057B550;
  procedure M(Sender: TObject; var Handled: Boolean);
end;
implementation
procedure TX.dep_0057B550; begin end;
procedure TX.M(Sender: TObject; var Handled: Boolean);
begin
  if Assigned(FD0) then FD0(Sender, Handled);
  if Handled then dep_0057B550;
end;
end.
