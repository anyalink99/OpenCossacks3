unit GB00594E2C;
interface
type
TW00594E2C_0 = class;
TV00594E2C = class;
TW00594E2C_0 = class(TObject)

end;
TP00594E2C = class(TObject) destructor Destroy; override; end;
TV00594E2C = class(TP00594E2C)
  Pad0: array[0..111] of Byte;
  F74: TW00594E2C_0;
  destructor Destroy; override;
end;
implementation
destructor TP00594E2C.Destroy;
begin end;
destructor TV00594E2C.Destroy;
begin
  F74.Destroy;
  inherited Destroy;
end;
end.
