unit GB004047E0;
interface
type
  TCustomVariantType = class(TObject)
  public
    procedure BeforeDestruction; override;
  end;
implementation
procedure TCustomVariantType.BeforeDestruction;
begin
end;
end.
