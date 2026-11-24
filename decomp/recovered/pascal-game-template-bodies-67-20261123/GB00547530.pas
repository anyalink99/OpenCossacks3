unit GB00547530;
interface
type
TW00547530_0 = class;
TV00547530 = class;
TW00547530_2 = class;
TW00547530_3 = ^TW00547530_3R;
TW00547530_4 = class;
TW00547530_5 = class;
TW00547530_6 = class;
TW00547530_7 = ^TW00547530_7R;
TW00547530_8 = class;
TW00547530_0 = class(TObject)
  F4: TW00547530_4;
  Pad0: array[0..19] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
end;
TV00547530 = class(TObject)
  F4: TW00547530_0;
  F8: TW00547530_8;
  function sub_00547530(A: Integer; B: Integer; S0: Single): Integer;
end;
TW00547530_2 = class(TObject)
  Pad0: array[0..12] of Byte;
  F11: Boolean;
end;
TW00547530_3R = record
  F0: TW00547530_2;
end;
TW00547530_4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00547530_3;
end;
TW00547530_5 = class(TObject)
  F4: Integer;
end;
TW00547530_6 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00547530_5;
end;
TW00547530_7R = record
  F0: TW00547530_6;
end;
TW00547530_8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00547530_7;
end;
implementation
function TV00547530.sub_00547530(A: Integer; B: Integer; S0: Single): Integer;
var T0: TW00547530_0;
begin
  T0 := F4;
  if S0 >= T0.F1C then begin
if (S0 < T0.F24) and (not F4.F4.F8.F0.F11) then begin
Result := F8.F8.F0.F10.F4;
Exit;
end;
end;
  Result := 0;
end;
end.
