unit GB00618D90;
interface
type
TV00618D90 = class;
TP00618D90 = class(TObject) destructor Destroy; override; end;
TV00618D90 = class(TP00618D90)
  procedure dep_00618C00;
  destructor Destroy; override;
end;
implementation
procedure TV00618D90.dep_00618C00;
begin end;
destructor TP00618D90.Destroy;
begin end;
destructor TV00618D90.Destroy;
begin
  dep_00618C00;
  inherited Destroy;
end;
end.
