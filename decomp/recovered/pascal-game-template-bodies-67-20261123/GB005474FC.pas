unit GB005474FC;
interface
type
TW005474FC_0 = class;
TV005474FC = class;
TW005474FC_2 = class;
TW005474FC_3 = class;
TW005474FC_4 = ^TW005474FC_4R;
TW005474FC_5 = class;
TW005474FC_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
end;
TV005474FC = class(TObject)
  F4: TW005474FC_0;
  F8: TW005474FC_5;
  function sub_005474FC(A: Integer; B: Integer; S0: Single): Integer;
end;
TW005474FC_2 = class(TObject)
  F4: Integer;
end;
TW005474FC_3 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005474FC_2;
end;
TW005474FC_4R = record
  F0: TW005474FC_3;
end;
TW005474FC_5 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005474FC_4;
end;
implementation
function TV005474FC.sub_005474FC(A: Integer; B: Integer; S0: Single): Integer;
var T0: TW005474FC_0;
begin
  T0 := F4;
  if S0 >= T0.F1C then begin
if S0 < T0.F24 then begin
Result := F8.F8.F0.F10.F4;
Exit;
end;
end;
  Result := 0;
end;
end.
