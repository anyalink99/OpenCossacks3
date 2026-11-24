unit GB00807DBC;
interface
type
TP00807DBC = class(TObject) destructor Destroy; override; end;
TV00807DBC = class(TP00807DBC) destructor Destroy; override; end;
implementation
destructor TP00807DBC.Destroy;
begin end;
destructor TV00807DBC.Destroy;
begin
  inherited Destroy;
end;
end.
