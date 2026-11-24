unit GB005BC6D4;
interface
type
TV005BC6D4 = class;
TP005BC6D4 = class(TObject) destructor Destroy; override; end;
TV005BC6D4 = class(TP005BC6D4)
  procedure dep_005BC81C;
  destructor Destroy; override;
end;
implementation
procedure TV005BC6D4.dep_005BC81C;
begin end;
destructor TP005BC6D4.Destroy;
begin end;
destructor TV005BC6D4.Destroy;
begin
  dep_005BC81C;
  inherited Destroy;
end;
end.
