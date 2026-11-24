unit GB00541E34;
interface
type
TP00541E34 = class(TObject) destructor Destroy; override; end;
TV00541E34 = class(TP00541E34) destructor Destroy; override; end;
implementation
destructor TP00541E34.Destroy;
begin end;
destructor TV00541E34.Destroy;
begin
  inherited Destroy;
end;
end.
