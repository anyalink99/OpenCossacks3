unit XParticleFX;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface

uses Classes, SysUtils, OSWMisc, OSWScene, OSWSerializer, OSWTexture, OSWCadencer, OSWParticleFX, XTracerFX, OSWPerlinPFX, OSWFireFX, OSWThorFX, OSWFountainFX, OSWTrail, OSWAtmosphere, OSWSpriteFX, OSWAnimatedSprite, XMaterialLibraryInterface;

type
  TXPFXType = (pfxNone, pfxPerlin, pfxFire, pfxTracer, pfxThor, pfxFountain, pfxTrail, pfxAtmosphere, pfxSprite, pfxAnimatedSprite); // @size $01

const
  cTXPFXType: array[TXPFXType] of AnsiString = ('pfxNone', 'pfxPerlin', 'pfxFire', 'pfxTracer', 'pfxThor', 'pfxFountain', 'pfxTrail', 'pfxAtmosphere', 'pfxSprite', 'pfxAnimatedSprite'); // @addr $8FA52C @indirect $8FBDF4

type
  TXPFXItem = class;
  TXPFXCollection = class;
  TXPFXLibSource = class;
  TXPFXSourceLibrary = class;

  TXRayCastFunction = procedure(const x, z: Single; var y: Single) of object;


  TXPFXItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    FManager: TOSWCadenceAbleComponent; // @offset $10
    function GetPFXType: TXPFXType; // @addr $75F3C0
    function GetPerlinFXRenderer: TOSWParticleFXRenderer; // @addr $75F938
    procedure SetPerlinFXRenderer(Value: TOSWParticleFXRenderer); // @addr $75F940
    function GetFireFXRenderer: TOSWFireFXRenderer; // @addr $75F960
    procedure SetFireFXRenderer(Value: TOSWFireFXRenderer); // @addr $75F968
    function GetTracerFXRenderer: TXTracerFXRenderer; // @addr $75F988
    procedure SetTracerFXRenderer(Value: TXTracerFXRenderer); // @addr $75F990
    function GetThorFXRenderer: TOSWThorFXRenderer; // @addr $75F9B0
    procedure SetThorFXRenderer(Value: TOSWThorFXRenderer); // @addr $75F9B8
    function GetFountainFXRenderer: TOSWFountainFXRenderer; // @addr $75F9D8
    procedure SetFountainFXRenderer(Value: TOSWFountainFXRenderer); // @addr $75F9E0
    function GetTrailFXRenderer: TOSWTrailFXRenderer; // @addr $75FA00
    procedure SetTrailFXRenderer(Value: TOSWTrailFXRenderer); // @addr $75FA08
    function GetAtmosphereFXRenderer: TOSWAtmosphereFXRenderer; // @addr $75FA28
    procedure SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer); // @addr $75FA30
    function GetSpriteFXRenderer: TOSWSpriteFXRenderer; // @addr $75FA50
    procedure SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer); // @addr $75FA58
    function GetAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer; // @addr $75FA78
    procedure SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer); // @addr $75FA80
    procedure SetCadencer(Value: TOSWCadencer); // @addr $75F858
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $76026C
    function GetCadencer: TOSWCadencer; // @addr $75F84C
    function GetMaterialLibrary: TOSWMaterialLibrary; // @addr $760260
    function GetRayCastFunction: TXRayCastFunction; // @addr $760300 @ida "void __usercall $name(void *Self@<eax>, void *Result@<edx>);"
    procedure SetRayCastFunction(const Value: TXRayCastFunction); // @addr $760310
    procedure SetName(const Value: AnsiString); // @addr $760338
    destructor Destroy; override; // @addr $75FB60
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $75FEE0
    procedure Clean; // @addr $75FEC8
    procedure SetPFXType(Value: TXPFXType); // @addr $75F490
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $760124
    procedure Assign(Source: TPersistent); override; // @addr $75FBA0 @slot $08
    constructor Create(Collection: TCollection); override; // @addr $75FAA0 @slot $1C
  published
    property Name: AnsiString read FName write SetName;
    property Manager: TOSWCadenceAbleComponent read FManager;
    property PFXType: TXPFXType read GetPFXType write SetPFXType;
    property Cadencer: TOSWCadencer read GetCadencer write SetCadencer;
    property PerlinFXRenderer: TOSWParticleFXRenderer read GetPerlinFXRenderer write SetPerlinFXRenderer;
    property FireFXRenderer: TOSWFireFXRenderer read GetFireFXRenderer write SetFireFXRenderer;
    property TracerFXRenderer: TXTracerFXRenderer read GetTracerFXRenderer write SetTracerFXRenderer;
    property ThorFXRenderer: TOSWThorFXRenderer read GetThorFXRenderer write SetThorFXRenderer;
    property FountainFXRenderer: TOSWFountainFXRenderer read GetFountainFXRenderer write SetFountainFXRenderer;
    property TrailFXRenderer: TOSWTrailFXRenderer read GetTrailFXRenderer write SetTrailFXRenderer;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read GetAtmosphereFXRenderer write SetAtmosphereFXRenderer;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read GetSpriteFXRenderer write SetSpriteFXRenderer;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read GetAnimatedSpriteFXRenderer write SetAnimatedSpriteFXRenderer;
    property MaterialLibrary: TOSWMaterialLibrary read GetMaterialLibrary write SetMaterialLibrary;
    property RayCastFunction: TXRayCastFunction read GetRayCastFunction write SetRayCastFunction;
  end;

  TXPFXCollection = class(TCollection) // @size $50
  public
    FEnabled: Boolean; // @offset $18
    FCadencer: TOSWCadencer; // @offset $1C
    FPerlinFXRenderer: TOSWParticleFXRenderer; // @offset $20
    FFireFXRenderer: TOSWFireFXRenderer; // @offset $24
    FTracerFXRenderer: TXTracerFXRenderer; // @offset $28
    FThorFXRenderer: TOSWThorFXRenderer; // @offset $2C
    FFountainFXRenderer: TOSWFountainFXRenderer; // @offset $30
    FTrailFXRenderer: TOSWTrailFXRenderer; // @offset $34
    FAtmosphereFXRenderer: TOSWAtmosphereFXRenderer; // @offset $38
    FSpriteFXRenderer: TOSWSpriteFXRenderer; // @offset $3C
    FAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer; // @offset $40
    FMaterialInterface: TXMaterialLibraryInterface; // @offset $44
    FRayCastFunction: TXRayCastFunction; // @offset $48
{$IFDEF CPUX86_64}
    FNameBuckets: array of Integer;
    FNameIndexCount: Integer;
    FNameIndexDirty: Boolean;
    FVersion: Integer;
    procedure InvalidateNameIndex;
    procedure RebuildNameIndex;
  protected
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override;
  public
{$ENDIF}
    function GetItems(Index: Integer): TXPFXItem; // @addr $760444
    function GetItemsByName(Name: AnsiString): TXPFXItem; // @addr $76046C
    procedure SetPerlinFXRenderer(Value: TOSWParticleFXRenderer); // @addr $760534
    procedure SetFireFXRenderer(Value: TOSWFireFXRenderer); // @addr $76056C
    procedure SetTracerFXRenderer(Value: TXTracerFXRenderer); // @addr $7605A4
    procedure SetThorFXRenderer(Value: TOSWThorFXRenderer); // @addr $7605DC
    procedure SetFountainFXRenderer(Value: TOSWFountainFXRenderer); // @addr $760614
    procedure SetTrailFXRenderer(Value: TOSWTrailFXRenderer); // @addr $76064C
    procedure SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer); // @addr $760684
    procedure SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer); // @addr $7606BC
    procedure SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer); // @addr $7606F4
    function GetCadencer: TOSWCadencer; // @addr $7604F8
    function GetMaterialLibrary: TOSWMaterialLibrary; // @addr $760DE4
    procedure SetCadencer(Value: TOSWCadencer); // @addr $7604FC
    procedure SetMatLibraryInterface(Value: TXMaterialLibraryInterface); // @addr $760DA4
    procedure SetRayCastFunction(const Value: TXRayCastFunction); // @addr $760DF4
    constructor Create; // @addr $76072C
    destructor Destroy; override; // @addr $7607B4
    procedure Assign(Source: TPersistent); override; // @addr $7607DC @slot $08
    function Add: TXPFXItem; // @addr $76088C
    procedure LoadFromFile(const Path: AnsiString); // @addr $760CE4
    procedure LoadFromStream(Stream: TStream); // @addr $760D44
    function IsFireExist(const Managername: AnsiString): Boolean; // @addr $7608A4
    function IsTracerExist(const Managername: AnsiString): Boolean; // @addr $7608C4
    function IsThorExist(const Managername: AnsiString): Boolean; // @addr $7608E4
    function IsFountainExist(const Managername: AnsiString): Boolean; // @addr $760904
    function IsTrailExist(const Managername: AnsiString): Boolean; // @addr $760924
    function IsAtmosphereExist(const Managername: AnsiString): Boolean; // @addr $760944
    function IsSpriteExist(const Managername: AnsiString): Boolean; // @addr $760964
    function IsAnimatedSpriteExist(const Managername: AnsiString): Boolean; // @addr $760984
    procedure Clean; // @addr $760CB8
    function GetOrCreateEffect(Owner: TOSWBaseSceneObject; const ManagerName, Key: AnsiString): TOSWObjectEffect; // @addr $7609A4
    procedure DoSpriteEndTime(Sender: TObject); // @addr $760F94
    procedure DoAnimatedSpriteEndTime(Sender: TObject); // @addr $760FDC
    procedure DoAnimatedSpriteChangeFrame(Sender: TObject); // @addr $761024
    procedure DoAnimatedSpriteEndFrame(Sender: TObject); // @addr $76106C
    procedure DoAnimatedSpriteStartFrame(Sender: TObject); // @addr $7610B4
    procedure DoThorCalcPoint(Sender: TObject; PointNo: Integer; var X, Y, Z: Single); // @addr $760E40
    procedure DoFountainCalcFloor(Sender: TObject; Particle: PParticle; var Height: Single); // @addr $760F50
    procedure DeleteEffect(Owner: TOSWBaseSceneObject; const ManagerName, Key: AnsiString); // @addr $760B5C
    procedure SetItems(Index: Integer; Value: TXPFXItem); // @unbound
    procedure SetItemsByName(Name: AnsiString; Value: TXPFXItem); // @unbound
    procedure SetItemsByManager(Manager: TOSWCadenceAbleComponent; Value: TXPFXItem); // @unbound
    function GetItemsByManager(Manager: TOSWCadenceAbleComponent): TXPFXItem; // @unbound
    function FindItemID(ID: Integer): TXPFXItem; // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function IsPerlinExist(const Name: AnsiString): Boolean; // @unbound
  published
    property Cadencer: TOSWCadencer read GetCadencer write SetCadencer;
    property PerlinFXRenderer: TOSWParticleFXRenderer read FPerlinFXRenderer write SetPerlinFXRenderer;
    property FireFXRenderer: TOSWFireFXRenderer read FFireFXRenderer write SetFireFXRenderer;
    property TracerFXRenderer: TXTracerFXRenderer read FTracerFXRenderer write SetTracerFXRenderer;
    property ThorFXRenderer: TOSWThorFXRenderer read FThorFXRenderer write SetThorFXRenderer;
    property FountainFXRenderer: TOSWFountainFXRenderer read FFountainFXRenderer write SetFountainFXRenderer;
    property TrailFXRenderer: TOSWTrailFXRenderer read FTrailFXRenderer write SetTrailFXRenderer;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read FAtmosphereFXRenderer write SetAtmosphereFXRenderer;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read FSpriteFXRenderer write SetSpriteFXRenderer;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read FAnimatedSpriteFXRenderer write SetAnimatedSpriteFXRenderer;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MaterialInterface: TXMaterialLibraryInterface read FMaterialInterface write SetMatLibraryInterface;
    property MaterialLibrary: TOSWMaterialLibrary read GetMaterialLibrary;
    property RayCastFunction: TXRayCastFunction read FRayCastFunction write SetRayCastFunction;
  end;

  TXPFXLibSource = class(TCollectionItem) // @size $3C
  public
    SourceID: Integer; // @offset $0C
    SourceName: AnsiString; // @offset $10
    FLibManagerName: AnsiString; // @offset $14
    FSourceData: TOSWSourcePFXEffect; // @offset $18
    FFireData: TOSWBFireFX; // @offset $1C
    FTracerData: TXTracerFX; // @offset $20
    FThorData: TOSWBThorFX; // @offset $24
    FFountainData: TOSWBFountainFX; // @offset $28
    FTrailData: TOSWBTrailFX; // @offset $2C
    FAtmosphereData: TOSWBAtmosphereFX; // @offset $30
    FSpriteData: TOSWBSpriteFX; // @offset $34
    FAnimatedSpriteData: TOSWBAnimatedSpriteFX; // @offset $38
    destructor Destroy; override; // @addr $7613FC
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $761510
    function GetPFXItem: TXPFXItem; // @addr $761174
    procedure SetPFXItem(Item: TXPFXItem); // @addr $761184
    function GetLibManagerIndex: Integer; // @addr $7611A8
    procedure SetLibManagerIndex(Index: Integer); // @addr $7611BC
    procedure SetLibSourceName(const Value: AnsiString); // @addr $7611EC
    procedure SetSourceData(Value: TOSWSourcePFXEffect); // @addr $7610FC
    procedure SetFireData(Value: TOSWBFireFX); // @addr $76110C
    procedure SetTracerData(Value: TXTracerFX); // @addr $761110
    procedure SetThorData(Value: TOSWBThorFX); // @addr $761114
    procedure SetFountainData(Value: TOSWBFountainFX); // @addr $761124
    procedure SetTrailData(Value: TOSWBTrailFX); // @addr $761134
    procedure SetAtmosphereData(Value: TOSWBAtmosphereFX); // @addr $761144
    procedure SetSpriteData(Value: TOSWBSpriteFX); // @addr $761154
    procedure SetAnimatedSpriteData(Value: TOSWBAnimatedSpriteFX); // @addr $761164
    procedure SetupEffect(Effect: TOSWObjectEffect); // @addr $76176C
{$IFDEF CPUX86_64}
    procedure SetupEffectWithItem(Effect: TOSWObjectEffect; Item: TXPFXItem);
  public
    FCachedPFXItem: TXPFXItem;
    FCachedPFXCollection: TXPFXCollection;
    FCachedPFXVersion: Integer;
    FCachedPFXName: AnsiString;
    function GetPFXItemFast: TXPFXItem; inline;
{$ENDIF}
    function GetOrCreateEffect(Owner: TOSWBaseSceneObject; const Key: AnsiString): TOSWObjectEffect; // @addr $761960
    procedure Assign(Source: TPersistent); override; // @addr $76147C @slot $08
    constructor Create(Collection: TCollection); override; // @addr $761270 @slot $1C
    function IsPerlin: Boolean; // @unbound
    function IsFire: Boolean; // @unbound
    function IsTracer: Boolean; // @unbound
    function IsThor: Boolean; // @unbound
    function IsFountain: Boolean; // @unbound
    function IsTrail: Boolean; // @unbound
    function IsAtmosphere: Boolean; // @unbound
    function IsSprite: Boolean; // @unbound
    function IsAnimatedSprite: Boolean; // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function GetEffect(Owner: TOSWBaseSceneObject; const Key: AnsiString): TOSWObjectEffect; // @unbound
    function GetEffectData: TOSWObjectEffect; // @unbound
    function GetEffectClass: TOSWObjectEffectClass; // @unbound
    procedure AssignData(Effect: TOSWObjectEffect); // @unbound
  published
    property LibSourceID: Integer read SourceID write SourceID;
    property LibSourceName: AnsiString read SourceName write SetLibSourceName;
    property LibManagerName: AnsiString read FLibManagerName write FLibManagerName;
    property LibManagerIndex: Integer read GetLibManagerIndex write SetLibManagerIndex;
    property SourceData: TOSWSourcePFXEffect read FSourceData;
    property FireData: TOSWBFireFX read FFireData;
    property TracerData: TXTracerFX read FTracerData;
    property ThorData: TOSWBThorFX read FThorData;
    property FountainData: TOSWBFountainFX read FFountainData;
    property TrailData: TOSWBTrailFX read FTrailData;
    property AtmosphereData: TOSWBAtmosphereFX read FAtmosphereData;
    property SpriteData: TOSWBSpriteFX read FSpriteData;
    property AnimatedSpriteData: TOSWBAnimatedSpriteFX read FAnimatedSpriteData;
    property PFXItem: TXPFXItem read GetPFXItem write SetPFXItem;
  end;

  TXPFXSourceLibrary = class(TCollection) // @size $1C
  public
    FPFXCollection: TXPFXCollection; // @offset $18
{$IFDEF CPUX86_64}
    FNameBuckets: array of Integer;
    FNameIndexCount: Integer;
    FNameIndexDirty: Boolean;
    FVersion: Integer;
    procedure InvalidateNameIndex;
    procedure RebuildNameIndex;
  protected
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override;
  public
{$ENDIF}
    destructor Destroy; override; // @addr $761B8C
    function GetLibSource(Index: Integer): TXPFXLibSource; // @addr $761A98
    function GetLibSourceByName(Name: AnsiString): TXPFXLibSource; // @addr $761AC0
    function Add: TXPFXLibSource; // @addr $761BE0
    procedure LoadFromFile(const Path: AnsiString); // @addr $761C34
    procedure LoadFromStream(Stream: TStream); // @addr $761C94
    constructor Create; // @addr $761B4C
    function GetOrCreateEffect(Owner: TOSWBaseSceneObject; const Name, Key: AnsiString): TOSWObjectEffect; overload; // @addr $761BF8
    procedure Assign(Source: TPersistent); override; // @addr $761BB4 @slot $08
    procedure SetLibSource(Index: Integer; Value: TXPFXLibSource); // @unbound
    procedure SetLibSourceByName(Name: AnsiString; Value: TXPFXLibSource); // @unbound
    procedure SetLibSourceByID(ID: Integer; Value: TXPFXLibSource); // @unbound
    function GetLibSourceByID(ID: Integer): TXPFXLibSource; // @unbound
    function FindItemID(ID: Integer): TXPFXLibSource; // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetOrCreateEffect(Owner: TOSWBaseSceneObject; ID: Integer; const Key: AnsiString): TOSWObjectEffect; overload; // @unbound
  published
    property PFXCollection: TXPFXCollection read FPFXCollection write FPFXCollection;
  end;

implementation

uses XGameObject, XDScriptMisc, OSWGeometry, OSWObjects, OSWCollection, OSWApplicationFileIO, XMisc{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{$IFDEF CPUX86_64}
function HashAsciiLower(const S: AnsiString): Cardinal;
var
  I, Len: Integer;
  C: Byte;
begin
  Result := 2166136261;
  Len := Length(S);
  for I := 1 to Len do
  begin
    C := Byte(S[I]);
    if (C >= Ord('A')) and (C <= Ord('Z')) then
      Inc(C, 32);
    Result := (Result xor C) * 16777619;
  end;
end;
{$ENDIF}

{ @routine $75F3C0 TXPFXItem_GetPFXType }
function TXPFXItem.GetPFXType: TXPFXType;
begin
  if FManager is TOSWPerlinPFXManager then
    Result := pfxPerlin
  else if FManager is TOSWFireFXManager then
    Result := pfxFire
  else if FManager is TXTracerFXManager then
    Result := pfxTracer
  else if FManager is TOSWThorFXManager then
    Result := pfxThor
  else if FManager is TOSWFountainFXManager then
    Result := pfxFountain
  else if FManager is TOSWTrailFXManager then
    Result := pfxTrail
  else if FManager is TOSWAtmosphereFXManager then
    Result := pfxAtmosphere
  else if FManager is TOSWSpriteFXManager then
    Result := pfxSprite
  else if FManager is TOSWAnimatedSpriteFXManager then
    Result := pfxAnimatedSprite
  else Result := pfxNone;
end;
{ @end $75F3C0 }

{ @routine $75F490 TXPFXItem_SetPFXType }
procedure TXPFXItem.SetPFXType(Value: TXPFXType);
begin
  if PFXType <> Value then
  begin
    if Assigned(FManager) then
    begin
      FManager.Free;
      FManager := nil;
    end;
    if Value = pfxPerlin then
      begin
        FManager := TOSWPerlinPFXManager.Create(nil);
        TOSWPerlinPFXManager(FManager).LifeColors.Clear;
        TOSWPerlinPFXManager(FManager).SetCadencer(GetCadencer);
        TOSWPerlinPFXManager(FManager).SetRenderer(GetPerlinFXRenderer);
        TOSWPerlinPFXManager(FManager).SetShareMaterialLibrary(GetMaterialLibrary);
        TOSWPerlinPFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxFire then
      begin
        FManager := TOSWFireFXManager.Create(nil);
        TOSWFireFXManager(FManager).SetCadencer(GetCadencer);
        TOSWFireFXManager(FManager).SetRenderer(GetFireFXRenderer);
        TOSWFireFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxTracer then
      begin
        FManager := TXTracerFXManager.Create(nil);
        TXTracerFXManager(FManager).SetCadencer(GetCadencer);
        TXTracerFXManager(FManager).SetRenderer(GetTracerFXRenderer);
        TXTracerFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        TXTracerFXManager(FManager).RayCastFunction := GetRayCastFunction();
        TXTracerFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxThor then
      begin
        FManager := TOSWThorFXManager.Create(nil);
        TOSWThorFXManager(FManager).SetCadencer(GetCadencer);
        TOSWThorFXManager(FManager).SetRenderer(GetThorFXRenderer);
        TOSWThorFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxFountain then
      begin
        FManager := TOSWFountainFXManager.Create(nil);
        TOSWFountainFXManager(FManager).SetCadencer(GetCadencer);
        TOSWFountainFXManager(FManager).SetRenderer(GetFountainFXRenderer);
        TOSWFountainFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        TOSWFountainFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxTrail then
      begin
        FManager := TOSWTrailFXManager.Create(nil);
        TOSWTrailFXManager(FManager).SetCadencer(GetCadencer);
        TOSWTrailFXManager(FManager).SetRenderer(GetTrailFXRenderer);
        TOSWTrailFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        TOSWTrailFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxAtmosphere then
      begin
        FManager := TOSWAtmosphereFXManager.Create(nil);
        TOSWAtmosphereFXManager(FManager).SetCadencer(GetCadencer);
        TOSWAtmosphereFXManager(FManager).SetRenderer(GetAtmosphereFXRenderer);
        TOSWAtmosphereFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxSprite then
      begin
        FManager := TOSWSpriteFXManager.Create(nil);
        TOSWSpriteFXManager(FManager).SetCadencer(GetCadencer);
        TOSWSpriteFXManager(FManager).SetRenderer(GetSpriteFXRenderer);
        TOSWSpriteFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        if Assigned(Collection) then
          TOSWSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).DoSpriteEndTime;
        TOSWSpriteFXManager(FManager).LibManagerName := FName;
      end
    else if Value = pfxAnimatedSprite then
      begin
        FManager := TOSWAnimatedSpriteFXManager.Create(nil);
        TOSWAnimatedSpriteFXManager(FManager).SetCadencer(GetCadencer);
        TOSWAnimatedSpriteFXManager(FManager).SetRenderer(GetAnimatedSpriteFXRenderer);
        TOSWAnimatedSpriteFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        if Assigned(Collection) then
        begin
          TOSWAnimatedSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).DoAnimatedSpriteEndTime;
          TOSWAnimatedSpriteFXManager(FManager).OnFrameChanged := TXPFXCollection(Collection).DoAnimatedSpriteChangeFrame;
          TOSWAnimatedSpriteFXManager(FManager).OnEndFrameReached := TXPFXCollection(Collection).DoAnimatedSpriteEndFrame;
          TOSWAnimatedSpriteFXManager(FManager).OnStartFrameReached := TXPFXCollection(Collection).DoAnimatedSpriteStartFrame;
        end;
        TOSWAnimatedSpriteFXManager(FManager).LibManagerName := FName;
      end;
  end;
end;
{ @end $75F490 }

{ @routine $75F84C TXPFXItem_GetCadencer }
function TXPFXItem.GetCadencer: TOSWCadencer;
begin
  Result := TXPFXCollection(Collection).GetCadencer;
end;
{ @end $75F84C }

{ @routine $75F858 TXPFXItem_SetCadencer }
procedure TXPFXItem.SetCadencer(Value: TOSWCadencer);
begin
  if PFXType = pfxPerlin then
    TOSWPerlinPFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxFire then
    TOSWFireFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxTracer then
    TXTracerFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxThor then
    TOSWThorFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxFountain then
    TOSWFountainFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxTrail then
    TOSWTrailFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxAtmosphere then
    TOSWAtmosphereFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxSprite then
    TOSWSpriteFXManager(FManager).SetCadencer(Value)
  else if PFXType = pfxAnimatedSprite then
    TOSWAnimatedSpriteFXManager(FManager).SetCadencer(Value);
end;
{ @end $75F858 }

{ @routine $75F938 TXPFXItem_GetPerlinFXRenderer }
function TXPFXItem.GetPerlinFXRenderer: TOSWParticleFXRenderer;
begin
  Result := TXPFXCollection(Collection).PerlinFXRenderer;
end;
{ @end $75F938 }

{ @routine $75F940 TXPFXItem_SetPerlinFXRenderer }
procedure TXPFXItem.SetPerlinFXRenderer(Value: TOSWParticleFXRenderer);
begin
  if PFXType = pfxPerlin then TOSWPerlinPFXManager(FManager).SetRenderer(Value);
end;
{ @end $75F940 }

{ @routine $75F960 TXPFXItem_GetFireFXRenderer }
function TXPFXItem.GetFireFXRenderer: TOSWFireFXRenderer;
begin
  Result := TXPFXCollection(Collection).FireFXRenderer;
end;
{ @end $75F960 }

{ @routine $75F968 TXPFXItem_SetFireFXRenderer }
procedure TXPFXItem.SetFireFXRenderer(Value: TOSWFireFXRenderer);
begin
  if PFXType = pfxFire then TOSWFireFXManager(FManager).SetRenderer(Value);
end;
{ @end $75F968 }

{ @routine $75F988 TXPFXItem_GetTracerFXRenderer }
function TXPFXItem.GetTracerFXRenderer: TXTracerFXRenderer;
begin
  Result := TXPFXCollection(Collection).TracerFXRenderer;
end;
{ @end $75F988 }

{ @routine $75F990 TXPFXItem_SetTracerFXRenderer }
procedure TXPFXItem.SetTracerFXRenderer(Value: TXTracerFXRenderer);
begin
  if PFXType = pfxTracer then TXTracerFXManager(FManager).SetRenderer(Value);
end;
{ @end $75F990 }

{ @routine $75F9B0 TXPFXItem_GetThorFXRenderer }
function TXPFXItem.GetThorFXRenderer: TOSWThorFXRenderer;
begin
  Result := TXPFXCollection(Collection).ThorFXRenderer;
end;
{ @end $75F9B0 }

{ @routine $75F9B8 TXPFXItem_SetThorFXRenderer }
procedure TXPFXItem.SetThorFXRenderer(Value: TOSWThorFXRenderer);
begin
  if PFXType = pfxThor then TOSWThorFXManager(FManager).SetRenderer(Value);
end;
{ @end $75F9B8 }

{ @routine $75F9D8 TXPFXItem_GetFountainFXRenderer }
function TXPFXItem.GetFountainFXRenderer: TOSWFountainFXRenderer;
begin
  Result := TXPFXCollection(Collection).FountainFXRenderer;
end;
{ @end $75F9D8 }

{ @routine $75F9E0 TXPFXItem_SetFountainFXRenderer }
procedure TXPFXItem.SetFountainFXRenderer(Value: TOSWFountainFXRenderer);
begin
  if PFXType = pfxFountain then TOSWFountainFXManager(FManager).SetRenderer(Value);
end;
{ @end $75F9E0 }

{ @routine $75FA00 TXPFXItem_GetTrailFXRenderer }
function TXPFXItem.GetTrailFXRenderer: TOSWTrailFXRenderer;
begin
  Result := TXPFXCollection(Collection).TrailFXRenderer;
end;
{ @end $75FA00 }

{ @routine $75FA08 TXPFXItem_SetTrailFXRenderer }
procedure TXPFXItem.SetTrailFXRenderer(Value: TOSWTrailFXRenderer);
begin
  if PFXType = pfxTrail then TOSWTrailFXManager(FManager).SetRenderer(Value);
end;
{ @end $75FA08 }

{ @routine $75FA28 TXPFXItem_GetAtmosphereFXRenderer }
function TXPFXItem.GetAtmosphereFXRenderer: TOSWAtmosphereFXRenderer;
begin
  Result := TXPFXCollection(Collection).AtmosphereFXRenderer;
end;
{ @end $75FA28 }

{ @routine $75FA30 TXPFXItem_SetAtmosphereFXRenderer }
procedure TXPFXItem.SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer);
begin
  if PFXType = pfxAtmosphere then TOSWAtmosphereFXManager(FManager).SetRenderer(Value);
end;
{ @end $75FA30 }

{ @routine $75FA50 TXPFXItem_GetSpriteFXRenderer }
function TXPFXItem.GetSpriteFXRenderer: TOSWSpriteFXRenderer;
begin
  Result := TXPFXCollection(Collection).SpriteFXRenderer;
end;
{ @end $75FA50 }

{ @routine $75FA58 TXPFXItem_SetSpriteFXRenderer }
procedure TXPFXItem.SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer);
begin
  if PFXType = pfxSprite then TOSWSpriteFXManager(FManager).SetRenderer(Value);
end;
{ @end $75FA58 }

{ @routine $75FA78 TXPFXItem_GetAnimatedSpriteFXRenderer }
function TXPFXItem.GetAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer;
begin
  Result := TXPFXCollection(Collection).AnimatedSpriteFXRenderer;
end;
{ @end $75FA78 }

{ @routine $75FA80 TXPFXItem_SetAnimatedSpriteFXRenderer }
procedure TXPFXItem.SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer);
begin
  if PFXType = pfxAnimatedSprite then TOSWAnimatedSpriteFXManager(FManager).SetRenderer(Value);
end;
{ @end $75FA80 }

{ @routine $75FAA0 TXPFXItem_Create }
constructor TXPFXItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  if Assigned(Collection) then
    FName := Format('PFXManager%d', [Collection.Count])
  else
    FName := 'PFXManager0';
  FManager := nil;
end;
{ @end $75FAA0 }

{ @routine $75FB60 TXPFXItem_Destroy }
destructor TXPFXItem.Destroy;
begin
  if Assigned(FManager) then
  begin
    FManager.Free;
    FManager := nil;
  end;
  inherited Destroy;
end;
{ @end $75FB60 }

{ @routine $75FBA0 TXPFXItem_Assign }
procedure TXPFXItem.Assign(Source: TPersistent);
begin
  if Source is TXPFXItem then
  begin
    FName := TXPFXItem(Source).FName;
    SetPFXType(TXPFXItem(Source).PFXType);
    if PFXType = pfxPerlin then
      begin
        TOSWPerlinPFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWPerlinPFXManager(FManager).SetCadencer(GetCadencer);
        TOSWPerlinPFXManager(FManager).SetRenderer(GetPerlinFXRenderer);
        TOSWPerlinPFXManager(FManager).SetShareMaterialLibrary(GetMaterialLibrary);
      end
    else if PFXType = pfxFire then
      begin
        TOSWFireFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWFireFXManager(FManager).SetCadencer(GetCadencer);
        TOSWFireFXManager(FManager).SetRenderer(GetFireFXRenderer);
      end
    else if PFXType = pfxTracer then
      begin
        TXTracerFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TXTracerFXManager(FManager).SetCadencer(GetCadencer);
        TXTracerFXManager(FManager).SetRenderer(GetTracerFXRenderer);
        TXTracerFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        TXTracerFXManager(FManager).RayCastFunction := GetRayCastFunction();
      end
    else if PFXType = pfxThor then
      begin
        TOSWThorFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWThorFXManager(FManager).SetCadencer(GetCadencer);
        TOSWThorFXManager(FManager).SetRenderer(GetThorFXRenderer);
      end
    else if PFXType = pfxFountain then
      begin
        TOSWFountainFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWFountainFXManager(FManager).SetCadencer(GetCadencer);
        TOSWFountainFXManager(FManager).SetRenderer(GetFountainFXRenderer);
        TOSWFountainFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
      end
    else if PFXType = pfxTrail then
      begin
        TOSWTrailFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWTrailFXManager(FManager).SetCadencer(GetCadencer);
        TOSWTrailFXManager(FManager).SetRenderer(GetTrailFXRenderer);
        TOSWTrailFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
      end
    else if PFXType = pfxAtmosphere then
      begin
        TOSWAtmosphereFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWAtmosphereFXManager(FManager).SetCadencer(GetCadencer);
        TOSWAtmosphereFXManager(FManager).SetRenderer(GetAtmosphereFXRenderer);
      end
    else if PFXType = pfxSprite then
      begin
        TOSWSpriteFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWSpriteFXManager(FManager).SetCadencer(GetCadencer);
        TOSWSpriteFXManager(FManager).SetRenderer(GetSpriteFXRenderer);
        TOSWSpriteFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        TOSWSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).DoSpriteEndTime;
      end
    else if PFXType = pfxAnimatedSprite then
      begin
        TOSWAnimatedSpriteFXManager(FManager).Assign(TXPFXItem(Source).FManager);
        TOSWAnimatedSpriteFXManager(FManager).SetCadencer(GetCadencer);
        TOSWAnimatedSpriteFXManager(FManager).SetRenderer(GetAnimatedSpriteFXRenderer);
        TOSWAnimatedSpriteFXManager(FManager).SetMaterialLibrary(GetMaterialLibrary);
        TOSWAnimatedSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).DoAnimatedSpriteEndTime;
        TOSWAnimatedSpriteFXManager(FManager).OnFrameChanged := TXPFXCollection(Collection).DoAnimatedSpriteChangeFrame;
        TOSWAnimatedSpriteFXManager(FManager).OnEndFrameReached := TXPFXCollection(Collection).DoAnimatedSpriteEndFrame;
        TOSWAnimatedSpriteFXManager(FManager).OnStartFrameReached := TXPFXCollection(Collection).DoAnimatedSpriteStartFrame;
      end;
  end;
end;
{ @end $75FBA0 }

{ @routine $75FEC8 TXPFXItem_Clean }
procedure TXPFXItem.Clean;
begin
  if PFXType = pfxTracer then TXTracerFXManager(FManager).Clean;
end;
{ @end $75FEC8 }

{ @routine $75FEE0 TXPFXItem_LoadFromStruct }
function TXPFXItem.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Kind: TXPFXType;
begin
  Result := False;
  if not (Assigned(Node)) then Exit;
  Kind := TXPFXType(GetEnumByName(cTXPFXType, Node.ReadAsString('PFXType', ''), 0));
  if Kind <> pfxNone then
  begin
    SetPFXType(Kind);
    SetName(Node.ReadAsString('Name', FName));
    if PFXType = pfxPerlin then
      begin
        Result := TOSWPerlinPFXManager(FManager).LoadFromStruct(Node);
        TOSWPerlinPFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxFire then
      begin
        Result := TOSWFireFXManager(FManager).LoadFromStruct(Node);
        TOSWFireFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxTracer then
      begin
        Result := TXTracerFXManager(FManager).LoadFromStruct(Node);
        TXTracerFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxThor then
      begin
        Result := TOSWThorFXManager(FManager).LoadFromStruct(Node);
        TOSWThorFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxFountain then
      begin
        Result := TOSWFountainFXManager(FManager).LoadFromStruct(Node);
        TOSWFountainFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxTrail then
      begin
        Result := TOSWTrailFXManager(FManager).LoadFromStruct(Node);
        TOSWTrailFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxAtmosphere then
      begin
        Result := TOSWAtmosphereFXManager(FManager).LoadFromStruct(Node);
        TOSWAtmosphereFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxSprite then
      begin
        Result := TOSWSpriteFXManager(FManager).LoadFromStruct(Node);
        TOSWSpriteFXManager(FManager).LibManagerName := FName;
      end
    else if PFXType = pfxAnimatedSprite then
      begin
        Result := TOSWAnimatedSpriteFXManager(FManager).LoadFromStruct(Node);
        TOSWAnimatedSpriteFXManager(FManager).LibManagerName := FName;
      end;
  end;
end;
{ @end $75FEE0 }

{ @routine $760124 TXPFXItem_SaveToStruct }
function TXPFXItem.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Name', FName);
  Node.WriteAsString('PFXType', cTXPFXType[PFXType]);
  if PFXType = pfxFire then
    TOSWFireFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxPerlin then
    TOSWPerlinPFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxTracer then
    TXTracerFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxThor then
    TOSWThorFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxFountain then
    TOSWFountainFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxTrail then
    TOSWTrailFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxAtmosphere then
    TOSWAtmosphereFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxSprite then
    TOSWSpriteFXManager(FManager).SaveToStruct(Node)
  else if PFXType = pfxAnimatedSprite then
    TOSWAnimatedSpriteFXManager(FManager).SaveToStruct(Node);
end;
{ @end $760124 }

{ @routine $760260 TXPFXItem_GetMaterialLibrary }
function TXPFXItem.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  Result := TXPFXCollection(Collection).GetMaterialLibrary;
end;
{ @end $760260 }

{ @routine $76026C TXPFXItem_SetMaterialLibrary }
procedure TXPFXItem.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  if PFXType = pfxTracer then
    TXTracerFXManager(FManager).SetMaterialLibrary(Value)
  else if PFXType = pfxPerlin then
    TOSWPerlinPFXManager(FManager).SetShareMaterialLibrary(Value)
  else if PFXType = pfxFountain then
    TOSWFountainFXManager(FManager).SetMaterialLibrary(Value)
  else if PFXType = pfxTrail then
    TOSWTrailFXManager(FManager).SetMaterialLibrary(Value)
  else if PFXType = pfxSprite then
    TOSWSpriteFXManager(FManager).SetMaterialLibrary(Value)
  else if PFXType = pfxAnimatedSprite then
    TOSWAnimatedSpriteFXManager(FManager).SetMaterialLibrary(Value);
end;
{ @end $76026C }

{ @routine $760300 TXPFXItem_GetRayCastFunction }
function TXPFXItem.GetRayCastFunction: TXRayCastFunction;
begin
  Result := TXPFXCollection(Collection).RayCastFunction;
end;
{ @end $760300 }

{ @routine $760310 TXPFXItem_SetRayCastFunction }
procedure TXPFXItem.SetRayCastFunction(const Value: TXRayCastFunction);
begin
  if PFXType = pfxTracer then TXTracerFXManager(FManager).RayCastFunction := Value;
end;
{ @end $760310 }

{ @routine $760338 TXPFXItem_SetName }
procedure TXPFXItem.SetName(const Value: AnsiString);
begin
  FName := Value;
{$IFDEF CPUX86_64}
  if Collection is TXPFXCollection then
    TXPFXCollection(Collection).InvalidateNameIndex;
{$ENDIF}
  if PFXType = pfxPerlin then
    TOSWPerlinPFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxFire then
    TOSWFireFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxTracer then
    TXTracerFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxThor then
    TOSWThorFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxFountain then
    TOSWFountainFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxTrail then
    TOSWTrailFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxAtmosphere then
    TOSWAtmosphereFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxSprite then
    TOSWSpriteFXManager(FManager).LibManagerName := Value
  else if PFXType = pfxAnimatedSprite then
    TOSWAnimatedSpriteFXManager(FManager).LibManagerName := Value;
end;
{ @end $760338 }

procedure TXPFXCollection.SetItems(Index: Integer; Value: TXPFXItem);
begin
  if (Index >= 0) and (Index < Count) then inherited SetItem(Index, Value);
end;

{ @routine $760444 TXPFXCollection_GetItems }
function TXPFXCollection.GetItems(Index: Integer): TXPFXItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXPFXItem(inherited GetItem(Index))
  else Result := nil;
end;
{ @end $760444 }

procedure TXPFXCollection.SetItemsByName(Name: AnsiString; Value: TXPFXItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      SetItems(I, Value);
      Break;
    end;
end;

{$IFDEF CPUX86_64}
procedure TXPFXCollection.InvalidateNameIndex;
begin
  FNameIndexDirty := True;
  Inc(FVersion);
end;

procedure TXPFXCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
begin
  inherited Notify(Item, Action);
  FNameIndexDirty := True;
  Inc(FVersion);
end;

procedure TXPFXCollection.RebuildNameIndex;
var
  BucketCount, Mask, I, Slot: Integer;
  Item: TXPFXItem;
begin
  FNameIndexCount := Count;
  FNameIndexDirty := False;
  if Count <= 0 then
  begin
    SetLength(FNameBuckets, 0);
    Exit;
  end;
  BucketCount := 16;
  while BucketCount < Count * 2 do
    BucketCount := BucketCount shl 1;
  SetLength(FNameBuckets, BucketCount);
  for I := 0 to BucketCount - 1 do
    FNameBuckets[I] := -1;
  Mask := BucketCount - 1;
  for I := 0 to Count - 1 do
  begin
    Item := TXPFXItem(inherited GetItem(I));
    if Item <> nil then
    begin
      Slot := Integer(HashAsciiLower(Item.FName) and Cardinal(Mask));
      while FNameBuckets[Slot] <> -1 do
        Slot := (Slot + 1) and Mask;
      FNameBuckets[Slot] := I;
    end;
  end;
end;
{$ENDIF}

{ @routine $76046C TXPFXCollection_GetItemsByName }
function TXPFXCollection.GetItemsByName(Name: AnsiString): TXPFXItem;
var
  I: Integer;
{$IFDEF CPUX86_64}
  BucketCount, Mask, Slot, Idx: Integer;
  Candidate: TXPFXItem;
{$ENDIF}
begin
  Result := nil;
{$IFDEF CPUX86_64}
  if Count <= 0 then Exit;
  if FNameIndexDirty or (FNameIndexCount <> Count) or (Length(FNameBuckets) = 0) then
    RebuildNameIndex;
  BucketCount := Length(FNameBuckets);
  if BucketCount > 0 then
  begin
    Mask := BucketCount - 1;
    Slot := Integer(HashAsciiLower(Name) and Cardinal(Mask));
    for I := 0 to BucketCount - 1 do
    begin
      Idx := FNameBuckets[Slot];
      if Idx < 0 then
        Exit;
      if (Idx < Count) then
      begin
        Candidate := TXPFXItem(inherited GetItem(Idx));
        if (Candidate <> nil) and SameText(Candidate.FName, Name) then
        begin
          Result := Candidate;
          Exit;
        end;
      end;
      Slot := (Slot + 1) and Mask;
    end;
    Exit;
  end;
{$ENDIF}
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;
{ @end $76046C }

procedure TXPFXCollection.SetItemsByManager(Manager: TOSWCadenceAbleComponent; Value: TXPFXItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetItems(I).FManager = Manager then
    begin
      SetItems(I, Value);
      Break;
    end;
end;

function TXPFXCollection.GetItemsByManager(Manager: TOSWCadenceAbleComponent): TXPFXItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetItems(I).FManager = Manager then
    begin
      Result := GetItems(I);
      Break;
    end;
end;

{ @routine $7604F8 TXPFXCollection_GetCadencer }
function TXPFXCollection.GetCadencer: TOSWCadencer;
begin
  Result := FCadencer;
end;
{ @end $7604F8 }

{ @routine $7604FC TXPFXCollection_SetCadencer }
procedure TXPFXCollection.SetCadencer(Value: TOSWCadencer);
var
  I: Integer;
begin
  if Value <> FCadencer then
  begin
    FCadencer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetCadencer(FCadencer);
  end;
end;
{ @end $7604FC }

{ @routine $760534 TXPFXCollection_SetPerlinFXRenderer }
procedure TXPFXCollection.SetPerlinFXRenderer(Value: TOSWParticleFXRenderer);
var
  I: Integer;
begin
  if Value <> FPerlinFXRenderer then
  begin
    FPerlinFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetPerlinFXRenderer(FPerlinFXRenderer);
  end;
end;
{ @end $760534 }

{ @routine $76056C TXPFXCollection_SetFireFXRenderer }
procedure TXPFXCollection.SetFireFXRenderer(Value: TOSWFireFXRenderer);
var
  I: Integer;
begin
  if Value <> FFireFXRenderer then
  begin
    FFireFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetFireFXRenderer(FFireFXRenderer);
  end;
end;
{ @end $76056C }

{ @routine $7605A4 TXPFXCollection_SetTracerFXRenderer }
procedure TXPFXCollection.SetTracerFXRenderer(Value: TXTracerFXRenderer);
var
  I: Integer;
begin
  if Value <> FTracerFXRenderer then
  begin
    FTracerFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetTracerFXRenderer(FTracerFXRenderer);
  end;
end;
{ @end $7605A4 }

{ @routine $7605DC TXPFXCollection_SetThorFXRenderer }
procedure TXPFXCollection.SetThorFXRenderer(Value: TOSWThorFXRenderer);
var
  I: Integer;
begin
  if Value <> FThorFXRenderer then
  begin
    FThorFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetThorFXRenderer(FThorFXRenderer);
  end;
end;
{ @end $7605DC }

{ @routine $760614 TXPFXCollection_SetFountainFXRenderer }
procedure TXPFXCollection.SetFountainFXRenderer(Value: TOSWFountainFXRenderer);
var
  I: Integer;
begin
  if Value <> FFountainFXRenderer then
  begin
    FFountainFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetFountainFXRenderer(FFountainFXRenderer);
  end;
end;
{ @end $760614 }

{ @routine $76064C TXPFXCollection_SetTrailFXRenderer }
procedure TXPFXCollection.SetTrailFXRenderer(Value: TOSWTrailFXRenderer);
var
  I: Integer;
begin
  if Value <> FTrailFXRenderer then
  begin
    FTrailFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetTrailFXRenderer(FTrailFXRenderer);
  end;
end;
{ @end $76064C }

{ @routine $760684 TXPFXCollection_SetAtmosphereFXRenderer }
procedure TXPFXCollection.SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer);
var
  I: Integer;
begin
  if Value <> FAtmosphereFXRenderer then
  begin
    FAtmosphereFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetAtmosphereFXRenderer(FAtmosphereFXRenderer);
  end;
end;
{ @end $760684 }

{ @routine $7606BC TXPFXCollection_SetSpriteFXRenderer }
procedure TXPFXCollection.SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer);
var
  I: Integer;
begin
  if Value <> FSpriteFXRenderer then
  begin
    FSpriteFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetSpriteFXRenderer(FSpriteFXRenderer);
  end;
end;
{ @end $7606BC }

{ @routine $7606F4 TXPFXCollection_SetAnimatedSpriteFXRenderer }
procedure TXPFXCollection.SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer);
var
  I: Integer;
begin
  if Value <> FAnimatedSpriteFXRenderer then
  begin
    FAnimatedSpriteFXRenderer := Value;
    for I := 0 to Count - 1 do GetItems(I).SetAnimatedSpriteFXRenderer(FAnimatedSpriteFXRenderer);
  end;
end;
{ @end $7606F4 }

{ @routine $76072C TXPFXCollection_Create }
constructor TXPFXCollection.Create;
begin
  inherited Create(TXPFXItem);
  FEnabled := False;
  FCadencer := nil;
  FPerlinFXRenderer := nil;
  FFireFXRenderer := nil;
  FTracerFXRenderer := nil;
  FThorFXRenderer := nil;
  FFountainFXRenderer := nil;
  FTrailFXRenderer := nil;
  FAtmosphereFXRenderer := nil;
  FSpriteFXRenderer := nil;
  FAnimatedSpriteFXRenderer := nil;
  FMaterialInterface := nil;
  FRayCastFunction := nil;
{$IFDEF CPUX86_64}
  FNameIndexCount := 0;
  FNameIndexDirty := True;
{$ENDIF}
  gManagerCollection := Self;
end;
{ @end $76072C }

{ @routine $7607B4 TXPFXCollection_Destroy }
destructor TXPFXCollection.Destroy;
begin
  if gManagerCollection = Self then
    gManagerCollection := nil;
  inherited Destroy;
end;
{ @end $7607B4 }

{ @routine $7607DC TXPFXCollection_Assign }
procedure TXPFXCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXPFXCollection then
  begin
    FEnabled := False;
    SetCadencer(TXPFXCollection(Source).GetCadencer);
    SetPerlinFXRenderer(TXPFXCollection(Source).PerlinFXRenderer);
    SetFireFXRenderer(TXPFXCollection(Source).FireFXRenderer);
    SetTracerFXRenderer(TXPFXCollection(Source).TracerFXRenderer);
    SetThorFXRenderer(TXPFXCollection(Source).ThorFXRenderer);
    SetFountainFXRenderer(TXPFXCollection(Source).FountainFXRenderer);
    SetTrailFXRenderer(TXPFXCollection(Source).TrailFXRenderer);
    SetAtmosphereFXRenderer(TXPFXCollection(Source).AtmosphereFXRenderer);
    SetSpriteFXRenderer(TXPFXCollection(Source).SpriteFXRenderer);
    SetAnimatedSpriteFXRenderer(TXPFXCollection(Source).AnimatedSpriteFXRenderer);
    SetMatLibraryInterface(TXPFXCollection(Source).MaterialInterface);
    SetRayCastFunction(TXPFXCollection(Source).RayCastFunction);
  end;
end;
{ @end $7607DC }

{ @routine $76088C TXPFXCollection_Add }
function TXPFXCollection.Add: TXPFXItem;
begin
  Result := inherited Add as TXPFXItem;
end;
{ @end $76088C }

function TXPFXCollection.FindItemID(ID: Integer): TXPFXItem;
begin
  Result := inherited FindItemID(ID) as TXPFXItem;
end;

function TXPFXCollection.IsPerlinExist(const Name: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Name);
  Result := Assigned(Item) and (Item.PFXType = pfxPerlin);
end;

{ @routine $7608A4 TXPFXCollection_IsFireExist }
function TXPFXCollection.IsFireExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxFire);
end;
{ @end $7608A4 }

{ @routine $7608C4 TXPFXCollection_IsTracerExist }
function TXPFXCollection.IsTracerExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxTracer);
end;
{ @end $7608C4 }

{ @routine $7608E4 TXPFXCollection_IsThorExist }
function TXPFXCollection.IsThorExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxThor);
end;
{ @end $7608E4 }

{ @routine $760904 TXPFXCollection_IsFountainExist }
function TXPFXCollection.IsFountainExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxFountain);
end;
{ @end $760904 }

{ @routine $760924 TXPFXCollection_IsTrailExist }
function TXPFXCollection.IsTrailExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxTrail);
end;
{ @end $760924 }

{ @routine $760944 TXPFXCollection_IsAtmosphereExist }
function TXPFXCollection.IsAtmosphereExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxAtmosphere);
end;
{ @end $760944 }

{ @routine $760964 TXPFXCollection_IsSpriteExist }
function TXPFXCollection.IsSpriteExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxSprite);
end;
{ @end $760964 }

{ @routine $760984 TXPFXCollection_IsAnimatedSpriteExist }
function TXPFXCollection.IsAnimatedSpriteExist(const Managername: AnsiString): Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetItemsByName(Managername);
  Result := Assigned(Item) and (Item.PFXType = pfxAnimatedSprite);
end;
{ @end $760984 }

{ @routine $7609A4 TXPFXCollection_GetOrCreateEffect }
function TXPFXCollection.GetOrCreateEffect(Owner: TOSWBaseSceneObject; const ManagerName, Key: AnsiString): TOSWObjectEffect;
var
  Item: TXPFXItem;
begin
  Result := nil;
  if FEnabled and Assigned(Owner) then
  begin
    Item := GetItemsByName(ManagerName);
    if Assigned(Item) then
    begin
      if Item.PFXType = pfxPerlin then
        begin
          Result := GetOrCreateSourcePFX(Owner, Key);
          TOSWSourcePFXEffect(Result).SetManager(TOSWPerlinPFXManager(Item.FManager));
        end
      else if Item.PFXType = pfxFire then
        begin
          Result := GetOrCreateFireFX(Owner, Key);
          TOSWBFireFX(Result).SetManager(TOSWFireFXManager(Item.FManager));
        end
      else if Item.PFXType = pfxTracer then
        begin
          Result := GetOrCreateTracerFX(Owner, Key);
          if TXTracerFX(Result).GetManager = nil then TXTracerFXManager(Item.FManager).SetupTracerFX(TXTracerFX(Result));
        end
      else if Item.PFXType = pfxThor then
        begin
          Result := GetOrCreateThorFX(Owner, Key);
          TOSWBThorFX(Result).SetManager(TOSWThorFXManager(Item.FManager));
          TOSWBThorFX(Result).OnCalcPoint := DoThorCalcPoint;
        end
      else if Item.PFXType = pfxFountain then
        begin
          Result := GetOrCreateFountainFX(Owner, Key);
          TOSWBFountainFX(Result).SetManager(TOSWFountainFXManager(Item.FManager));
          TOSWBFountainFX(Result).OnRayCast := DoFountainCalcFloor;
        end
      else if Item.PFXType = pfxTrail then
        begin
          Result := GetOrCreateTrailFX(Owner, Key);
          TOSWBTrailFX(Result).SetManager(TOSWTrailFXManager(Item.FManager));
        end
      else if Item.PFXType = pfxAtmosphere then
        begin
          Result := GetOrCreateAtmosphereFX(Owner, Key);
          TOSWBAtmosphereFX(Result).SetManager(TOSWAtmosphereFXManager(Item.FManager));
        end
      else if Item.PFXType = pfxSprite then
        begin
          Result := GetOrCreateSpriteFX(Owner, Key);
          TOSWBSpriteFX(Result).SetManager(TOSWSpriteFXManager(Item.FManager));
        end
      else if Item.PFXType = pfxAnimatedSprite then
        begin
          Result := GetOrCreateAnimatedSpriteFX(Owner, Key);
          TOSWBAnimatedSpriteFX(Result).SetManager(TOSWAnimatedSpriteFXManager(Item.FManager));
        end;
    end;
  end;
end;
{ @end $7609A4 }

{ @routine $760B5C TXPFXCollection_DeleteEffect }
procedure TXPFXCollection.DeleteEffect(Owner: TOSWBaseSceneObject; const ManagerName, Key: AnsiString);
var
  Item: TXPFXItem;
  Effect: TOSWObjectEffect;
begin
  if not Assigned(Owner) then Exit;
  Item := GetItemsByName(ManagerName);
  if Assigned(Item) then
  begin
    if Item.PFXType = pfxPerlin then
      begin
        Effect := GetSourcePFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxFire then
      begin
        Effect := GetFireFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxTracer then
      begin
        Effect := GetTracerFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxThor then
      begin
        Effect := GetThorFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxFountain then
      begin
        Effect := GetFountainFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxTrail then
      begin
        Effect := GetTrailFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxAtmosphere then
      begin
        Effect := GetAtmosphereFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxSprite then
      begin
        Effect := GetSpriteFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end
    else if Item.PFXType = pfxAnimatedSprite then
      begin
        Effect := GetAnimatedSpriteFX(Owner, Key);
        if Assigned(Effect) then Effect.Free;
      end;
  end;
end;
{ @end $760B5C }

{ @routine $760CB8 TXPFXCollection_Clean }
procedure TXPFXCollection.Clean;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do GetItems(I).Clean;
end;
{ @end $760CB8 }

procedure TXPFXCollection.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(Path) then
  begin
    Stream := CreateFileStream(Path, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXPFXCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    try
      for I := 0 to Count - 1 do
        GetItems(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
      Parser.SaveToStream(Stream);
    finally
      Parser.Free;
    end;
  end;
end;

{ @routine $760CE4 TXPFXCollection_LoadFromFile }
procedure TXPFXCollection.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $760CE4 }

{ @routine $760D44 TXPFXCollection_LoadFromStream }
procedure TXPFXCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    Clear;
    for I := 0 to Parser.GetCount - 1 do Add.LoadFromStruct(Parser.GetSection(I));
  finally
    Parser.Free;
  end;
{$IFDEF CPUX86_64}
  FNameIndexDirty := True;
{$ENDIF}
end;
{ @end $760D44 }

{ @routine $760DA4 TXPFXCollection_SetMatLibraryInterface }
procedure TXPFXCollection.SetMatLibraryInterface(Value: TXMaterialLibraryInterface);
var
  I: Integer;
begin
  if Value <> FMaterialInterface then
  begin
    FMaterialInterface := Value;
    for I := 0 to Count - 1 do GetItems(I).SetMaterialLibrary(GetMaterialLibrary);
  end;
end;
{ @end $760DA4 }

{ @routine $760DE4 TXPFXCollection_GetMaterialLibrary }
function TXPFXCollection.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  if Assigned(FMaterialInterface) then Result := FMaterialInterface.MaterialLibrary
  else Result := nil;
end;
{ @end $760DE4 }

{ @routine $760DF4 TXPFXCollection_SetRayCastFunction }
procedure TXPFXCollection.SetRayCastFunction(const Value: TXRayCastFunction);
var
  I: Integer;
begin
  if (TMethod(Value).Code <> TMethod(FRayCastFunction).Code) or
     (TMethod(Value).Data <> TMethod(FRayCastFunction).Data) then
  begin
    FRayCastFunction := Value;
    for I := 0 to Count - 1 do GetItems(I).SetRayCastFunction(Value);
  end;
end;
{ @end $760DF4 }

{ @routine $760E40 TXPFXCollection_DoThorCalcPoint }
procedure TXPFXCollection.DoThorCalcPoint(Sender: TObject; PointNo: Integer; var X, Y, Z: Single);
var
  GameOwner: TPersistent;
  SavedX, SavedY, SavedZ: Single;
  SavedSender, SavedPoint, SavedLimit: PtrInt;
begin
  if Assigned(Sender) and (TOSWBThorFX(Sender).FOnCalcPointState <> '') and
     Assigned(TOSWBThorFX(Sender).FOwner) and Assigned(TOSWBThorFX(Sender).FManager) then
  begin
    GameOwner := TOSWBThorFX(Sender).FOwner.Owner;
    if (GameOwner is TXGameObject) and TXGameObject(GameOwner).GetStateMachineEnabled then
    begin
      SavedX := gFloatRegister0;
      SavedY := gFloatRegister1;
      SavedZ := gFloatRegister2;
      SavedSender := gIntRegister0;
      SavedPoint := gIntRegister1;
      SavedLimit := gIntRegister2;
      {$IFDEF CPUX86_64}
      gIntRegister0 := ScriptObjToHandle(Sender);
      {$ELSE}
      gIntRegister0 := PtrInt(Sender);
      {$ENDIF}
      gIntRegister1 := PointNo;
      gIntRegister2 := TOSWBThorFX(Sender).FManager.FMaxPoints;
      TXGameObject(GameOwner).DirectExecuteState(TOSWBThorFX(Sender).FOnCalcPointState);
      X := gFloatRegister0;
      Y := gFloatRegister1;
      Z := gFloatRegister2;
      gFloatRegister0 := SavedX;
      gFloatRegister1 := SavedY;
      gFloatRegister2 := SavedZ;
      gIntRegister0 := SavedSender;
      gIntRegister1 := SavedPoint;
      gIntRegister2 := SavedLimit;
    end;
  end;
end;
{ @end $760E40 }

{ @routine $760F50 TXPFXCollection_DoFountainCalcFloor }
procedure TXPFXCollection.DoFountainCalcFloor(Sender: TObject; Particle: PParticle; var Height: Single);
var
  GameOwner: TOSWBaseSceneObject;
  Position: TAffineVector;
begin
  if Assigned(FRayCastFunction) and Assigned(Sender) and Assigned(Particle) and
     Assigned(TOSWBFountainFX(Sender).FOwner) and
     (TOSWBFountainFX(Sender).FOwner.Owner is TOSWBaseSceneObject) then
  begin
    GameOwner := TOSWBaseSceneObject(TOSWBFountainFX(Sender).FOwner.Owner);
    Position := GameOwner.LocalToAbsolute(Particle^.Position);
    FRayCastFunction(Position[0], Position[2], Height);
  end;
end;
{ @end $760F50 }

{ @routine $760F94 TXPFXCollection_DoSpriteEndTime }
procedure TXPFXCollection.DoSpriteEndTime(Sender: TObject);
var
  GameOwner: TPersistent;
begin
  if not Assigned(Sender) then Exit;
  with TOSWSprite(Sender) do
    if Assigned(FSpatialData) and (TOSWBSpriteFX(FSpatialData).FOnEndTimeState <> '') and
       Assigned(TOSWBSpriteFX(FSpatialData).FOwner) then
    begin
      GameOwner := TOSWBSpriteFX(FSpatialData).FOwner.Owner;
      if (GameOwner is TXGameObject) and TXGameObject(GameOwner).GetStateMachineEnabled then
        TXGameObject(GameOwner).DirectExecuteState(TOSWBSpriteFX(FSpatialData).FOnEndTimeState);
    end;
end;
{ @end $760F94 }

{ @routine $760FDC TXPFXCollection_DoAnimatedSpriteEndTime }
procedure TXPFXCollection.DoAnimatedSpriteEndTime(Sender: TObject);
var
  GameOwner: TPersistent;
begin
  if not Assigned(Sender) then Exit;
  with TOSWAnimatedSprite(Sender) do
    if Assigned(FSpatialData) and (TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeState <> '') and
       Assigned(TOSWBAnimatedSpriteFX(FSpatialData).FOwner) then
    begin
      GameOwner := TOSWBAnimatedSpriteFX(FSpatialData).FOwner.Owner;
      if (GameOwner is TXGameObject) and TXGameObject(GameOwner).GetStateMachineEnabled then
        TXGameObject(GameOwner).DirectExecuteState(TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeState);
    end;
end;
{ @end $760FDC }

{ @routine $761024 TXPFXCollection_DoAnimatedSpriteChangeFrame }
procedure TXPFXCollection.DoAnimatedSpriteChangeFrame(Sender: TObject);
var
  GameOwner: TPersistent;
begin
  if not Assigned(Sender) then Exit;
  with TOSWAnimatedSprite(Sender) do
    if Assigned(FSpatialData) and (TOSWBAnimatedSpriteFX(FSpatialData).FOnFrameState <> '') and
       Assigned(TOSWBAnimatedSpriteFX(FSpatialData).FOwner) then
    begin
      GameOwner := TOSWBAnimatedSpriteFX(FSpatialData).FOwner.Owner;
      if (GameOwner is TXGameObject) and TXGameObject(GameOwner).GetStateMachineEnabled then
        TXGameObject(GameOwner).DirectExecuteState(TOSWBAnimatedSpriteFX(FSpatialData).FOnFrameState);
    end;
end;
{ @end $761024 }

{ @routine $76106C TXPFXCollection_DoAnimatedSpriteEndFrame }
procedure TXPFXCollection.DoAnimatedSpriteEndFrame(Sender: TObject);
var
  GameOwner: TPersistent;
begin
  if not Assigned(Sender) then Exit;
  with TOSWAnimatedSprite(Sender) do
    if Assigned(FSpatialData) and (TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameState <> '') and
       Assigned(TOSWBAnimatedSpriteFX(FSpatialData).FOwner) then
    begin
      GameOwner := TOSWBAnimatedSpriteFX(FSpatialData).FOwner.Owner;
      if (GameOwner is TXGameObject) and TXGameObject(GameOwner).GetStateMachineEnabled then
        TXGameObject(GameOwner).DirectExecuteState(TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameState);
    end;
end;
{ @end $76106C }

{ @routine $7610B4 TXPFXCollection_DoAnimatedSpriteStartFrame }
procedure TXPFXCollection.DoAnimatedSpriteStartFrame(Sender: TObject);
var
  GameOwner: TPersistent;
begin
  if not Assigned(Sender) then Exit;
  with TOSWAnimatedSprite(Sender) do
    if Assigned(FSpatialData) and (TOSWBAnimatedSpriteFX(FSpatialData).FOnStartFrameState <> '') and
       Assigned(TOSWBAnimatedSpriteFX(FSpatialData).FOwner) then
    begin
      GameOwner := TOSWBAnimatedSpriteFX(FSpatialData).FOwner.Owner;
      if (GameOwner is TXGameObject) and TXGameObject(GameOwner).GetStateMachineEnabled then
        TXGameObject(GameOwner).DirectExecuteState(TOSWBAnimatedSpriteFX(FSpatialData).FOnStartFrameState);
    end;
end;
{ @end $7610B4 }

{ @routine $7610FC TXPFXLibSource_SetSourceData }
procedure TXPFXLibSource.SetSourceData(Value: TOSWSourcePFXEffect);
begin
  if Assigned(Value) then SourceData.AssignData(Value);
end;
{ @end $7610FC }

{ @routine $76110C TXPFXLibSource_SetFireData }
procedure TXPFXLibSource.SetFireData(Value: TOSWBFireFX);
begin

end;
{ @end $76110C }

{ @routine $761110 TXPFXLibSource_SetTracerData }
procedure TXPFXLibSource.SetTracerData(Value: TXTracerFX);
begin

end;
{ @end $761110 }

{ @routine $761114 TXPFXLibSource_SetThorData }
procedure TXPFXLibSource.SetThorData(Value: TOSWBThorFX);
begin
  if Assigned(Value) then ThorData.AssignData(Value);
end;
{ @end $761114 }

{ @routine $761124 TXPFXLibSource_SetFountainData }
procedure TXPFXLibSource.SetFountainData(Value: TOSWBFountainFX);
begin
  if Assigned(Value) then FountainData.AssignData(Value);
end;
{ @end $761124 }

{ @routine $761134 TXPFXLibSource_SetTrailData }
procedure TXPFXLibSource.SetTrailData(Value: TOSWBTrailFX);
begin
  if Assigned(Value) then TrailData.AssignData(Value);
end;
{ @end $761134 }

{ @routine $761144 TXPFXLibSource_SetAtmosphereData }
procedure TXPFXLibSource.SetAtmosphereData(Value: TOSWBAtmosphereFX);
begin
  if Assigned(Value) then AtmosphereData.AssignData(Value);
end;
{ @end $761144 }

{ @routine $761154 TXPFXLibSource_SetSpriteData }
procedure TXPFXLibSource.SetSpriteData(Value: TOSWBSpriteFX);
begin
  if Assigned(Value) then SpriteData.AssignData(Value);
end;
{ @end $761154 }

{ @routine $761164 TXPFXLibSource_SetAnimatedSpriteData }
procedure TXPFXLibSource.SetAnimatedSpriteData(Value: TOSWBAnimatedSpriteFX);
begin
  if Assigned(Value) then AnimatedSpriteData.AssignData(Value);
end;
{ @end $761164 }

{ @routine $761174 TXPFXLibSource_GetPFXItem }
function TXPFXLibSource.GetPFXItem: TXPFXItem;
begin
  Result := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByName(LibManagerName);
end;
{ @end $761174 }

{ @routine $761184 TXPFXLibSource_SetPFXItem }
procedure TXPFXLibSource.SetPFXItem(Item: TXPFXItem);
begin
  if Assigned(Item) then LibManagerName := Item.FName
  else LibManagerName := '';
end;
{ @end $761184 }

{ @routine $7611A8 TXPFXLibSource_GetLibManagerIndex }
function TXPFXLibSource.GetLibManagerIndex: Integer;
var
  Manager: TXPFXItem;
begin
  Manager := GetPFXItem;
  if Assigned(Manager) then Result := Manager.Index
  else Result := -1;
end;
{ @end $7611A8 }

{ @routine $7611BC TXPFXLibSource_SetLibManagerIndex }
procedure TXPFXLibSource.SetLibManagerIndex(Index: Integer);
var
  Item: TXPFXItem;
begin
  Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItems(Index);
  if Assigned(Item) then LibManagerName := Item.FName
  else LibManagerName := '';
end;
{ @end $7611BC }

{ @routine $7611EC TXPFXLibSource_SetLibSourceName }
procedure TXPFXLibSource.SetLibSourceName(const Value: AnsiString);
begin
  SourceData.SetName(Value);
  FireData.SetName(Value);
  TracerData.SetName(Value);
  ThorData.SetName(Value);
  ThorData.SetName(Value);
  FountainData.SetName(Value);
  FountainData.SetName(Value);
  TrailData.SetName(Value);
  AtmosphereData.SetName(Value);
  SpriteData.SetName(Value);
  AnimatedSpriteData.SetName(Value);
  SourceName := Value;
{$IFDEF CPUX86_64}
  if Collection is TXPFXSourceLibrary then
    TXPFXSourceLibrary(Collection).InvalidateNameIndex;
{$ENDIF}
end;
{ @end $7611EC }

{ @routine $761270 TXPFXLibSource_Create }
constructor TXPFXLibSource.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FSourceData := TOSWSourcePFXEffect.Create(nil);
  FFireData := TOSWBFireFX.Create(nil);
  FTracerData := TXTracerFX.Create(nil);
  FThorData := TOSWBThorFX.Create(nil);
  if Assigned(Collection) and Assigned(TXPFXSourceLibrary(Collection).PFXCollection) then
    ThorData.OnCalcPoint := TXPFXSourceLibrary(Collection).PFXCollection.DoThorCalcPoint;
  FFountainData := TOSWBFountainFX.Create(nil);
  if Assigned(Collection) and Assigned(TXPFXSourceLibrary(Collection).PFXCollection) then
    FountainData.OnRayCast := TXPFXSourceLibrary(Collection).PFXCollection.DoFountainCalcFloor;
  FTrailData := TOSWBTrailFX.Create(nil);
  FAtmosphereData := TOSWBAtmosphereFX.Create(nil);
  FSpriteData := TOSWBSpriteFX.Create(nil);
  FAnimatedSpriteData := TOSWBAnimatedSpriteFX.Create(nil);
  LibManagerName := '';
  if Assigned(Collection) then
  begin
    SourceID := Collection.Count;
    SetLibSourceName(Format('LibSourceName%d', [Collection.Count]));
  end
  else
  begin
    SourceID := 0;
    SetLibSourceName('LibSourceName0');
  end;
end;
{ @end $761270 }

{ @routine $7613FC TXPFXLibSource_Destroy }
destructor TXPFXLibSource.Destroy;
begin
  SourceData.Free;
  FireData.Free;
  TracerData.Free;
  ThorData.Free;
  FountainData.Free;
  TrailData.Free;
  AtmosphereData.Free;
  SpriteData.Free;
  AnimatedSpriteData.Free;
  inherited Destroy;
end;
{ @end $7613FC }

{ @routine $76147C TXPFXLibSource_Assign }
procedure TXPFXLibSource.Assign(Source: TPersistent);
begin
  if Source is TXPFXLibSource then
  begin
    SetSourceData(TXPFXLibSource(Source).SourceData);
    SetFireData(TXPFXLibSource(Source).FireData);
    SetTracerData(TXPFXLibSource(Source).TracerData);
    SetThorData(TXPFXLibSource(Source).ThorData);
    SetFountainData(TXPFXLibSource(Source).FountainData);
    SetTrailData(TXPFXLibSource(Source).TrailData);
    SetAtmosphereData(TXPFXLibSource(Source).AtmosphereData);
    SetSpriteData(TXPFXLibSource(Source).SpriteData);
    SetAnimatedSpriteData(TXPFXLibSource(Source).AnimatedSpriteData);
    LibManagerName := TXPFXLibSource(Source).LibManagerName;
    SourceID := TXPFXLibSource(Source).SourceID;
    SetLibSourceName(TXPFXLibSource(Source).SourceName);
  end;
end;
{ @end $76147C }

function TXPFXLibSource.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Node.WriteAsString('LibManagerName', LibManagerName);
  Node.WriteAsInteger('LibSourceID', SourceID);
  Node.WriteAsString('LibSourceName', SourceName);
  if IsPerlin then SourceData.SaveToStruct(Node.AddChild('source'))
  else if IsFire then FireData.SaveToStruct(Node.AddChild('fire'))
  else if IsTracer then TracerData.SaveToStruct(Node.AddChild('tracer'))
  else if IsThor then ThorData.SaveToStruct(Node.AddChild('thor'))
  else if IsFountain then FountainData.SaveToStruct(Node.AddChild('fountain'))
  else if IsTrail then TrailData.SaveToStruct(Node.AddChild('trail'))
  else if IsAtmosphere then AtmosphereData.SaveToStruct(Node.AddChild('atmosphere'))
  else if IsSprite then SpriteData.SaveToStruct(Node.AddChild('sprite'))
  else if IsAnimatedSprite then AnimatedSpriteData.SaveToStruct(Node.AddChild('animatedsprite'));
end;

{ @routine $761510 TXPFXLibSource_LoadFromStruct }
function TXPFXLibSource.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  if Node.GetChild('source') = nil then SourceData.LoadFromStruct(Node)
  else SourceData.LoadFromStruct(Node.GetChild('source'));
  FireData.LoadFromStruct(Node.GetChild('fire'));
  TracerData.LoadFromStruct(Node.GetChild('tracer'));
  ThorData.LoadFromStruct(Node.GetChild('thor'));
  FountainData.LoadFromStruct(Node.GetChild('fountain'));
  TrailData.LoadFromStruct(Node.GetChild('trail'));
  AtmosphereData.LoadFromStruct(Node.GetChild('atmosphere'));
  SpriteData.LoadFromStruct(Node.GetChild('sprite'));
  AnimatedSpriteData.LoadFromStruct(Node.GetChild('animatedsprite'));
  LibManagerName := Node.ReadAsString('LibManagerName', '');
  SourceID := Node.ReadAsInteger('LibSourceID', 0);
  SetLibSourceName(Node.ReadAsString('LibSourceName', ''));
end;
{ @end $761510 }

{$IFDEF CPUX86_64}
function TXPFXLibSource.GetPFXItemFast: TXPFXItem;
var
  Col: TXPFXCollection;
begin
  Col := TXPFXSourceLibrary(Collection).PFXCollection;
  if (Col <> nil) and (FCachedPFXCollection = Col) and
     (FCachedPFXVersion = Col.FVersion) and (FCachedPFXName = FLibManagerName) then
  begin
    Result := FCachedPFXItem;
    Exit;
  end;
  if Col <> nil then
  begin
    Result := Col.GetItemsByName(FLibManagerName);
    FCachedPFXCollection := Col;
    FCachedPFXVersion := Col.FVersion;
    FCachedPFXName := FLibManagerName;
    FCachedPFXItem := Result;
  end
  else
  begin
    Result := nil;
    FCachedPFXCollection := nil;
    FCachedPFXItem := nil;
  end;
end;

procedure TXPFXLibSource.SetupEffectWithItem(Effect: TOSWObjectEffect; Item: TXPFXItem);
begin
  if Assigned(Item) then
  begin
    if (Item.PFXType = pfxPerlin) and (Effect is TOSWSourcePFXEffect) then
      begin
        TOSWSourcePFXEffect(Effect).SetManager(TOSWPerlinPFXManager(Item.FManager));
        TOSWSourcePFXEffect(Effect).AssignData(SourceData);
      end
    else if (Item.PFXType = pfxFire) and (Effect is TOSWBFireFX) then
      begin
        TOSWBFireFX(Effect).SetManager(TOSWFireFXManager(Item.FManager));
      end
    else if (Item.PFXType = pfxTracer) and (Effect is TXTracerFX) then
      begin
        TXTracerFXManager(Item.FManager).SetupTracerFX(TXTracerFX(Effect));
      end
    else if (Item.PFXType = pfxThor) and (Effect is TOSWBThorFX) then
      begin
        TOSWBThorFX(Effect).SetManager(TOSWThorFXManager(Item.FManager));
        TOSWBThorFX(Effect).AssignData(ThorData);
      end
    else if (Item.PFXType = pfxFountain) and (Effect is TOSWBFountainFX) then
      begin
        TOSWBFountainFX(Effect).SetManager(TOSWFountainFXManager(Item.FManager));
        TOSWBFountainFX(Effect).AssignData(FountainData);
      end
    else if (Item.PFXType = pfxTrail) and (Effect is TOSWBTrailFX) then
      begin
        TOSWBTrailFX(Effect).SetManager(TOSWTrailFXManager(Item.FManager));
        TOSWBTrailFX(Effect).AssignData(TrailData);
      end
    else if (Item.PFXType = pfxAtmosphere) and (Effect is TOSWBAtmosphereFX) then
      begin
        TOSWBAtmosphereFX(Effect).SetManager(TOSWAtmosphereFXManager(Item.FManager));
        TOSWBAtmosphereFX(Effect).AssignData(AtmosphereData);
      end
    else if (Item.PFXType = pfxSprite) and (Effect is TOSWBSpriteFX) then
      begin
        TOSWBSpriteFX(Effect).SetManager(TOSWSpriteFXManager(Item.FManager));
        TOSWBSpriteFX(Effect).AssignData(SpriteData);
      end
    else if (Item.PFXType = pfxAnimatedSprite) and (Effect is TOSWBAnimatedSpriteFX) then
      begin
        TOSWBAnimatedSpriteFX(Effect).SetManager(TOSWAnimatedSpriteFXManager(Item.FManager));
        TOSWBAnimatedSpriteFX(Effect).AssignData(AnimatedSpriteData);
      end;
  end;
end;
{$ENDIF}

{ @routine $76176C TXPFXLibSource_SetupEffect }
procedure TXPFXLibSource.SetupEffect(Effect: TOSWObjectEffect);
var
  Item: TXPFXItem;
begin
  Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByName(LibManagerName);
{$IFDEF CPUX86_64}
  SetupEffectWithItem(Effect, Item);
{$ELSE}
  if Assigned(Item) then
  begin
    if (Item.PFXType = pfxPerlin) and (Effect is TOSWSourcePFXEffect) then
      begin
        TOSWSourcePFXEffect(Effect).SetManager(TOSWPerlinPFXManager(Item.FManager));
        TOSWSourcePFXEffect(Effect).AssignData(SourceData);
      end
    else if (Item.PFXType = pfxFire) and (Effect is TOSWBFireFX) then
      begin
        TOSWBFireFX(Effect).SetManager(TOSWFireFXManager(Item.FManager));
      end
    else if (Item.PFXType = pfxTracer) and (Effect is TXTracerFX) then
      begin
        TXTracerFXManager(Item.FManager).SetupTracerFX(TXTracerFX(Effect));
      end
    else if (Item.PFXType = pfxThor) and (Effect is TOSWBThorFX) then
      begin
        TOSWBThorFX(Effect).SetManager(TOSWThorFXManager(Item.FManager));
        TOSWBThorFX(Effect).AssignData(ThorData);
      end
    else if (Item.PFXType = pfxFountain) and (Effect is TOSWBFountainFX) then
      begin
        TOSWBFountainFX(Effect).SetManager(TOSWFountainFXManager(Item.FManager));
        TOSWBFountainFX(Effect).AssignData(FountainData);
      end
    else if (Item.PFXType = pfxTrail) and (Effect is TOSWBTrailFX) then
      begin
        TOSWBTrailFX(Effect).SetManager(TOSWTrailFXManager(Item.FManager));
        TOSWBTrailFX(Effect).AssignData(TrailData);
      end
    else if (Item.PFXType = pfxAtmosphere) and (Effect is TOSWBAtmosphereFX) then
      begin
        TOSWBAtmosphereFX(Effect).SetManager(TOSWAtmosphereFXManager(Item.FManager));
        TOSWBAtmosphereFX(Effect).AssignData(AtmosphereData);
      end
    else if (Item.PFXType = pfxSprite) and (Effect is TOSWBSpriteFX) then
      begin
        TOSWBSpriteFX(Effect).SetManager(TOSWSpriteFXManager(Item.FManager));
        TOSWBSpriteFX(Effect).AssignData(SpriteData);
      end
    else if (Item.PFXType = pfxAnimatedSprite) and (Effect is TOSWBAnimatedSpriteFX) then
      begin
        TOSWBAnimatedSpriteFX(Effect).SetManager(TOSWAnimatedSpriteFXManager(Item.FManager));
        TOSWBAnimatedSpriteFX(Effect).AssignData(AnimatedSpriteData);
      end;
  end;
{$ENDIF}
end;
{ @end $76176C }

{ @routine $761960 TXPFXLibSource_GetOrCreateEffect }
function TXPFXLibSource.GetOrCreateEffect(Owner: TOSWBaseSceneObject; const Key: AnsiString): TOSWObjectEffect;
var
  Item: TXPFXItem;
begin
  if not Assigned(Owner) then
  begin
    Result := nil;
    Exit;
  end;
{$IFDEF CPUX86_64}
  Item := GetPFXItemFast;
{$ELSE}
  Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByName(LibManagerName);
{$ENDIF}
  if Assigned(Item) and (Item.PFXType = pfxPerlin) then
    Result := GetOrCreateSourcePFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxFire) then
    Result := GetOrCreateFireFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxTracer) then
    Result := GetTracerFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxThor) then
    Result := GetOrCreateThorFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxFountain) then
    Result := GetOrCreateFountainFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxTrail) then
    Result := GetOrCreateTrailFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxAtmosphere) then
    Result := GetOrCreateAtmosphereFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxSprite) then
    Result := GetOrCreateSpriteFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxAnimatedSprite) then
    Result := GetOrCreateAnimatedSpriteFX(Owner, Key)
  else Result := nil;
{$IFDEF CPUX86_64}
  if Assigned(Result) then SetupEffectWithItem(Result, Item);
{$ELSE}
  if Assigned(Result) then SetupEffect(Result);
{$ENDIF}
end;
{ @end $761960 }

function TXPFXLibSource.GetEffect(Owner: TOSWBaseSceneObject; const Key: AnsiString): TOSWObjectEffect;
var
  Item: TXPFXItem;
begin
  Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByName(LibManagerName);
  if Assigned(Item) and (Item.PFXType = pfxPerlin) then
    Result := GetSourcePFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxFire) then
    Result := GetFireFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxTracer) then
    Result := GetTracerFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxThor) then
    Result := GetThorFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxFountain) then
    Result := GetFountainFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxTrail) then
    Result := GetTrailFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxAtmosphere) then
    Result := GetAtmosphereFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxSprite) then
    Result := GetSpriteFX(Owner, Key)
  else if Assigned(Item) and (Item.PFXType = pfxAnimatedSprite) then
    Result := GetAnimatedSpriteFX(Owner, Key)
  else Result := nil;
end;

function TXPFXLibSource.IsPerlin: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxPerlin);
end;

function TXPFXLibSource.IsFire: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxFire);
end;

function TXPFXLibSource.IsTracer: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxTracer);
end;

function TXPFXLibSource.IsThor: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxThor);
end;

function TXPFXLibSource.IsFountain: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxFountain);
end;

function TXPFXLibSource.IsTrail: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxTrail);
end;

function TXPFXLibSource.IsAtmosphere: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxAtmosphere);
end;

function TXPFXLibSource.IsSprite: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxSprite);
end;

function TXPFXLibSource.IsAnimatedSprite: Boolean;
var
  Item: TXPFXItem;
begin
  Item := GetPFXItem;
  Result := Assigned(Item) and (Item.PFXType = pfxAnimatedSprite);
end;

procedure TXPFXLibSource.AssignData(Effect: TOSWObjectEffect);
var
  Item: TXPFXItem;
begin
  if Effect is TOSWSourcePFXEffect then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWSourcePFXEffect(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      SourceData.SetManager(TOSWPerlinPFXManager(Item.FManager));
      SourceData.AssignData(Effect);
    end;
  end
  else if Effect is TOSWBFireFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBFireFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      FireData.SetManager(TOSWFireFXManager(Item.FManager));
    end;
  end
  else if Effect is TXTracerFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TXTracerFX(Effect).GetManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      TXTracerFXManager(Item.FManager).SetupTracerFX(TXTracerFX(Effect));
    end;
  end
  else if Effect is TOSWBThorFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBThorFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      ThorData.SetManager(TOSWThorFXManager(Item.FManager));
      ThorData.AssignData(Effect);
    end;
  end
  else if Effect is TOSWBFountainFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBFountainFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      FountainData.SetManager(TOSWFountainFXManager(Item.FManager));
      FountainData.AssignData(Effect);
    end;
  end
  else if Effect is TOSWBTrailFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBTrailFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      TrailData.SetManager(TOSWTrailFXManager(Item.FManager));
      TrailData.AssignData(Effect);
    end;
  end
  else if Effect is TOSWBAtmosphereFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBAtmosphereFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      AtmosphereData.SetManager(TOSWAtmosphereFXManager(Item.FManager));
      AtmosphereData.AssignData(Effect);
    end;
  end
  else if Effect is TOSWBSpriteFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBSpriteFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      SpriteData.SetManager(TOSWSpriteFXManager(Item.FManager));
      SpriteData.AssignData(Effect);
    end;
  end
  else if Effect is TOSWBAnimatedSpriteFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.GetItemsByManager(TOSWBAnimatedSpriteFX(Effect).FManager);
    if Assigned(Item) then
    begin
      SetPFXItem(Item);
      AnimatedSpriteData.SetManager(TOSWAnimatedSpriteFXManager(Item.FManager));
      AnimatedSpriteData.AssignData(Effect);
    end;
  end;
end;

function TXPFXLibSource.GetEffectData: TOSWObjectEffect;
begin
  if IsPerlin then Result := SourceData
  else if IsFire then Result := FireData
  else if IsTracer then Result := TracerData
  else if IsThor then Result := ThorData
  else if IsFountain then Result := FountainData
  else if IsTrail then Result := TrailData
  else if IsAtmosphere then Result := AtmosphereData
  else if IsSprite then Result := SpriteData
  else if IsAnimatedSprite then Result := AnimatedSpriteData
  else Result := nil;
end;

function TXPFXLibSource.GetEffectClass: TOSWObjectEffectClass;
var
  Effect: TOSWObjectEffect;
begin
  Effect := GetEffectData;
  if Assigned(Effect) then Result := TOSWObjectEffectClass(Effect.ClassType)
  else Result := nil;
end;

procedure TXPFXSourceLibrary.SetLibSource(Index: Integer; Value: TXPFXLibSource);
begin
  if (Index >= 0) and (Index < Count) then inherited SetItem(Index, Value);
end;

{ @routine $761A98 TXPFXSourceLibrary_GetLibSource }
function TXPFXSourceLibrary.GetLibSource(Index: Integer): TXPFXLibSource;
begin
  if (Index >= 0) and (Index < Count) then Result := TXPFXLibSource(inherited GetItem(Index))
  else Result := nil;
end;
{ @end $761A98 }

procedure TXPFXSourceLibrary.SetLibSourceByName(Name: AnsiString; Value: TXPFXLibSource);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(GetLibSource(I).SourceName, Name) then
    begin
      SetLibSource(I, Value);
      Break;
    end;
end;

{$IFDEF CPUX86_64}
procedure TXPFXSourceLibrary.InvalidateNameIndex;
begin
  FNameIndexDirty := True;
end;

procedure TXPFXSourceLibrary.Notify(Item: TCollectionItem; Action: TCollectionNotification);
begin
  inherited Notify(Item, Action);
  FNameIndexDirty := True;
end;

procedure TXPFXSourceLibrary.RebuildNameIndex;
var
  BucketCount, Mask, I, Slot: Integer;
  Src: TXPFXLibSource;
begin
  FNameIndexCount := Count;
  FNameIndexDirty := False;
  if Count <= 0 then
  begin
    SetLength(FNameBuckets, 0);
    Exit;
  end;
  BucketCount := 16;
  while BucketCount < Count * 2 do
    BucketCount := BucketCount shl 1;
  SetLength(FNameBuckets, BucketCount);
  for I := 0 to BucketCount - 1 do
    FNameBuckets[I] := -1;
  Mask := BucketCount - 1;
  for I := 0 to Count - 1 do
  begin
    Src := TXPFXLibSource(inherited GetItem(I));
    if Src <> nil then
    begin
      Slot := Integer(HashAsciiLower(Src.SourceName) and Cardinal(Mask));
      while FNameBuckets[Slot] <> -1 do
        Slot := (Slot + 1) and Mask;
      FNameBuckets[Slot] := I;
    end;
  end;
end;
{$ENDIF}

{ @routine $761AC0 TXPFXSourceLibrary_GetLibSourceByName }
function TXPFXSourceLibrary.GetLibSourceByName(Name: AnsiString): TXPFXLibSource;
var
  I: Integer;
{$IFDEF CPUX86_64}
  BucketCount, Mask, Slot, Idx: Integer;
  Candidate: TXPFXLibSource;
{$ENDIF}
begin
  Result := nil;
{$IFDEF CPUX86_64}
  if Count <= 0 then Exit;
  if FNameIndexDirty or (FNameIndexCount <> Count) or (Length(FNameBuckets) = 0) then
    RebuildNameIndex;
  BucketCount := Length(FNameBuckets);
  if BucketCount > 0 then
  begin
    Mask := BucketCount - 1;
    Slot := Integer(HashAsciiLower(Name) and Cardinal(Mask));
    for I := 0 to BucketCount - 1 do
    begin
      Idx := FNameBuckets[Slot];
      if Idx < 0 then
        Exit;
      if Idx < Count then
      begin
        Candidate := TXPFXLibSource(inherited GetItem(Idx));
        if (Candidate <> nil) and SameText(Candidate.SourceName, Name) then
        begin
          Result := Candidate;
          Exit;
        end;
      end;
      Slot := (Slot + 1) and Mask;
    end;
    Exit;
  end;
{$ENDIF}
  for I := 0 to Count - 1 do
    if SameText(GetLibSource(I).SourceName, Name) then
    begin
      Result := GetLibSource(I);
      Break;
    end;
end;
{ @end $761AC0 }

procedure TXPFXSourceLibrary.SetLibSourceByID(ID: Integer; Value: TXPFXLibSource);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetLibSource(I).SourceID = ID then
    begin
      SetLibSource(I, Value);
      Break;
    end;
end;

function TXPFXSourceLibrary.GetLibSourceByID(ID: Integer): TXPFXLibSource;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetLibSource(I).SourceID = ID then
    begin
      Result := GetLibSource(I);
      Break;
    end;
end;

{ @routine $761B4C TXPFXSourceLibrary_Create }
constructor TXPFXSourceLibrary.Create;
begin
  inherited Create(TXPFXLibSource);
  PFXCollection := nil;
{$IFDEF CPUX86_64}
  FNameIndexCount := 0;
  FNameIndexDirty := True;
{$ENDIF}
end;
{ @end $761B4C }

{ @routine $761B8C TXPFXSourceLibrary_Destroy }
destructor TXPFXSourceLibrary.Destroy;
begin
  inherited Destroy;
end;
{ @end $761B8C }

{ @routine $761BB4 TXPFXSourceLibrary_Assign }
procedure TXPFXSourceLibrary.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXPFXSourceLibrary then PFXCollection := TXPFXSourceLibrary(Source).PFXCollection;
end;
{ @end $761BB4 }

{ @routine $761BE0 TXPFXSourceLibrary_Add }
function TXPFXSourceLibrary.Add: TXPFXLibSource;
begin
  Result := inherited Add as TXPFXLibSource;
end;
{ @end $761BE0 }

function TXPFXSourceLibrary.FindItemID(ID: Integer): TXPFXLibSource;
begin
  Result := inherited FindItemID(ID) as TXPFXLibSource;
end;

{ @routine $761BF8 TXPFXSourceLibrary_GetOrCreateEffect }
function TXPFXSourceLibrary.GetOrCreateEffect(Owner: TOSWBaseSceneObject; const Name, Key: AnsiString): TOSWObjectEffect;
var
  Source: TXPFXLibSource;
begin
  if Assigned(Owner) and Assigned(PFXCollection) and PFXCollection.Enabled then Source := GetLibSourceByName(Name)
  else Source := nil;
  if Assigned(Source) then Result := Source.GetOrCreateEffect(Owner, Key)
  else Result := nil;
end;
{ @end $761BF8 }

function TXPFXSourceLibrary.GetOrCreateEffect(Owner: TOSWBaseSceneObject; ID: Integer; const Key: AnsiString): TOSWObjectEffect;
var
  Source: TXPFXLibSource;
begin
  if Assigned(Owner) and Assigned(PFXCollection) and PFXCollection.Enabled then Source := GetLibSourceByID(ID)
  else Source := nil;
  if Assigned(Source) then Result := Source.GetOrCreateEffect(Owner, Key)
  else Result := nil;
end;

procedure TXPFXSourceLibrary.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(Path) then
  begin
    Stream := CreateFileStream(Path, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXPFXSourceLibrary.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    try
      for I := 0 to Count - 1 do
        GetLibSource(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
      Parser.SaveToStream(Stream);
    finally
      Parser.Free;
    end;
  end;
end;

{ @routine $761C34 TXPFXSourceLibrary_LoadFromFile }
procedure TXPFXSourceLibrary.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $761C34 }

{ @routine $761C94 TXPFXSourceLibrary_LoadFromStream }
procedure TXPFXSourceLibrary.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    Clear;
    for I := 0 to Parser.GetCount - 1 do Add.LoadFromStruct(Parser.GetSection(I));
  finally
    Parser.Free;
  end;
{$IFDEF CPUX86_64}
  FNameIndexDirty := True;
{$ENDIF}
end;
{ @end $761C94 }

// @unit-initialization $761D3C
// @unit-finalization $761CF4
initialization
finalization
end.
