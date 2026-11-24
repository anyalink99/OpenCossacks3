unit GB00871634;
interface
type
TP00871634 = class(TObject) destructor Destroy; override; end;
TV00871634 = class(TP00871634) destructor Destroy; override; end;
implementation
destructor TP00871634.Destroy;
begin end;
destructor TV00871634.Destroy;
begin
  inherited Destroy;
end;
end.
