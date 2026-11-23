unit GB004F00B0;
interface
type
TV004F00B0 = class;
TW004F00B0_1 = class;
TV004F00B0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004F00B0_1;
  procedure sub_004F00B0;
end;
TW004F00B0_1 = class(TObject)
  procedure dep_004EF438;
end;
implementation
procedure TW004F00B0_1.dep_004EF438;
begin end;
procedure TV004F00B0.sub_004F00B0;
begin
  if Pointer(Self) = nil then Exit;
  F18.dep_004EF438;
end;
end.
