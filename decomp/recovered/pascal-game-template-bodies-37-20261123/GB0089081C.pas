unit GB0089081C;
interface
type
TV0089081C = class;
TV0089081C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure sub_0089081C;
end;
implementation
procedure TV0089081C.sub_0089081C;
begin
  F8 := (F8 + 1);
end;
end.
