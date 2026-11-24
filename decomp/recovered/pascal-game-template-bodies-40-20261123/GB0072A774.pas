unit GB0072A774;
interface
type
TP0072A774 = class(TObject) destructor Destroy; override; end;
TV0072A774 = class(TP0072A774) destructor Destroy; override; end;
implementation
destructor TP0072A774.Destroy;
begin end;
destructor TV0072A774.Destroy;
begin
  inherited Destroy;
end;
end.
