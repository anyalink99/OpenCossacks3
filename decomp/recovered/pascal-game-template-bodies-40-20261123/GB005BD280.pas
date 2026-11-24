unit GB005BD280;
interface
type
TV005BD280 = class;
TP005BD280 = class(TObject) destructor Destroy; override; end;
TV005BD280 = class(TP005BD280)
  procedure dep_005BD688;
  destructor Destroy; override;
end;
implementation
procedure TV005BD280.dep_005BD688;
begin end;
destructor TP005BD280.Destroy;
begin end;
destructor TV005BD280.Destroy;
begin
  dep_005BD688;
  inherited Destroy;
end;
end.
