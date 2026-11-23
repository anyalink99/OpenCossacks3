unit GB00761BB4;
interface
type
TV00761BB4 = class;
TW00761BB4_1 = class;
TV00761BB4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  procedure dep_00425C8C(P0: TObject);
  procedure sub_00761BB4(A: TW00761BB4_1);
end;
TW00761BB4_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TC0075F2E0 = class(TW00761BB4_1) end;
implementation
procedure TV00761BB4.dep_00425C8C(P0: TObject);
begin end;
procedure TV00761BB4.sub_00761BB4(A: TW00761BB4_1);
begin
  dep_00425C8C(A);
  if not (A is TC0075F2E0) then Exit;
  F18 := A.F18;
end;
end.
