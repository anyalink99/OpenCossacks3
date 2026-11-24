unit GB00520724;
interface
type
TP00520724 = class(TObject) destructor Destroy; override; end;
TV00520724 = class(TP00520724) destructor Destroy; override; end;
implementation
destructor TP00520724.Destroy;
begin end;
destructor TV00520724.Destroy;
begin
  inherited Destroy;
end;
end.
