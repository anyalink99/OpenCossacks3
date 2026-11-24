unit GB00729300;
interface
type
TP00729300 = class(TObject) destructor Destroy; override; end;
TV00729300 = class(TP00729300) destructor Destroy; override; end;
implementation
destructor TP00729300.Destroy;
begin end;
destructor TV00729300.Destroy;
begin
  inherited Destroy;
end;
end.
