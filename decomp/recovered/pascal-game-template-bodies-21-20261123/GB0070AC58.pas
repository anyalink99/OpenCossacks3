unit GB0070AC58;
interface
type
TW0070AC58_0 = class;
TV0070AC58 = class;
TW0070AC58_2 = class;
TW0070AC58_0 = class(TObject)
  procedure dep_0051D464;
end;
TV0070AC58 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW0070AC58_2;
  Pad1: array[0..43] of Byte;
  F80: TW0070AC58_2;
  procedure sub_0070AC58(A: TW0070AC58_0; B: Integer);
end;
TW0070AC58_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
implementation
procedure TW0070AC58_0.dep_0051D464;
begin end;
procedure TV0070AC58.sub_0070AC58(A: TW0070AC58_0; B: Integer);
var L0: TW0070AC58_2; T0: TW0070AC58_2;
begin
  if A = nil then Exit;
  L0 := F50;
  T0 := F80;
  T0.F10 := B;
  F50 := T0;
  A.dep_0051D464;
  F50 := TW0070AC58_2(L0);
end;
end.
