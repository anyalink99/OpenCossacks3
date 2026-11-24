unit GB005A6874;
interface
type
TW005A6874_0 = class;
TV005A6874 = class;
TW005A6874_0 = class(TObject)

end;
TP005A6874 = class(TObject) destructor Destroy; override; end;
TV005A6874 = class(TP005A6874)
  Pad0: array[0..27] of Byte;
  F20: TW005A6874_0;
  destructor Destroy; override;
end;
implementation
destructor TP005A6874.Destroy;
begin end;
destructor TV005A6874.Destroy;
begin
  F20.Free;
  F20 := nil;
  inherited Destroy;
end;
end.
