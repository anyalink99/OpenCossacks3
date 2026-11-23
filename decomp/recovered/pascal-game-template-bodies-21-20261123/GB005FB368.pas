unit GB005FB368;
interface
type
TW005FB368_0 = class;
TW005FB368_0 = class(TObject)

end;
TV005FB368 = class(TObject) procedure sub_005FB368(A: Integer; B: Integer; S0: TW005FB368_0); end;
procedure dep_005F0AB0(P0: TObject);
implementation
procedure dep_005F0AB0(P0: TObject);
begin end;
procedure TV005FB368.sub_005FB368(A: Integer; B: Integer; S0: TW005FB368_0);
begin
  if S0 = nil then Exit;
  dep_005F0AB0(S0);
end;
end.
