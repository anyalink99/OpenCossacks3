unit GB0080237C;
interface
type
TP0080237C = class(TObject) destructor Destroy; override; end;
TV0080237C = class(TP0080237C) destructor Destroy; override; end;
implementation
destructor TP0080237C.Destroy;
begin end;
destructor TV0080237C.Destroy;
begin
  inherited Destroy;
end;
end.
