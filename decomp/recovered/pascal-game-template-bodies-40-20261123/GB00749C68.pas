unit GB00749C68;
interface
type
TP00749C68 = class(TObject) destructor Destroy; override; end;
TV00749C68 = class(TP00749C68) destructor Destroy; override; end;
implementation
destructor TP00749C68.Destroy;
begin end;
destructor TV00749C68.Destroy;
begin
  inherited Destroy;
end;
end.
