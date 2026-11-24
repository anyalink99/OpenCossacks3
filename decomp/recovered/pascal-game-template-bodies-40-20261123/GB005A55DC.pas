unit GB005A55DC;
interface
type
TP005A55DC = class(TObject) destructor Destroy; override; end;
TV005A55DC = class(TP005A55DC) destructor Destroy; override; end;
implementation
destructor TP005A55DC.Destroy;
begin end;
destructor TV005A55DC.Destroy;
begin
  inherited Destroy;
end;
end.
