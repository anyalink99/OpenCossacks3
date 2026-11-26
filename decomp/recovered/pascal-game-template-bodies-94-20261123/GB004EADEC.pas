unit GB004EADEC;
interface
type
TX = class(TObject)
  procedure dep_004EA144(P: Pointer);
  procedure dep_004EABFC(P: Pointer);
  procedure sub_004EADEC(P: Pointer);
end;
implementation
procedure TX.dep_004EA144(P: Pointer); begin end;
procedure TX.dep_004EABFC(P: Pointer); begin end;
procedure TX.sub_004EADEC(P: Pointer);
begin
  try
    dep_004EA144(P);
    dep_004EABFC(P);
  finally
  end;
end;
end.
