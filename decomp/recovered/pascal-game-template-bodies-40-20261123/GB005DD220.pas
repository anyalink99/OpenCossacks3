unit GB005DD220;
interface
type
TP005DD220 = class(TObject) destructor Destroy; override; end;
TV005DD220 = class(TP005DD220) destructor Destroy; override; end;
implementation
destructor TP005DD220.Destroy;
begin end;
destructor TV005DD220.Destroy;
begin
  inherited Destroy;
end;
end.
