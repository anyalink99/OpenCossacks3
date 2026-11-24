unit GB0073DC0C;
interface
type
TV0073DC0C = class;
TV0073DC0C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure sub_0073DC0C;
end;
const dep_0073DC18: Integer = 0;
implementation
procedure TV0073DC0C.sub_0073DC0C;
begin
  F8 := dep_0073DC18;
end;
end.
