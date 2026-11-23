unit GB0054333C;
interface
type TD004F0DF4 = class(TObject) constructor dep_004F0DF4(P0: TObject); end; TD004F0DF4C = class of TD004F0DF4;
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV0054333C = class;
TP0054333C = class(TObject) constructor Create; end;
TV0054333C = class(TP0054333C)
  F4: TD004F0DF4;
  F8: TD00404544;
  constructor Create;
end;
var dep_004E9064: TD004F0DF4C;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TD004F0DF4.dep_004F0DF4(P0: TObject);
begin end;
constructor TP0054333C.Create;
begin end;
constructor TV0054333C.Create;
begin
  inherited Create;
  F4 := dep_004E9064.dep_004F0DF4(F4);
  F8 := dep_004229D8.dep_00404544;
end;
end.
