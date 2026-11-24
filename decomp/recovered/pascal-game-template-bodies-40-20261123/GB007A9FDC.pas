unit GB007A9FDC;
interface
type
TV007A9FDC = class;
TP007A9FDC = class(TObject) destructor Destroy; override; end;
TV007A9FDC = class(TP007A9FDC)
  procedure dep_007AA008;
  destructor Destroy; override;
end;
implementation
procedure TV007A9FDC.dep_007AA008;
begin end;
destructor TP007A9FDC.Destroy;
begin end;
destructor TV007A9FDC.Destroy;
begin
  dep_007AA008;
  inherited Destroy;
end;
end.
