unit GB005D6F50;
interface
type
TP005D6F50 = class(TObject) destructor Destroy; override; end;
TV005D6F50 = class(TP005D6F50) destructor Destroy; override; end;
implementation
destructor TP005D6F50.Destroy;
begin end;
destructor TV005D6F50.Destroy;
begin
  inherited Destroy;
end;
end.
