unit GB005474C8;
interface
type
TW005474C8_0 = class;
TV005474C8 = class;
TW005474C8_2 = class;
TW005474C8_3 = class;
TW005474C8_4 = ^TW005474C8_4R;
TW005474C8_5 = class;
TW005474C8_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  Pad1: array[0..3] of Byte;
  F14: Single;
end;
TV005474C8 = class(TObject)
  F4: TW005474C8_0;
  F8: TW005474C8_5;
  function sub_005474C8(A: Integer; B: Integer; S0: Single): Integer;
end;
TW005474C8_2 = class(TObject)
  F4: Integer;
end;
TW005474C8_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005474C8_2;
end;
TW005474C8_4R = record
  F0: TW005474C8_3;
end;
TW005474C8_5 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005474C8_4;
end;
implementation
function TV005474C8.sub_005474C8(A: Integer; B: Integer; S0: Single): Integer;
var T0: TW005474C8_0;
begin
  T0 := F4;
  if S0 >= T0.FC then begin
if S0 < T0.F14 then begin
Result := F8.F8.F0.FC.F4;
Exit;
end;
end;
  Result := 0;
end;
end.
