unit GB004F2644;
interface
type
TP004F2644 = class(TObject) destructor Destroy; override; end;
TV004F2644 = class(TP004F2644) destructor Destroy; override; end;
implementation
destructor TP004F2644.Destroy;
begin end;
destructor TV004F2644.Destroy;
begin
  inherited Destroy;
end;
end.
