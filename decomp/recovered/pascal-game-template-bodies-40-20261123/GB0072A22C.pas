unit GB0072A22C;
interface
type
TP0072A22C = class(TObject) destructor Destroy; override; end;
TV0072A22C = class(TP0072A22C) destructor Destroy; override; end;
implementation
destructor TP0072A22C.Destroy;
begin end;
destructor TV0072A22C.Destroy;
begin
  inherited Destroy;
end;
end.
