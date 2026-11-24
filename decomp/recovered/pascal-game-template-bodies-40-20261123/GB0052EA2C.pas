unit GB0052EA2C;
interface
type
TP0052EA2C = class(TObject) destructor Destroy; override; end;
TV0052EA2C = class(TP0052EA2C) destructor Destroy; override; end;
implementation
destructor TP0052EA2C.Destroy;
begin end;
destructor TV0052EA2C.Destroy;
begin
  inherited Destroy;
end;
end.
