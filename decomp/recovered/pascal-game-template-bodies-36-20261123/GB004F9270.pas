unit GB004F9270;
interface
type
TV004F9270 = class;
TW004F9270_1 = class;
TV004F9270 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW004F9270_1;
  F44: Byte;
  procedure sub_004F9270;
end;
TW004F9270_1 = class(TObject)
  procedure dep_0050919C;
end;
implementation
procedure TW004F9270_1.dep_0050919C;
begin end;
procedure TV004F9270.sub_004F9270;
begin
  if F44 <> 2 then Exit;
  F40.dep_0050919C;
end;
end.
