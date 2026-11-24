unit GB0076A9E0;
interface
type
TW0076A9E0_0 = class;
TV0076A9E0 = class;
TW0076A9E0_0 = class(TObject)

end;
TV0076A9E0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0076A9E0_0;
  destructor Destroy; override;
end;
implementation
destructor TV0076A9E0.Destroy;
begin
  F14.Free;
  inherited Destroy;
end;
end.
