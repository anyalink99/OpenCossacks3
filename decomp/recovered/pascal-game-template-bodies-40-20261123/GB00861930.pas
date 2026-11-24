unit GB00861930;
interface
type
TP00861930 = class(TObject) destructor Destroy; override; end;
TV00861930 = class(TP00861930) destructor Destroy; override; end;
implementation
destructor TP00861930.Destroy;
begin end;
destructor TV00861930.Destroy;
begin
  inherited Destroy;
end;
end.
