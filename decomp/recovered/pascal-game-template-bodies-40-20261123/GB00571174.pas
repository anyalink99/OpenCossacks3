unit GB00571174;
interface
type
TP00571174 = class(TObject) destructor Destroy; override; end;
TV00571174 = class(TP00571174) destructor Destroy; override; end;
implementation
destructor TP00571174.Destroy;
begin end;
destructor TV00571174.Destroy;
begin
  inherited Destroy;
end;
end.
