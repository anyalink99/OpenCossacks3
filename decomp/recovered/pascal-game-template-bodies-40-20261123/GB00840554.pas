unit GB00840554;
interface
type
TP00840554 = class(TObject) destructor Destroy; override; end;
TV00840554 = class(TP00840554) destructor Destroy; override; end;
implementation
destructor TP00840554.Destroy;
begin end;
destructor TV00840554.Destroy;
begin
  inherited Destroy;
end;
end.
