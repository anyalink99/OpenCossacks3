unit GB007413D4;
interface
type
TV007413D4 = class;
TV007413D4 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Byte;
  procedure dep_00741538(P0: Byte; P1: Byte);
  procedure sub_007413D4(A: Byte);
end;
implementation
procedure TV007413D4.dep_00741538(P0: Byte; P1: Byte);
begin end;
procedure TV007413D4.sub_007413D4(A: Byte);
begin
  F4C := A;
  if F4C = 3 then Exit;
  dep_00741538(3, F4C);
end;
end.
