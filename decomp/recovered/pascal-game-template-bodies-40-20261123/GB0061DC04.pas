unit GB0061DC04;
interface
type
TP0061DC04 = class(TObject) destructor Destroy; override; end;
TV0061DC04 = class(TP0061DC04) destructor Destroy; override; end;
implementation
destructor TP0061DC04.Destroy;
begin end;
destructor TV0061DC04.Destroy;
begin
  inherited Destroy;
end;
end.
