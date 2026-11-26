unit GB0089CB84;
interface
type
TOw = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TObject;
end;
TOSWPakFileStream = class(TObject)
  F4: TOw;
  Pad0: array[0..$20-9] of Byte;
  F20: TObject;
  F24: Integer;
  F28: TObject;
  destructor Destroy; override;
end;
implementation
destructor TOSWPakFileStream.Destroy;
begin
  if F4.F30 = Self then F4.F30 := nil;
  if F20 <> F28 then F28.Free;
  inherited Destroy;
end;
end.