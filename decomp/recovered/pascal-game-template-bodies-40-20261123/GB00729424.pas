unit GB00729424;
interface
type
TV00729424 = class;
TP00729424 = class(TObject) destructor Destroy; override; end;
TV00729424 = class(TP00729424)
  procedure dep_00425D38;
  destructor Destroy; override;
end;
implementation
procedure TV00729424.dep_00425D38;
begin end;
destructor TP00729424.Destroy;
begin end;
destructor TV00729424.Destroy;
begin
  dep_00425D38;
  inherited Destroy;
end;
end.
