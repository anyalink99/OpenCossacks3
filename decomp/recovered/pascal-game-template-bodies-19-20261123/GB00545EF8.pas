unit GB00545EF8;
interface
type TD00545C88 = class(TObject) constructor dep_00545C88; end; TD00545C88C = class of TD00545C88;
type
TV00545EF8 = class;
TV00545EF8 = class(TObject)
  F4: TD00545C88;
  F8: Integer;
  FC: Byte;
  FD: Byte;
  constructor Create;
end;
var dep_005459E4: TD00545C88C;
implementation
constructor TD00545C88.dep_00545C88;
begin end;
constructor TV00545EF8.Create;
begin
  F4 := dep_005459E4.dep_00545C88;
  F8 := -1;
  FC := 0;
  FD := 0;
end;
end.
