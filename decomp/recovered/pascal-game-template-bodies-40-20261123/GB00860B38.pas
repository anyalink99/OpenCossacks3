unit GB00860B38;
interface
type
TP00860B38 = class(TObject) destructor Destroy; override; end;
TV00860B38 = class(TP00860B38) destructor Destroy; override; end;
implementation
destructor TP00860B38.Destroy;
begin end;
destructor TV00860B38.Destroy;
begin
  inherited Destroy;
end;
end.
