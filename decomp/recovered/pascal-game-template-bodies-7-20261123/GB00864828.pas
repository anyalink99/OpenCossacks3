unit GB00864828;
interface
type
TP00864828 = class(TObject) destructor Destroy; override; end;
TV00864828 = class(TP00864828)  destructor Destroy; override; end;
implementation
destructor TP00864828.Destroy;
begin end;
destructor TV00864828.Destroy;
begin  inherited Destroy; end;
end.
