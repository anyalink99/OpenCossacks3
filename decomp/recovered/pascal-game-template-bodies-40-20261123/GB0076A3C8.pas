unit GB0076A3C8;
interface
type
TW0076A3C8_0 = class;
TV0076A3C8 = class;
TW0076A3C8_0 = class(TObject)

end;
TV0076A3C8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0076A3C8_0;
  destructor Destroy; override;
end;
implementation
destructor TV0076A3C8.Destroy;
begin
  F14.Free;
  inherited Destroy;
end;
end.
