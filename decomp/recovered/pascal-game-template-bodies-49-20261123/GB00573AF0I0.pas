unit GB00573AF0I0;
interface
type
TW00573AF0_0 = class;
TW00573AF0_1 = class;
TV00573AF0 = class;
TW00573AF0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00573AF0_1;
end;
TW00573AF0_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
end;
TV00573AF0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00573AF0_0;
  procedure sub_00573AF0(var A: AnsiString);
end;
implementation
procedure TV00573AF0.sub_00573AF0(var A: AnsiString);
begin
  if (F10.F8) <> nil then begin
A := (F10.F8).F14;
end else begin
A := '';
end;
end;
end.
