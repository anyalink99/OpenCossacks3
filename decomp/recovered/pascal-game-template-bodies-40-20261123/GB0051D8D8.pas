unit GB0051D8D8;
interface
type
TP0051D8D8 = class(TObject) destructor Destroy; override; end;
TV0051D8D8 = class(TP0051D8D8) destructor Destroy; override; end;
implementation
destructor TP0051D8D8.Destroy;
begin end;
destructor TV0051D8D8.Destroy;
begin
  inherited Destroy;
end;
end.
