unit GB0050BF2C;
interface
type
TP0050BF2C = class(TObject) destructor Destroy; override; end;
TV0050BF2C = class(TP0050BF2C) destructor Destroy; override; end;
implementation
destructor TP0050BF2C.Destroy;
begin end;
destructor TV0050BF2C.Destroy;
begin
  inherited Destroy;
end;
end.
