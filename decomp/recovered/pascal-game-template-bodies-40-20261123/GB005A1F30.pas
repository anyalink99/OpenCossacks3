unit GB005A1F30;
interface
type
TW005A1F30_0 = class;
TV005A1F30 = class;
TW005A1F30_0 = class(TObject)

end;
TP005A1F30 = class(TObject) destructor Destroy; override; end;
TV005A1F30 = class(TP005A1F30)
  Pad0: array[0..19] of Byte;
  F18: TW005A1F30_0;
  destructor Destroy; override;
end;
implementation
destructor TP005A1F30.Destroy;
begin end;
destructor TV005A1F30.Destroy;
begin
  F18.Free;
  inherited Destroy;
end;
end.
