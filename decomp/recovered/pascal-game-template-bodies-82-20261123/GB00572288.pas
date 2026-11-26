unit GB00572288;
{$G+}
interface
uses GC00572288;
type
TX = class(TObject)
  procedure dep_00572510(P: Cardinal);
  procedure dep_005722C0(P: Cardinal);
  procedure sub_00572288(P: Cardinal);
end;
procedure dep_00570C78;
implementation
procedure TX.dep_00572510(P: Cardinal); begin end;
procedure TX.dep_005722C0(P: Cardinal); begin end;
procedure dep_00570C78; begin end;
procedure TX.sub_00572288(P: Cardinal);
begin
  if P <> 0 then begin
    dep_00572510(P);
    dep_005722C0(P);
    dep_009034D8(1, @P);
    dep_00570C78;
  end;
end;
end.
