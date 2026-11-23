unit GB005D7064;
interface
type
TW005D7064_0 = class;
TV005D7064 = class;
TW005D7064_2 = class;
TW005D7064_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: Integer;
  F1C: Integer;
  Pad2: array[0..0] of Byte;
  F21: Byte;
  Pad3: array[0..1] of Byte;
  F24: Integer;
  F28: Integer;
  Pad4: array[0..7] of Byte;
  F34: Integer;
end;
TV005D7064 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005D7064_2;
  function dep_00425C6C: TW005D7064_0;
  procedure sub_005D7064;
end;
TW005D7064_2 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: Integer;
  FCC: Byte;
  Pad1: array[0..2] of Byte;
  FD0: Integer;
  FD4: Integer;
  FD8: Byte;
  Pad2: array[0..2] of Byte;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
end;
implementation
function TV005D7064.dep_00425C6C: TW005D7064_0;
begin Result := nil; end;
procedure TV005D7064.sub_005D7064;
var T0: TW005D7064_0;
begin
  T0 := dep_00425C6C;
  T0.F10 := F18.FC8;
  T0.F14 := F18.FCC;
  T0.F18 := F18.FD0;
  T0.F1C := F18.FD4;
  T0.F21 := F18.FD8;
  T0.F24 := F18.FDC;
  T0.F28 := F18.FE0;
  T0.F34 := F18.FE4;
end;
end.
