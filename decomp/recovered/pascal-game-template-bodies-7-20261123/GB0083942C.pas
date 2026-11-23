unit GB0083942C;
interface
type
TP0083942C = class(TObject) destructor Destroy; override; end;
TV0083942C = class(TP0083942C)  destructor Destroy; override; end;
implementation
destructor TP0083942C.Destroy;
begin end;
destructor TV0083942C.Destroy;
begin  inherited Destroy; end;
end.
