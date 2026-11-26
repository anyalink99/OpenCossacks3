unit GB0088FCEC;
interface
type
TX = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: Single;
  procedure sub_0088FCEC(V: Single);
end;
procedure dep_004AFC04(V: Single); stdcall;
implementation
procedure dep_004AFC04(V: Single); begin end;
procedure TX.sub_0088FCEC(V: Single);
begin
  if V <> F168 then begin
    F168 := V;
    dep_004AFC04(V);
  end;
end;
end.
