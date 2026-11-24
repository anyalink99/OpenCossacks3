unit GB005E03A0;
interface
type
TP005E03A0 = class(TObject) destructor Destroy; override; end;
TV005E03A0 = class(TP005E03A0) destructor Destroy; override; end;
implementation
destructor TP005E03A0.Destroy;
begin end;
destructor TV005E03A0.Destroy;
begin
  inherited Destroy;
end;
end.
