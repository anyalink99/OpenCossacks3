unit GB00849304;
interface
type
TV00849304 = class;
TW00849304_1 = class;
TV00849304 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  procedure dep_00425C8C(P0: TObject);
  procedure sub_00849304(A: TW00849304_1);
end;
TW00849304_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TC00848A44 = class(TW00849304_1) end;
implementation
procedure TV00849304.dep_00425C8C(P0: TObject);
begin end;
procedure TV00849304.sub_00849304(A: TW00849304_1);
begin
  dep_00425C8C(A);
  if A = nil then Exit;
  if not (A is TC00848A44) then Exit;
  F18 := A.F18;
end;
end.
