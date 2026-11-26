unit GB0088FBC0;
interface
type
TX = class(TObject)
  Pad0: array[0..$134-5] of Byte;
  F134: Single;
  procedure sub_0088FBC0(S: Single);
end;
procedure dep_004AFBEC(S: Single); stdcall;
implementation
procedure dep_004AFBEC(S: Single); stdcall; begin end;
procedure TX.sub_0088FBC0(S: Single);
begin
  if S <> F134 then begin
    F134 := S;
    dep_004AFBEC(S);
  end;
end;
end.
