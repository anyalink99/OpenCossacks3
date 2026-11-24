unit GB008401F8;
interface
type
TP008401F8 = class(TObject) destructor Destroy; override; end;
TV008401F8 = class(TP008401F8) destructor Destroy; override; end;
implementation
destructor TP008401F8.Destroy;
begin end;
destructor TV008401F8.Destroy;
begin
  inherited Destroy;
end;
end.
