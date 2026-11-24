unit GB00604854;
interface
type
TP00604854 = class(TObject) destructor Destroy; override; end;
TV00604854 = class(TP00604854) destructor Destroy; override; end;
implementation
destructor TP00604854.Destroy;
begin end;
destructor TV00604854.Destroy;
begin
  inherited Destroy;
end;
end.
