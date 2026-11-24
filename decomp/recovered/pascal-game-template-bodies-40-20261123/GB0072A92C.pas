unit GB0072A92C;
interface
type
TP0072A92C = class(TObject) destructor Destroy; override; end;
TV0072A92C = class(TP0072A92C) destructor Destroy; override; end;
implementation
destructor TP0072A92C.Destroy;
begin end;
destructor TV0072A92C.Destroy;
begin
  inherited Destroy;
end;
end.
