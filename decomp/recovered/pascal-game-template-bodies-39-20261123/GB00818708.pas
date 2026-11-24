unit GB00818708;
interface
type
TV00818708 = class;
TW00818708_1 = class;
TW00818708_2 = class;
TV00818708 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW00818708_2;
  Pad1: array[0..211] of Byte;
  F180: Byte;
  function sub_00818708: Boolean;
end;
TW00818708_1 = class(TObject)
  Pad0: array[0..128] of Byte;
  F85: Byte;
end;
TW00818708_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00818708_1;
end;
implementation
function TV00818708.sub_00818708: Boolean;
begin
  if (F180 = 0) or (FA8.F18.F85 <> 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
