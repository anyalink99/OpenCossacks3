unit GB00614540;
interface
type
TW00614540_0 = class;
TV00614540 = class;
TW00614540_2 = class;
TW00614540_0 = class(TObject)

end;
TV00614540 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00614540_0;
  F18: TW00614540_2;
  destructor Destroy; override;
end;
TW00614540_2 = class(TObject)

end;
implementation
destructor TV00614540.Destroy;
begin
  F14.Free;
  F18.Free;
  inherited Destroy;
end;
end.
