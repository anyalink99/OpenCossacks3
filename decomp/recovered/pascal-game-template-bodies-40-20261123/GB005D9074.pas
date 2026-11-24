unit GB005D9074;
interface
type
TP005D9074 = class(TObject) destructor Destroy; override; end;
TV005D9074 = class(TP005D9074) destructor Destroy; override; end;
implementation
destructor TP005D9074.Destroy;
begin end;
destructor TV005D9074.Destroy;
begin
  inherited Destroy;
end;
end.
