unit GB00749FD8;
interface
type
TW00749FD8_0 = class;
TV00749FD8 = class;
TW00749FD8_0 = class(TObject)

end;
TP00749FD8 = class(TObject) destructor Destroy; override; end;
TV00749FD8 = class(TP00749FD8)
  Pad0: array[0..23] of Byte;
  F1C: TW00749FD8_0;
  destructor Destroy; override;
end;
implementation
destructor TP00749FD8.Destroy;
begin end;
destructor TV00749FD8.Destroy;
begin
  F1C.Destroy;
  inherited Destroy;
end;
end.
