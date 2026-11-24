unit GB00841AA4;
interface
type
TP00841AA4 = class(TObject) destructor Destroy; override; end;
TV00841AA4 = class(TP00841AA4) destructor Destroy; override; end;
implementation
destructor TP00841AA4.Destroy;
begin end;
destructor TV00841AA4.Destroy;
begin
  inherited Destroy;
end;
end.
