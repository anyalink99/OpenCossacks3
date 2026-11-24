unit GB0072A53C;
interface
type
TP0072A53C = class(TObject) destructor Destroy; override; end;
TV0072A53C = class(TP0072A53C) destructor Destroy; override; end;
implementation
destructor TP0072A53C.Destroy;
begin end;
destructor TV0072A53C.Destroy;
begin
  inherited Destroy;
end;
end.
