unit GB0076A23C;
interface
type
TW0076A23C_0 = class;
TV0076A23C = class;
TW0076A23C_0 = class(TObject)

end;
TV0076A23C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0076A23C_0;
  destructor Destroy; override;
end;
implementation
destructor TV0076A23C.Destroy;
begin
  F14.Free;
  inherited Destroy;
end;
end.
