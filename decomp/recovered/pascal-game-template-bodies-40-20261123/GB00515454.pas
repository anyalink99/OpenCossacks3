unit GB00515454;
interface
type
TP00515454 = class(TObject) destructor Destroy; override; end;
TV00515454 = class(TP00515454) destructor Destroy; override; end;
implementation
destructor TP00515454.Destroy;
begin end;
destructor TV00515454.Destroy;
begin
  inherited Destroy;
end;
end.
