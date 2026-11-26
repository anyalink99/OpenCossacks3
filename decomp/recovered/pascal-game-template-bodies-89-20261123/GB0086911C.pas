unit GB0086911C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: Integer;
  Pad1: array[0..$D4-$D0-1] of Byte;
  FD4: TS;
  function dep_0086914C: Boolean;
  procedure sub_0086911C(A: Integer);
end;
implementation
function TX.dep_0086914C: Boolean; begin Result := False; end;
procedure TX.sub_0086911C(A: Integer);
begin
  FCC := A;
  if not dep_0086914C then FD4 := FD4 - [e2];
end;
end.
