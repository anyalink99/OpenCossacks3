unit GB00621770;
interface
type
TP00621770 = class(TObject) destructor Destroy; override; end;
TV00621770 = class(TP00621770) destructor Destroy; override; end;
implementation
destructor TP00621770.Destroy;
begin end;
destructor TV00621770.Destroy;
begin
  inherited Destroy;
end;
end.
