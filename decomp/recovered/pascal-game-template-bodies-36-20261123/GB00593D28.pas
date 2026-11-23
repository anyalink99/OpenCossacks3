unit GB00593D28;
interface
type
TV00593D28 = class;
TW00593D28_1 = class;
TV00593D28 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW00593D28_1;
  procedure sub_00593D28;
end;
TW00593D28_1 = class(TObject)

end;
implementation
procedure TV00593D28.sub_00593D28;
begin
  if F28 = nil then Exit;
  F28.Free;
  F28 := nil;
end;
end.
