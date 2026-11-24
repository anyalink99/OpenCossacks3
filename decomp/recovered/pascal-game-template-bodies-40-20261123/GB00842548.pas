unit GB00842548;
interface
type
TP00842548 = class(TObject) destructor Destroy; override; end;
TV00842548 = class(TP00842548) destructor Destroy; override; end;
implementation
destructor TP00842548.Destroy;
begin end;
destructor TV00842548.Destroy;
begin
  inherited Destroy;
end;
end.
