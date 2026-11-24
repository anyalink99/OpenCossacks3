unit GB00615440;
interface
type
TV00615440 = class;
TP00615440 = class(TObject) destructor Destroy; override; end;
TV00615440 = class(TP00615440)
  procedure dep_006152A4;
  destructor Destroy; override;
end;
implementation
procedure TV00615440.dep_006152A4;
begin end;
destructor TP00615440.Destroy;
begin end;
destructor TV00615440.Destroy;
begin
  dep_006152A4;
  inherited Destroy;
end;
end.
