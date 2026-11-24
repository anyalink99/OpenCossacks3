unit GB005D8FA8;
interface
type
TW005D8FA8_0 = class;
TV005D8FA8 = class;
TW005D8FA8_0 = class(TObject)

end;
TP005D8FA8 = class(TObject) destructor Destroy; override; end;
TV005D8FA8 = class(TP005D8FA8)
  Pad0: array[0..43] of Byte;
  F30: TW005D8FA8_0;
  destructor Destroy; override;
end;
implementation
destructor TP005D8FA8.Destroy;
begin end;
destructor TV005D8FA8.Destroy;
begin
  F30.Free;
  inherited Destroy;
end;
end.
