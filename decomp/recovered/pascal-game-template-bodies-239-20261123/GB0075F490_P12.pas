unit GB0075F490_P12;
//VA 0075F490
//SYM TXPFXItem.SetPFXType
//BIND GB0075F490_P12.TC0050BB9C.Create=0050BEA0
//BIND GB0075F490_P12.TC00884D4C.Create=00885538
//BIND GB0075F490_P12.TC008816B0.Create=00882C50
//BIND GB0075F490_P12.TC0087DDD8.Create=0087E48C
//BIND GB0075F490_P12.TC00879480.Create=00879D60
//BIND GB0075F490_P12.TC00801DBC.Create=008032C8
//BIND GB0075F490_P12.TC007FEA4C.Create=007FFDC8
//BIND GB0075F490_P12.TC007F8858.Create=007F8F08
//BIND GB0075F490_P12.TC007EC8C4.Create=007EFF38
//BIND Classes.TCollection.Clear=00425D38
//KEEPCLASS TC0050BB9C,TC00884D4C,TC008816B0,TC0087DDD8,TC00879480,TC00801DBC,TC007FEA4C,TC007F8858,TC007EC8C4
//NOTE hand-written Pascal: XParticleFX TXPFXItem.SetPFXType: frees the current effect manager and creates the manager of the new type wired to the item cadencer, renderer, material library and collection events; manager classes named by their VMT-76 slots for the checked VMT binding

interface

uses Classes;

type
  TXPFXType = (pfxNone, pfxPerlin, pfxFire, pfxTracer, pfxThor, pfxFountain, pfxTrail,
    pfxAtmosphere, pfxSprite, pfxAnimatedSprite);
  TXRayCastEvent = procedure(Sender: TObject) of object;

  TXPFXCollection = class(TCollection)
  public
    procedure dep_00760F94(Sender: TObject);
    procedure dep_00760FDC(Sender: TObject);
    procedure dep_00761024(Sender: TObject);
    procedure dep_0076106C(Sender: TObject);
    procedure dep_007610B4(Sender: TObject);
  end;

  { OSW Perlin effect manager }
  TC0050BB9C = class(TComponent)
  private
    FFields30: array[$30..$57] of Byte;
    FManagerName: string;
    FFields5C: array[$5C..$87] of Byte;
    FColors: TCollection;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_0050B7A4(ACadencer: TObject);
    procedure dep_008890AC(ARenderer: TObject);
    procedure dep_0088CFA4(AMaterialLibrary: TObject);
  end;

  { OSW Fire effect manager }
  TC00884D4C = class(TComponent)
  private
    FFields30: array[$30..$7F] of Byte;
    FManagerName: string;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_00885844(ACadencer: TObject);
    procedure dep_0088550C(ARenderer: TObject);
  end;

  { OSW Tracer effect manager }
  TC008816B0 = class(TComponent)
  private
    FFields30: array[$30..$5F] of Byte;
    FRayCast: TXRayCastEvent;
    FFields68: array[$68..$EF] of Byte;
    FManagerName: string;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_00883128(ACadencer: TObject);
    procedure dep_00883154(ARenderer: TObject);
    procedure dep_008831C8(AMaterialLibrary: TObject);
  end;

  { OSW Thor effect manager }
  TC0087DDD8 = class(TComponent)
  private
    FFields30: array[$30..$47] of Byte;
    FManagerName: string;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_0087E678(ACadencer: TObject);
    procedure dep_0087E460(ARenderer: TObject);
  end;

  { OSW Fountain effect manager }
  TC00879480 = class(TComponent)
  private
    FFields30: array[$30..$3B] of Byte;
    FManagerName: string;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_00879CC4(ACadencer: TObject);
    procedure dep_00879C28(ARenderer: TObject);
    procedure dep_00879CF0(AMaterialLibrary: TObject);
  end;

  { OSW Trail effect manager }
  TC00801DBC = class(TComponent)
  private
    FFields30: array[$30..$3B] of Byte;
    FManagerName: string;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_00803210(ACadencer: TObject);
    procedure dep_00803150(ARenderer: TObject);
    procedure dep_0080323C(AMaterialLibrary: TObject);
  end;

  { OSW Atmosphere effect manager }
  TC007FEA4C = class(TComponent)
  private
    FFields30: array[$30..$3B] of Byte;
    FManagerName: string;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_007FFD60(ACadencer: TObject);
    procedure dep_007FFCC4(ARenderer: TObject);
  end;

  { OSW Sprite effect manager }
  TC007F8858 = class(TComponent)
  private
    FFields30: array[$30..$3B] of Byte;
    FManagerName: string;
    FFields40: array[$40..$47] of Byte;
    FOnSprite: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_007F8E50(ACadencer: TObject);
    procedure dep_007F8D7C(ARenderer: TObject);
    procedure dep_007F8E7C(AMaterialLibrary: TObject);
  end;

  { OSW AnimatedSprite effect manager }
  TC007EC8C4 = class(TComponent)
  private
    FFields30: array[$30..$3B] of Byte;
    FManagerName: string;
    FFields40: array[$40..$47] of Byte;
    FOnSprite1: TNotifyEvent;
    FOnSprite2: TNotifyEvent;
    FOnSprite3: TNotifyEvent;
    FOnSprite4: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    procedure dep_007EFE0C(ACadencer: TObject);
    procedure dep_007EFCC0(ARenderer: TObject);
    procedure dep_007EFE38(AMaterialLibrary: TObject);
  end;

  TXPFXItem = class(TCollectionItem)
  private
    FName: string;
    FManager: TComponent;
    function dep_0075F3C0: TXPFXType;
    function dep_0075F84C: TObject;
    function dep_0075F938: TObject;
    function dep_0075F960: TObject;
    function dep_0075F988: TObject;
    function dep_0075F9B0: TObject;
    function dep_0075F9D8: TObject;
    function dep_0075FA00: TObject;
    function dep_0075FA28: TObject;
    function dep_0075FA50: TObject;
    function dep_0075FA78: TObject;
    function dep_00760260: TObject;
    function dep_00760300: TXRayCastEvent;
  public
    procedure SetPFXType(const Value: TXPFXType);
  end;

implementation

procedure TXPFXCollection.dep_00760F94(Sender: TObject); begin end;
procedure TXPFXCollection.dep_00760FDC(Sender: TObject); begin end;
procedure TXPFXCollection.dep_00761024(Sender: TObject); begin end;
procedure TXPFXCollection.dep_0076106C(Sender: TObject); begin end;
procedure TXPFXCollection.dep_007610B4(Sender: TObject); begin end;
constructor TC0050BB9C.Create(AOwner: TComponent); begin end;
procedure TC0050BB9C.dep_0050B7A4(ACadencer: TObject); begin end;
procedure TC0050BB9C.dep_008890AC(ARenderer: TObject); begin end;
procedure TC0050BB9C.dep_0088CFA4(AMaterialLibrary: TObject); begin end;
constructor TC00884D4C.Create(AOwner: TComponent); begin end;
procedure TC00884D4C.dep_00885844(ACadencer: TObject); begin end;
procedure TC00884D4C.dep_0088550C(ARenderer: TObject); begin end;
constructor TC008816B0.Create(AOwner: TComponent); begin end;
procedure TC008816B0.dep_00883128(ACadencer: TObject); begin end;
procedure TC008816B0.dep_00883154(ARenderer: TObject); begin end;
procedure TC008816B0.dep_008831C8(AMaterialLibrary: TObject); begin end;
constructor TC0087DDD8.Create(AOwner: TComponent); begin end;
procedure TC0087DDD8.dep_0087E678(ACadencer: TObject); begin end;
procedure TC0087DDD8.dep_0087E460(ARenderer: TObject); begin end;
constructor TC00879480.Create(AOwner: TComponent); begin end;
procedure TC00879480.dep_00879CC4(ACadencer: TObject); begin end;
procedure TC00879480.dep_00879C28(ARenderer: TObject); begin end;
procedure TC00879480.dep_00879CF0(AMaterialLibrary: TObject); begin end;
constructor TC00801DBC.Create(AOwner: TComponent); begin end;
procedure TC00801DBC.dep_00803210(ACadencer: TObject); begin end;
procedure TC00801DBC.dep_00803150(ARenderer: TObject); begin end;
procedure TC00801DBC.dep_0080323C(AMaterialLibrary: TObject); begin end;
constructor TC007FEA4C.Create(AOwner: TComponent); begin end;
procedure TC007FEA4C.dep_007FFD60(ACadencer: TObject); begin end;
procedure TC007FEA4C.dep_007FFCC4(ARenderer: TObject); begin end;
constructor TC007F8858.Create(AOwner: TComponent); begin end;
procedure TC007F8858.dep_007F8E50(ACadencer: TObject); begin end;
procedure TC007F8858.dep_007F8D7C(ARenderer: TObject); begin end;
procedure TC007F8858.dep_007F8E7C(AMaterialLibrary: TObject); begin end;
constructor TC007EC8C4.Create(AOwner: TComponent); begin end;
procedure TC007EC8C4.dep_007EFE0C(ACadencer: TObject); begin end;
procedure TC007EC8C4.dep_007EFCC0(ARenderer: TObject); begin end;
procedure TC007EC8C4.dep_007EFE38(AMaterialLibrary: TObject); begin end;
function TXPFXItem.dep_0075F3C0: TXPFXType; begin Result := pfxNone; end;
function TXPFXItem.dep_0075F84C: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075F938: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075F960: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075F988: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075F9B0: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075F9D8: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075FA00: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075FA28: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075FA50: TObject; begin Result := nil; end;
function TXPFXItem.dep_0075FA78: TObject; begin Result := nil; end;
function TXPFXItem.dep_00760260: TObject; begin Result := nil; end;
function TXPFXItem.dep_00760300: TXRayCastEvent; begin Result := nil; end;

procedure TXPFXItem.SetPFXType(const Value: TXPFXType);
begin
  if dep_0075F3C0 = Value then Exit;
  if FManager <> nil then
  begin
    FManager.Destroy;
    FManager := nil;
  end;
  if Value = pfxPerlin then
  begin
    FManager := TC0050BB9C.Create(nil);
    TC0050BB9C(FManager).FColors.Clear;
    TC0050BB9C(FManager).dep_0050B7A4(dep_0075F84C);
    TC0050BB9C(FManager).dep_008890AC(dep_0075F938);
    TC0050BB9C(FManager).dep_0088CFA4(dep_00760260);
    TC0050BB9C(FManager).FManagerName := FName;
  end
  else if Value = pfxFire then
  begin
    FManager := TC00884D4C.Create(nil);
    TC00884D4C(FManager).dep_00885844(dep_0075F84C);
    TC00884D4C(FManager).dep_0088550C(dep_0075F960);
    TC00884D4C(FManager).FManagerName := FName;
  end
  else if Value = pfxTracer then
  begin
    FManager := TC008816B0.Create(nil);
    TC008816B0(FManager).dep_00883128(dep_0075F84C);
    TC008816B0(FManager).dep_00883154(dep_0075F988);
    TC008816B0(FManager).dep_008831C8(dep_00760260);
    TC008816B0(FManager).FRayCast := dep_00760300();
    TC008816B0(FManager).FManagerName := FName;
  end
  else if Value = pfxThor then
  begin
    FManager := TC0087DDD8.Create(nil);
    TC0087DDD8(FManager).dep_0087E678(dep_0075F84C);
    TC0087DDD8(FManager).dep_0087E460(dep_0075F9B0);
    TC0087DDD8(FManager).FManagerName := FName;
  end
  else if Value = pfxFountain then
  begin
    FManager := TC00879480.Create(nil);
    TC00879480(FManager).dep_00879CC4(dep_0075F84C);
    TC00879480(FManager).dep_00879C28(dep_0075F9D8);
    TC00879480(FManager).dep_00879CF0(dep_00760260);
    TC00879480(FManager).FManagerName := FName;
  end
  else if Value = pfxTrail then
  begin
    FManager := TC00801DBC.Create(nil);
    TC00801DBC(FManager).dep_00803210(dep_0075F84C);
    TC00801DBC(FManager).dep_00803150(dep_0075FA00);
    TC00801DBC(FManager).dep_0080323C(dep_00760260);
    TC00801DBC(FManager).FManagerName := FName;
  end
  else if Value = pfxAtmosphere then
  begin
    FManager := TC007FEA4C.Create(nil);
    TC007FEA4C(FManager).dep_007FFD60(dep_0075F84C);
    TC007FEA4C(FManager).dep_007FFCC4(dep_0075FA28);
    TC007FEA4C(FManager).FManagerName := FName;
  end
  else if Value = pfxSprite then
  begin
    FManager := TC007F8858.Create(nil);
    TC007F8858(FManager).dep_007F8E50(dep_0075F84C);
    TC007F8858(FManager).dep_007F8D7C(dep_0075FA50);
    TC007F8858(FManager).dep_007F8E7C(dep_00760260);
    TC007F8858(FManager).FOnSprite := TXPFXCollection(Collection).dep_00760F94;
    TC007F8858(FManager).FManagerName := FName;
  end
  else if Value = pfxAnimatedSprite then
  begin
    FManager := TC007EC8C4.Create(nil);
    TC007EC8C4(FManager).dep_007EFE0C(dep_0075F84C);
    TC007EC8C4(FManager).dep_007EFCC0(dep_0075FA78);
    TC007EC8C4(FManager).dep_007EFE38(dep_00760260);
    TC007EC8C4(FManager).FOnSprite1 := TXPFXCollection(Collection).dep_00760FDC;
    TC007EC8C4(FManager).FOnSprite2 := TXPFXCollection(Collection).dep_00761024;
    TC007EC8C4(FManager).FOnSprite3 := TXPFXCollection(Collection).dep_0076106C;
    TC007EC8C4(FManager).FOnSprite4 := TXPFXCollection(Collection).dep_007610B4;
    TC007EC8C4(FManager).FManagerName := FName;
  end;
end;

end.
