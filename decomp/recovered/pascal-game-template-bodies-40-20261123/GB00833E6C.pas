unit GB00833E6C;
interface
type
TP00833E6C = class(TObject) destructor Destroy; override; end;
TV00833E6C = class(TP00833E6C) destructor Destroy; override; end;
implementation
destructor TP00833E6C.Destroy;
begin end;
destructor TV00833E6C.Destroy;
begin
  inherited Destroy;
end;
end.
