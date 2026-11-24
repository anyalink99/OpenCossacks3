unit GB00577EFC;
interface
type
TP00577EFC = class(TObject) destructor Destroy; override; end;
TV00577EFC = class(TP00577EFC) destructor Destroy; override; end;
implementation
destructor TP00577EFC.Destroy;
begin end;
destructor TV00577EFC.Destroy;
begin
  inherited Destroy;
end;
end.
