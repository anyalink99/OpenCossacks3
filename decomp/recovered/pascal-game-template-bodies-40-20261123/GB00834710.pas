unit GB00834710;
interface
type
TP00834710 = class(TObject) destructor Destroy; override; end;
TV00834710 = class(TP00834710) destructor Destroy; override; end;
implementation
destructor TP00834710.Destroy;
begin end;
destructor TV00834710.Destroy;
begin
  inherited Destroy;
end;
end.
