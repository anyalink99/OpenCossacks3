unit GB0062745C;
interface
type
TP0062745C = class(TObject) destructor Destroy; override; end;
TV0062745C = class(TP0062745C) destructor Destroy; override; end;
implementation
destructor TP0062745C.Destroy;
begin end;
destructor TV0062745C.Destroy;
begin
  inherited Destroy;
end;
end.
