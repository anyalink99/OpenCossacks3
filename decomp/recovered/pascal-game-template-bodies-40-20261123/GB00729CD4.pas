unit GB00729CD4;
interface
type
TP00729CD4 = class(TObject) destructor Destroy; override; end;
TV00729CD4 = class(TP00729CD4) destructor Destroy; override; end;
implementation
destructor TP00729CD4.Destroy;
begin end;
destructor TV00729CD4.Destroy;
begin
  inherited Destroy;
end;
end.
