unit GB007C00C8;
interface
type
TP007C00C8 = class(TObject) destructor Destroy; override; end;
TV007C00C8 = class(TP007C00C8) destructor Destroy; override; end;
implementation
destructor TP007C00C8.Destroy;
begin end;
destructor TV007C00C8.Destroy;
begin
  inherited Destroy;
end;
end.
