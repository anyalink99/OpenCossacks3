unit GB005F6C8C;
interface
type
TP005F6C8C = class(TObject) destructor Destroy; override; end;
TV005F6C8C = class(TP005F6C8C) destructor Destroy; override; end;
implementation
destructor TP005F6C8C.Destroy;
begin end;
destructor TV005F6C8C.Destroy;
begin
  inherited Destroy;
end;
end.
