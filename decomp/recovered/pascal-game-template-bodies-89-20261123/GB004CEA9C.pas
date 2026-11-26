unit GB004CEA9C;
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Single;
  procedure sub_004CEA9C(V: Single);
end;
implementation
procedure TX.sub_004CEA9C(V: Single);
begin
  if V <= 0 then V := 1;
  if FAC <> V then FAC := V;
end;
end.
