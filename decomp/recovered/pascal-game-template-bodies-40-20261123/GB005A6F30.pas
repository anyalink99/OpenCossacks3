unit GB005A6F30;
interface
type
TP005A6F30 = class(TObject) destructor Destroy; override; end;
TV005A6F30 = class(TP005A6F30) destructor Destroy; override; end;
implementation
destructor TP005A6F30.Destroy;
begin end;
destructor TV005A6F30.Destroy;
begin
  inherited Destroy;
end;
end.
