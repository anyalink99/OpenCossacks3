unit GB00834F40;
interface
type
TP00834F40 = class(TObject) destructor Destroy; override; end;
TV00834F40 = class(TP00834F40) destructor Destroy; override; end;
implementation
destructor TP00834F40.Destroy;
begin end;
destructor TV00834F40.Destroy;
begin
  inherited Destroy;
end;
end.
