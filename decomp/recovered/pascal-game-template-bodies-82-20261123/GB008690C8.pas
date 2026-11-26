unit GB008690C8;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TX = class(TObject)
  Pad: array[0..$D0-5] of Byte;
  FD0: Single;
  FD4: set of TE;
  function dep_0086914C: Boolean;
  procedure sub_008690C8(V: Single);
end;
implementation
function TX.dep_0086914C: Boolean; begin Result := False; end;
procedure TX.sub_008690C8(V: Single);
begin
  FD0 := V;
  if FD0 <= 0 then FD0 := 0;
  if not dep_0086914C then FD4 := FD4 - [e2];
end;
end.
