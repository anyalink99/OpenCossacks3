unit GB005A4710;
interface
type
TW005A4710_0 = class;
TV005A4710 = class;
TW005A4710_0 = class(TObject)

end;
TV005A4710 = class(TObject)
  procedure dep_00425C8C(P0: TObject);
  procedure sub_005A4710(A: TW005A4710_0);
end;
TC005A4028 = class(TW005A4710_0) end;
implementation
procedure TV005A4710.dep_00425C8C(P0: TObject);
begin end;
procedure TV005A4710.sub_005A4710(A: TW005A4710_0);
begin
  if not (A is TC005A4028) then Exit;
  dep_00425C8C(A);
end;
end.
