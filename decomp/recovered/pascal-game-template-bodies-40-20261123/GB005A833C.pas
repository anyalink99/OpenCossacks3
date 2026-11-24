unit GB005A833C;
interface
type
TP005A833C = class(TObject) destructor Destroy; override; end;
TV005A833C = class(TP005A833C) destructor Destroy; override; end;
implementation
destructor TP005A833C.Destroy;
begin end;
destructor TV005A833C.Destroy;
begin
  inherited Destroy;
end;
end.
