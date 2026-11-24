unit GB00573B98I0;
interface
type
TW00573B98_0 = class;
TW00573B98_1 = class;
TV00573B98 = class;
TW00573B98_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00573B98_1;
end;
TW00573B98_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TV00573B98 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00573B98_0;
  procedure sub_00573B98(const A: AnsiString);
end;
implementation
procedure TV00573B98.sub_00573B98(const A: AnsiString);
begin
  if (F10.F8) = nil then Exit;
  (F10.F8).F10 := A;
end;
end.
