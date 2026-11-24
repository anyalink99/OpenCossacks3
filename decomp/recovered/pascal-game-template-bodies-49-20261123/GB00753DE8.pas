unit GB00753DE8;
interface
type
TW00753DE8_0 = class;
TV00753DE8 = class;
TW00753DE8_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TV00753DE8 = class(TObject)
  Pad0: array[0..319] of Byte;
  F144: TW00753DE8_0;
  procedure sub_00753DE8(var A: AnsiString);
end;
implementation
procedure TV00753DE8.sub_00753DE8(var A: AnsiString);
begin
  A := F144.F8;
end;
end.
