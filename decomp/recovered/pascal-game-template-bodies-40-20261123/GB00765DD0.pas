unit GB00765DD0;
interface
type
TP00765DD0 = class(TObject) destructor Destroy; override; end;
TV00765DD0 = class(TP00765DD0) destructor Destroy; override; end;
implementation
destructor TP00765DD0.Destroy;
begin end;
destructor TV00765DD0.Destroy;
begin
  inherited Destroy;
end;
end.
