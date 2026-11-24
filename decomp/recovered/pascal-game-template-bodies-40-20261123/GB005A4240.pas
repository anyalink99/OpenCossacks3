unit GB005A4240;
interface
type
TW005A4240_0 = class;
TV005A4240 = class;
TW005A4240_0 = class(TObject)

end;
TP005A4240 = class(TObject) destructor Destroy; override; end;
TV005A4240 = class(TP005A4240)
  Pad0: array[0..7] of Byte;
  FC: TW005A4240_0;
  destructor Destroy; override;
end;
implementation
destructor TP005A4240.Destroy;
begin end;
destructor TV005A4240.Destroy;
begin
  FC.Free;
  inherited Destroy;
end;
end.
