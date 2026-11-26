unit GB0087165C;
interface
type
TC00870648 = class(TObject)
end;
TX = class(TObject)
  procedure dep_00425C8C(Source: TObject);
  procedure sub_0087165C(Source: TObject);
end;
implementation
procedure TX.dep_00425C8C(Source: TObject); begin end;
procedure TX.sub_0087165C(Source: TObject);
begin
  dep_00425C8C(Source);
  if Source is TC00870648 then ;
end;
end.
