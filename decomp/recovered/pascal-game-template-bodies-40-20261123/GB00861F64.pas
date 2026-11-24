unit GB00861F64;
interface
type
TP00861F64 = class(TObject) destructor Destroy; override; end;
TV00861F64 = class(TP00861F64) destructor Destroy; override; end;
implementation
destructor TP00861F64.Destroy;
begin end;
destructor TV00861F64.Destroy;
begin
  inherited Destroy;
end;
end.
