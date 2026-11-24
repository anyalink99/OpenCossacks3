unit GB00884860;
interface
type
TV00884860 = class;
TP00884860 = class(TObject) destructor Destroy; override; end;
TV00884860 = class(TP00884860)
  procedure dep_00884BD0(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV00884860.dep_00884BD0(P0: Integer);
begin end;
destructor TP00884860.Destroy;
begin end;
destructor TV00884860.Destroy;
begin
  dep_00884BD0(0);
  inherited Destroy;
end;
end.
