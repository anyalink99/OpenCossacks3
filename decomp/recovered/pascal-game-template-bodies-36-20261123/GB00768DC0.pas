unit GB00768DC0;
interface
type
TV00768DC0 = class;
TW00768DC0_1 = class;
TV00768DC0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  procedure dep_00425C8C(P0: TObject);
  procedure sub_00768DC0(A: TW00768DC0_1);
end;
TW00768DC0_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TC007669B8 = class(TW00768DC0_1) end;
implementation
procedure TV00768DC0.dep_00425C8C(P0: TObject);
begin end;
procedure TV00768DC0.sub_00768DC0(A: TW00768DC0_1);
begin
  dep_00425C8C(A);
  if not (A is TC007669B8) then Exit;
  F18 := A.F18;
end;
end.
