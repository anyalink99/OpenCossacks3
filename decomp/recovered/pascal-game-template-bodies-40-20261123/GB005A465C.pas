unit GB005A465C;
interface
type
TP005A465C = class(TObject) destructor Destroy; override; end;
TV005A465C = class(TP005A465C) destructor Destroy; override; end;
implementation
destructor TP005A465C.Destroy;
begin end;
destructor TV005A465C.Destroy;
begin
  inherited Destroy;
end;
end.
