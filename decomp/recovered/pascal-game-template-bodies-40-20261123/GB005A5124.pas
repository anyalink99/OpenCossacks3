unit GB005A5124;
interface
type
TW005A5124_0 = class;
TV005A5124 = class;
TW005A5124_0 = class(TObject)

end;
TP005A5124 = class(TObject) destructor Destroy; override; end;
TV005A5124 = class(TP005A5124)
  Pad0: array[0..39] of Byte;
  F2C: TW005A5124_0;
  destructor Destroy; override;
end;
implementation
destructor TP005A5124.Destroy;
begin end;
destructor TV005A5124.Destroy;
begin
  F2C.Free;
  inherited Destroy;
end;
end.
