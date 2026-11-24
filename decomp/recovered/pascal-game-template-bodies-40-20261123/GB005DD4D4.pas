unit GB005DD4D4;
interface
type
TP005DD4D4 = class(TObject) destructor Destroy; override; end;
TV005DD4D4 = class(TP005DD4D4) destructor Destroy; override; end;
implementation
destructor TP005DD4D4.Destroy;
begin end;
destructor TV005DD4D4.Destroy;
begin
  inherited Destroy;
end;
end.
