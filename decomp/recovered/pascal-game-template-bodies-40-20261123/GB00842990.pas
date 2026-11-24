unit GB00842990;
interface
type
TP00842990 = class(TObject) destructor Destroy; override; end;
TV00842990 = class(TP00842990) destructor Destroy; override; end;
implementation
destructor TP00842990.Destroy;
begin end;
destructor TV00842990.Destroy;
begin
  inherited Destroy;
end;
end.
