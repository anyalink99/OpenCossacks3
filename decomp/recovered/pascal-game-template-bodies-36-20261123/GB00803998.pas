unit GB00803998;
interface
type
TW00803998_0 = class;
TV00803998 = class;
TW00803998_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV00803998 = class(TObject)
  procedure dep_008038A8(P0: Integer);
  procedure dep_00803970(P0: TObject);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_00803998(A: TW00803998_0);
end;
TC00801F54 = class(TW00803998_0) end;
implementation
procedure TV00803998.dep_008038A8(P0: Integer);
begin end;
procedure TV00803998.dep_00803970(P0: TObject);
begin end;
procedure TV00803998.dep_004CCA10(P0: TObject);
begin end;
procedure TV00803998.sub_00803998(A: TW00803998_0);
begin
  if (A is TC00801F54) then begin
dep_008038A8(A.F10);
dep_00803970(A);
end;
  dep_004CCA10(A);
end;
end.
