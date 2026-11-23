unit GB00803970;
interface
type
TW00803970_0 = class;
TV00803970 = class;
TW00803970_2 = class;
TW00803970_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TV00803970 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00803970_2;
  procedure sub_00803970(A: TW00803970_0);
end;
TW00803970_2 = class(TObject)
  procedure dep_008023A4(P0: Integer);
end;
TC00801F54 = class(TW00803970_0) end;
implementation
procedure TW00803970_2.dep_008023A4(P0: Integer);
begin end;
procedure TV00803970.sub_00803970(A: TW00803970_0);
begin
  if not (A is TC00801F54) then Exit;
  F14.dep_008023A4(A.F14);
end;
end.
