unit GB005110E8;
interface
type
TP005110E8 = class(TObject) destructor Destroy; override; end;
TV005110E8 = class(TP005110E8) destructor Destroy; override; end;
implementation
destructor TP005110E8.Destroy;
begin end;
destructor TV005110E8.Destroy;
begin
  inherited Destroy;
end;
end.
