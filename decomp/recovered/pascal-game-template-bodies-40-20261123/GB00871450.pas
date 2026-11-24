unit GB00871450;
interface
type
TW00871450_0 = class;
TV00871450 = class;
TW00871450_0 = class(TObject)

end;
TP00871450 = class(TObject) destructor Destroy; override; end;
TV00871450 = class(TP00871450)
  Pad0: array[0..15] of Byte;
  F14: TW00871450_0;
  destructor Destroy; override;
end;
implementation
destructor TP00871450.Destroy;
begin end;
destructor TV00871450.Destroy;
begin
  F14.Destroy;
  F14 := nil;
  inherited Destroy;
end;
end.
