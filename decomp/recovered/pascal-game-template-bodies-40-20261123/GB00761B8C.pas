unit GB00761B8C;
interface
type
TP00761B8C = class(TObject) destructor Destroy; override; end;
TV00761B8C = class(TP00761B8C) destructor Destroy; override; end;
implementation
destructor TP00761B8C.Destroy;
begin end;
destructor TV00761B8C.Destroy;
begin
  inherited Destroy;
end;
end.
