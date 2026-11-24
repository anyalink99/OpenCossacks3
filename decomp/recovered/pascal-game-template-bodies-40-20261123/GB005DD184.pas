unit GB005DD184;
interface
type
TP005DD184 = class(TObject) destructor Destroy; override; end;
TV005DD184 = class(TP005DD184) destructor Destroy; override; end;
implementation
destructor TP005DD184.Destroy;
begin end;
destructor TV005DD184.Destroy;
begin
  inherited Destroy;
end;
end.
