unit GB0048921C;
interface
type
TDragControlObjectEx = class(TObject)
  procedure BeforeDestruction; override;
end;
implementation
procedure TDragControlObjectEx.BeforeDestruction;
begin
  { Do not call inherited }
end;
end.
