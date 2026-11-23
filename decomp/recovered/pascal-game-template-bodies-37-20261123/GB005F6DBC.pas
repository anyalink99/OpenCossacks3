unit GB005F6DBC;
interface
type
TW005F6DBC_0 = class;
TV005F6DBC = class;
TW005F6DBC_0 = class(TObject)

end;
TV005F6DBC = class(TObject)
  procedure dep_005F6AF0(P0: TObject);
  procedure sub_005F6DBC(A: TW005F6DBC_0);
end;
TC005F659C = class(TW005F6DBC_0) end;
implementation
procedure TV005F6DBC.dep_005F6AF0(P0: TObject);
begin end;
procedure TV005F6DBC.sub_005F6DBC(A: TW005F6DBC_0);
begin
  if not (A is TC005F659C) then Exit;
  dep_005F6AF0(A);
end;
end.
