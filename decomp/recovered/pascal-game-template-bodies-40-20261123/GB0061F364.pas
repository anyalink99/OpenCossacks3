unit GB0061F364;
interface
type
TP0061F364 = class(TObject) destructor Destroy; override; end;
TV0061F364 = class(TP0061F364) destructor Destroy; override; end;
implementation
destructor TP0061F364.Destroy;
begin end;
destructor TV0061F364.Destroy;
begin
  inherited Destroy;
end;
end.
