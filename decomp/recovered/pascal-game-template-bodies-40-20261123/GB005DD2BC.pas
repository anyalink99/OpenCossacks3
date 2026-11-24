unit GB005DD2BC;
interface
type
TP005DD2BC = class(TObject) destructor Destroy; override; end;
TV005DD2BC = class(TP005DD2BC) destructor Destroy; override; end;
implementation
destructor TP005DD2BC.Destroy;
begin end;
destructor TV005DD2BC.Destroy;
begin
  inherited Destroy;
end;
end.
