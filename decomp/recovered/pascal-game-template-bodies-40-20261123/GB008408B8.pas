unit GB008408B8;
interface
type
TP008408B8 = class(TObject) destructor Destroy; override; end;
TV008408B8 = class(TP008408B8) destructor Destroy; override; end;
implementation
destructor TP008408B8.Destroy;
begin end;
destructor TV008408B8.Destroy;
begin
  inherited Destroy;
end;
end.
