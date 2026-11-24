unit GB007422B8;
interface
type
TV007422B8 = class;
TV007422B8 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: Boolean;
  procedure dep_00741538(P0: Byte);
  procedure sub_007422B8(A: Byte);
end;
implementation
procedure TV007422B8.dep_00741538(P0: Byte);
begin end;
procedure TV007422B8.sub_007422B8(A: Byte);
begin
  FD4 := Boolean(A);
  if not FD4 then Exit;
  dep_00741538(2);
end;
end.
