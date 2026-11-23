unit GB005E1790;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV005E1790 = class;
TV005E1790 = class(TObject)
  F4: TD0089DD0C;
  F8: Integer;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV005E1790.Create(A: Integer);
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := A;
end;
end.
