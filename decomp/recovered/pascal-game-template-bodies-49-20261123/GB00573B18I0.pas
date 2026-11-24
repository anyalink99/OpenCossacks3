unit GB00573B18I0;
interface
type
TW00573B18_0 = class;
TW00573B18_1 = class;
TV00573B18 = class;
TW00573B18_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00573B18_1;
end;
TW00573B18_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TV00573B18 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00573B18_0;
  procedure sub_00573B18(var A: AnsiString);
end;
implementation
procedure TV00573B18.sub_00573B18(var A: AnsiString);
begin
  if (F10.F8) <> nil then begin
A := (F10.F8).F10;
end else begin
A := '';
end;
end;
end.
