unit GB00529124;
interface
type
TP00529124 = class(TObject) destructor Destroy; override; end;
TV00529124 = class(TP00529124)  destructor Destroy; override; end;
implementation
destructor TP00529124.Destroy;
begin end;
destructor TV00529124.Destroy;
begin  inherited Destroy; end;
end.
