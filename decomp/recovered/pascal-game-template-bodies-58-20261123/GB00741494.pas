unit GB00741494;
interface
type
TV00741494 = class;
TV00741494 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Boolean;
  procedure dep_00741538(P0: Byte);
  procedure sub_00741494(A: Byte);
end;
implementation
procedure TV00741494.dep_00741538(P0: Byte);
begin end;
procedure TV00741494.sub_00741494(A: Byte);
begin
  F90 := Boolean(A);
  if not F90 then Exit;
  dep_00741538(1);
end;
end.
