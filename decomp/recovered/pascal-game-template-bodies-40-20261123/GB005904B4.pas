unit GB005904B4;
interface
type
TP005904B4 = class(TObject) destructor Destroy; override; end;
TV005904B4 = class(TP005904B4) destructor Destroy; override; end;
implementation
destructor TP005904B4.Destroy;
begin end;
destructor TV005904B4.Destroy;
begin
  inherited Destroy;
end;
end.
