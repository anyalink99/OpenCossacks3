unit GB005BE17C;
interface
type
TV005BE17C = class;
TP005BE17C = class(TObject) destructor Destroy; override; end;
TV005BE17C = class(TP005BE17C)
  procedure dep_005D00CC;
  destructor Destroy; override;
end;
implementation
procedure TV005BE17C.dep_005D00CC;
begin end;
destructor TP005BE17C.Destroy;
begin end;
destructor TV005BE17C.Destroy;
begin
  dep_005D00CC;
  inherited Destroy;
end;
end.
