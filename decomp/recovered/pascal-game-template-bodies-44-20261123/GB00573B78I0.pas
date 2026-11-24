unit GB00573B78I0;
interface
type
TW00573B78_0 = class;
TW00573B78_1 = class;
TV00573B78 = class;
TW00573B78_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00573B78_1;
end;
TW00573B78_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
end;
TV00573B78 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00573B78_0;
  procedure sub_00573B78(const A: AnsiString);
end;
implementation
procedure TV00573B78.sub_00573B78(const A: AnsiString);
begin
  if (F10.F8) = nil then Exit;
  (F10.F8).F14 := A;
end;
end.
