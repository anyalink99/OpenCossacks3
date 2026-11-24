unit GB00834B40;
interface
type
TP00834B40 = class(TObject) destructor Destroy; override; end;
TV00834B40 = class(TP00834B40) destructor Destroy; override; end;
implementation
destructor TP00834B40.Destroy;
begin end;
destructor TV00834B40.Destroy;
begin
  inherited Destroy;
end;
end.
