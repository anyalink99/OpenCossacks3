unit GB0062312C;
interface
type
TP0062312C = class(TObject) destructor Destroy; override; end;
TV0062312C = class(TP0062312C) destructor Destroy; override; end;
implementation
destructor TP0062312C.Destroy;
begin end;
destructor TV0062312C.Destroy;
begin
  inherited Destroy;
end;
end.
