unit GB00779318;
interface
type
TV00779318 = class;
TP00779318 = class(TObject) destructor Destroy; override; end;
TV00779318 = class(TP00779318)
  procedure dep_00778FCC;
  destructor Destroy; override;
end;
implementation
procedure TV00779318.dep_00778FCC;
begin end;
destructor TP00779318.Destroy;
begin end;
destructor TV00779318.Destroy;
begin
  dep_00778FCC;
  inherited Destroy;
end;
end.
