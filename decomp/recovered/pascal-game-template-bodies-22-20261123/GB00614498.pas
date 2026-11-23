unit GB00614498;
interface
type
TV00614498 = class;
TW00614498_1 = class;
TV00614498 = class(TObject)
  F4: Integer;
  Pad0: array[0..19] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  procedure sub_00614498(A: TW00614498_1);
end;
TW00614498_1 = class(TObject)
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042C108(P0: Single);
end;
implementation
procedure TW00614498_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW00614498_1.dep_0042C108(P0: Single);
begin end;
procedure TV00614498.sub_00614498(A: TW00614498_1);
begin
  A.dep_0042B928(F4, 12);
  A.dep_0042C108(F1C);
  A.dep_0042C108(F20);
  A.dep_0042C108(F24);
end;
end.
