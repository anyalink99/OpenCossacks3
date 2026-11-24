unit GB005DCAEC;
interface
type
TP005DCAEC = class(TObject) destructor Destroy; override; end;
TV005DCAEC = class(TP005DCAEC) destructor Destroy; override; end;
implementation
destructor TP005DCAEC.Destroy;
begin end;
destructor TV005DCAEC.Destroy;
begin
  inherited Destroy;
end;
end.
