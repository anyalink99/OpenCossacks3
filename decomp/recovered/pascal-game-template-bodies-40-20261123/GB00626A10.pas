unit GB00626A10;
interface
type
TP00626A10 = class(TObject) destructor Destroy; override; end;
TV00626A10 = class(TP00626A10) destructor Destroy; override; end;
implementation
destructor TP00626A10.Destroy;
begin end;
destructor TV00626A10.Destroy;
begin
  inherited Destroy;
end;
end.
