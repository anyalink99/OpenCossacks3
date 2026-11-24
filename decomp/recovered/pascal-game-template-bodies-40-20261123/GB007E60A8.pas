unit GB007E60A8;
interface
type
TP007E60A8 = class(TObject) destructor Destroy; override; end;
TV007E60A8 = class(TP007E60A8) destructor Destroy; override; end;
implementation
destructor TP007E60A8.Destroy;
begin end;
destructor TV007E60A8.Destroy;
begin
  inherited Destroy;
end;
end.
