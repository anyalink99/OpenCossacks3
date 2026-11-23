unit GB005A9084;
interface
type
TP005A9084 = class(TObject) destructor Destroy; override; end;
TV005A9084 = class(TP005A9084)   destructor Destroy; override; end;
implementation
destructor TP005A9084.Destroy;
begin end;
destructor TV005A9084.Destroy;
begin inherited Destroy; end;
end.
