unit GB00573B68;
interface
type
TW00573B68_0 = class;
TW00573B68_1 = class;
TV00573B68 = class;
TW00573B68_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00573B68_1;
end;
TW00573B68_1 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
end;
TV00573B68 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00573B68_0;
  procedure sub_00573B68(A: Integer);
end;
implementation
procedure TV00573B68.sub_00573B68(A: Integer);
begin
  if F10.F8 = nil then Exit;
  F10.F8.F20 := A;
end;
end.
