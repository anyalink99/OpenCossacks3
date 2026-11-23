unit GB00866CC0;
interface
type
TV00866CC0 = class;
TW00866CC0_1 = class;
TV00866CC0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00866CC0_1;
  procedure dep_00866CDC;
  procedure sub_00866CC0;
end;
TW00866CC0_1 = class(TObject)

end;
implementation
procedure TV00866CC0.dep_00866CDC;
begin end;
procedure TV00866CC0.sub_00866CC0;
begin
  dep_00866CDC;
  F8.Free;
  F8 := nil;
end;
end.
