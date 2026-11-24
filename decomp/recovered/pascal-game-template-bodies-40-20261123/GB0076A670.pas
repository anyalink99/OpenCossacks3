unit GB0076A670;
interface
type
TW0076A670_0 = class;
TV0076A670 = class;
TW0076A670_0 = class(TObject)

end;
TV0076A670 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0076A670_0;
  destructor Destroy; override;
end;
implementation
destructor TV0076A670.Destroy;
begin
  F14.Free;
  inherited Destroy;
end;
end.
