unit GB00842EDC;
interface
type
TP00842EDC = class(TObject) destructor Destroy; override; end;
TV00842EDC = class(TP00842EDC) destructor Destroy; override; end;
implementation
destructor TP00842EDC.Destroy;
begin end;
destructor TV00842EDC.Destroy;
begin
  inherited Destroy;
end;
end.
