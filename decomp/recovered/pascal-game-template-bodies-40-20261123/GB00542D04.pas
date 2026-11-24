unit GB00542D04;
interface
type
TP00542D04 = class(TObject) destructor Destroy; override; end;
TV00542D04 = class(TP00542D04) destructor Destroy; override; end;
implementation
destructor TP00542D04.Destroy;
begin end;
destructor TV00542D04.Destroy;
begin
  inherited Destroy;
end;
end.
