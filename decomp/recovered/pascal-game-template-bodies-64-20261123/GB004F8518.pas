unit GB004F8518;
interface
type
TW004F8518_0 = class;
TW004F8518_1 = class;
TV004F8518 = class;
TW004F8518_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..63] of Byte;
  F60: TV004F8518;
end;
TW004F8518_1 = class(TObject)

end;
TV004F8518 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure sub_004F8518(A: TW004F8518_1);
end;
TC004F5CD0 = class(TW004F8518_1) end;
implementation
procedure TV004F8518.sub_004F8518(A: TW004F8518_1);
var T0: TW004F8518_0;
begin
  T0 := TW004F8518_0(A as TC004F5CD0);
  T0.F60 := Self;
  T0.F1C := F1C;
end;
end.
