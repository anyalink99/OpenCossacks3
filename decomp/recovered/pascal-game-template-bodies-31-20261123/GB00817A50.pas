unit GB00817A50;
interface
type
TW00817A50_0 = class;
TW00817A50_1 = class;
TV00817A50 = class;
TW00817A50_3 = class;
TW00817A50_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Single;
end;
TW00817A50_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00817A50_0;
end;
TV00817A50 = class(TObject)
  Pad0: array[0..375] of Byte;
  F17C: TW00817A50_1;
  procedure sub_00817A50(A: TW00817A50_3);
end;
TW00817A50_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Double;
end;
implementation
procedure TV00817A50.sub_00817A50(A: TW00817A50_3);
begin
  F17C.F18.F8 := A.F8;
end;
end.
