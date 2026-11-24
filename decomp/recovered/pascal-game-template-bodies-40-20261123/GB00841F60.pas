unit GB00841F60;
interface
type
TP00841F60 = class(TObject) destructor Destroy; override; end;
TV00841F60 = class(TP00841F60) destructor Destroy; override; end;
implementation
destructor TP00841F60.Destroy;
begin end;
destructor TV00841F60.Destroy;
begin
  inherited Destroy;
end;
end.
