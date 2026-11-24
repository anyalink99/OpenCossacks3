unit GB005D7694;
interface
type
TP005D7694 = class(TObject) destructor Destroy; override; end;
TV005D7694 = class(TP005D7694) destructor Destroy; override; end;
implementation
destructor TP005D7694.Destroy;
begin end;
destructor TV005D7694.Destroy;
begin
  inherited Destroy;
end;
end.
