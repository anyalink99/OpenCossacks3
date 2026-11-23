unit GB00562C8C;
interface
type
TV00562C8C = class;
TW00562C8C_1 = class;
TV00562C8C = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW00562C8C_1;
  procedure dep_00565624;
  procedure sub_00562C8C;
end;
TW00562C8C_1 = class(TObject)

end;
implementation
procedure TV00562C8C.dep_00565624;
begin end;
procedure TV00562C8C.sub_00562C8C;
begin
  if F158 = nil then Exit;
  dep_00565624;
  F158.Destroy;
  F158 := nil;
end;
end.
