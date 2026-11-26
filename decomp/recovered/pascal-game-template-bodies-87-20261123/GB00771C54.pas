unit GB00771C54;
interface
type
TX = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: Boolean;
  Pad1: array[0..$22C-$191-1] of Byte;
  F22C: Boolean;
  procedure dep_00771BE0;
  procedure dep_00771C0C;
  procedure SetV(V: Boolean);
end;
implementation
procedure TX.dep_00771BE0; begin end;
procedure TX.dep_00771C0C; begin end;
procedure TX.SetV(V: Boolean);
begin
  if F22C <> V then begin
    F22C := V;
    if F22C then dep_00771BE0 else dep_00771C0C;
    F190 := True;
  end;
end;
end.
