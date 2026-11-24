unit GB005209F8;
interface
type
TP005209F8 = class(TObject) destructor Destroy; override; end;
TV005209F8 = class(TP005209F8) destructor Destroy; override; end;
implementation
destructor TP005209F8.Destroy;
begin end;
destructor TV005209F8.Destroy;
begin
  inherited Destroy;
end;
end.
