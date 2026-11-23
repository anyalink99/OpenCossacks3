unit GB00846244;
interface
type
TV00846244 = class;
TV00846244 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
  procedure dep_00845E38(P0: Integer);
  constructor Create(A: Integer);
end;
implementation
procedure TV00846244.dep_00845E38(P0: Integer);
begin end;
constructor TV00846244.Create(A: Integer);
begin
  F60 := 0;
  dep_00845E38(A);
end;
end.
