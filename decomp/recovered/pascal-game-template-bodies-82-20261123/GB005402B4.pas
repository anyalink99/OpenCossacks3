unit GB005402B4;
interface
type
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Single;
  procedure dep_00540344(B: Boolean);
  procedure sub_005402B4(V: Single);
end;
implementation
procedure TX.dep_00540344(B: Boolean); begin end;
procedure TX.sub_005402B4(V: Single);
begin
  if FB8 <> V then begin
    if V > 0 then FB8 := V else FB8 := 0;
    dep_00540344(False);
  end;
end;
end.
