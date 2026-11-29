unit GB0075FB60_P2;
{ SYM TXPFXItem.Destroy }
{ BIND Classes.TCollectionItem.Destroy=425A28 }
interface
uses Classes;
type
  { OSWMisc.TOSWCadenceAbleComponent: TComponent with the virtual DoProgress (slot 0x30, 0x890850) }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(Sender: TObject); virtual;
  end;

  { XParticleFX.TXPFXItem (VMT 0x75EA30, size 0x14): a particle-effect item that owns its FX manager }
  TXPFXItem = class(TCollectionItem)
  private
    FName: string;                          // 0C
    FManager: TOSWCadenceAbleComponent;     // 10
  public
    destructor Destroy; override;
  end;

implementation

procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject); begin end;

destructor TXPFXItem.Destroy;
begin
  if FManager <> nil then
  begin
    FManager.Destroy;
    FManager := nil;
  end;
  inherited;
end;

end.
