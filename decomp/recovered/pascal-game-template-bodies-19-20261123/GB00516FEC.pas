unit GB00516FEC;
interface
type TD00513064 = class(TObject) constructor dep_00513064(P0: Integer); end; TD00513064C = class of TD00513064;
type
TV00516FEC = class;
TV00516FEC = class(TObject)
  F4: TD00513064;
  constructor Create;
end;
var dep_005129C8: TD00513064C;
implementation
constructor TD00513064.dep_00513064(P0: Integer);
begin end;
constructor TV00516FEC.Create;
begin
  F4 := dep_005129C8.dep_00513064(0);
end;
end.
