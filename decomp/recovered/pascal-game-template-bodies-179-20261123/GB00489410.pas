unit GB00489410;
interface
type TDragDockObjectEx = class(TObject)
  public
    procedure BeforeDestruction; override;
  end;
implementation
procedure TDragDockObjectEx.BeforeDestruction;
begin
end;
end.
