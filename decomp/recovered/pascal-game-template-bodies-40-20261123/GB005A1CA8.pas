unit GB005A1CA8;
interface
type
TP005A1CA8 = class(TObject) destructor Destroy; override; end;
TV005A1CA8 = class(TP005A1CA8) destructor Destroy; override; end;
implementation
destructor TP005A1CA8.Destroy;
begin end;
destructor TV005A1CA8.Destroy;
begin
  inherited Destroy;
end;
end.
