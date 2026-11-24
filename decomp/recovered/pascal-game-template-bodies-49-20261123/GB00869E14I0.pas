unit GB00869E14I0;
interface
type
TV00869E14 = class;
TW00869E14_1 = class;
TV00869E14 = class(TObject)
  Pad0: array[0..383] of Byte;
  F184: TW00869E14_1;
  procedure sub_00869E14(var A: AnsiString);
end;
TW00869E14_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
implementation
procedure TV00869E14.sub_00869E14(var A: AnsiString);
begin
  if (F184) = nil then begin
A := '';
end else begin
A := (F184).F10;
end;
end;
end.
