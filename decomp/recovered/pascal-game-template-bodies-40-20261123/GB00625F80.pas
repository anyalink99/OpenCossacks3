unit GB00625F80;
interface
type
TP00625F80 = class(TObject) destructor Destroy; override; end;
TV00625F80 = class(TP00625F80) destructor Destroy; override; end;
implementation
destructor TP00625F80.Destroy;
begin end;
destructor TV00625F80.Destroy;
begin
  inherited Destroy;
end;
end.
