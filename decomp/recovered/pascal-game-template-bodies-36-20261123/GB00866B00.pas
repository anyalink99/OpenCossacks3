unit GB00866B00;
interface
type
TV00866B00 = class;
TW00866B00_1 = class;
TV00866B00 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00866B00_1;
  procedure dep_00866B1C;
  procedure sub_00866B00;
end;
TW00866B00_1 = class(TObject)

end;
implementation
procedure TV00866B00.dep_00866B1C;
begin end;
procedure TV00866B00.sub_00866B00;
begin
  dep_00866B1C;
  FC.Free;
  FC := nil;
end;
end.
