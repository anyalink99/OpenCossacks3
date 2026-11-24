unit GB008492DC;
interface
type
TP008492DC = class(TObject) destructor Destroy; override; end;
TV008492DC = class(TP008492DC) destructor Destroy; override; end;
implementation
destructor TP008492DC.Destroy;
begin end;
destructor TV008492DC.Destroy;
begin
  inherited Destroy;
end;
end.
