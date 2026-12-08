unit OSWAnimatedSprite;

{ Declarations of the native unit OSWAnimatedSprite (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes, OSWCollection, OSWMisc, OSWScene, OSWPersistentClasses, OSWCadencer, OSWTexture, XLightShader;

type
  TSpriteAnimFrame = class(TOSWCollectionItem)
  private
    FOffsetX: Integer;
    FOffsetY: Integer;
    FWidth: Integer;
    FHeight: Integer;
    procedure dep_007ED094(Value: Integer);
    procedure dep_007ED0A4(Value: Integer);
    procedure dep_007ED0B4(Value: Integer);
    procedure dep_007ED0C4(Value: Integer);
  published
    property OffsetX: Integer read FOffsetX write dep_007ED094;
    property OffsetY: Integer read FOffsetY write dep_007ED0A4;
    property Width: Integer read FWidth write dep_007ED0B4;
    property Height: Integer read FHeight write dep_007ED0C4;
  end;

  TSpriteAnimFrameList = class(TOSWCollection);

  TSpriteAnimationList = class(TOSWCollection);

  { Eighth route (class-metadata-witness-8): GLScene GLAnimatedSprite layout; FOwner typed with its nearest
    declarable ancestor (owner decision B2); setters are dep_<VA> boundaries of installed bodies. }
  TSpriteAnimMargins = class(TPersistent)
  private
    FOwner: TOSWCollectionItem;
    FLeft: Integer;
    FTop: Integer;
    FRight: Integer;
    FBottom: Integer;
    procedure dep_007ED19C(Value: Integer);
    procedure dep_007ED1AC(Value: Integer);
    procedure dep_007ED1BC(Value: Integer);
    procedure dep_007ED1CC(Value: Integer);
  published
    property Left: Integer read FLeft write dep_007ED19C;
    property Top: Integer read FTop write dep_007ED1AC;
    property Right: Integer read FRight write dep_007ED1BC;
    property Bottom: Integer read FBottom write dep_007ED1CC;
  end;

  { the sprite sorting mode (native TypeInfo 0x7EC868, EnumUnitName OSWAnimatedSprite) }
  TAnimatedSpriteFXSorting = (assBackward, assForward, assMaterial);

  { Thirty-sixth route: the animated sprite effect renderer (FLightShader is a descriptive name). }
  TOSWAnimatedSpriteFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
    FLightShader: TXLightShader;                 { A4 }
  end;

  { Thirty-sixth route: the animated sprite effect manager (FMaterialLists is a descriptive name). }
  TOSWAnimatedSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TPersistentObjectList;             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWAnimatedSpriteFXRenderer;     { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FMaterialLists: TPersistentObjectList;       { 44 }
    FOnEndTimeReached: TNotifyEvent;             { 48 }
    FOnFrameChanged: TNotifyEvent;               { 50 }
    FOnEndFrameReached: TNotifyEvent;            { 58 }
    FOnStartFrameReached: TNotifyEvent;          { 60 }
    FSorting: TAnimatedSpriteFXSorting;          { 68 }
    FShaderID: Integer;                          { 6C }
    FVisibilityCulling: Boolean;                 { 70 }
    procedure dep_007EFE0C(Value: TOSWCadencer);
    procedure dep_007EFCC0(Value: TOSWAnimatedSpriteFXRenderer);
    procedure dep_007EFE38(Value: TOSWMaterialLibrary);
    procedure dep_007EFEC8(Value: Integer);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_007EFE0C;
    property Renderer: TOSWAnimatedSpriteFXRenderer read FRenderer write dep_007EFCC0;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_007EFE38;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property Sorting: TAnimatedSpriteFXSorting read FSorting write FSorting;
    property ShaderID: Integer read FShaderID write dep_007EFEC8;
    property VisibilityCulling: Boolean read FVisibilityCulling write FVisibilityCulling;
  end;

implementation

procedure TOSWAnimatedSpriteFXManager.dep_007EFE0C(Value: TOSWCadencer); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFCC0(Value: TOSWAnimatedSpriteFXRenderer); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFE38(Value: TOSWMaterialLibrary); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFEC8(Value: Integer); begin end;

procedure TSpriteAnimFrame.dep_007ED094(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0A4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0B4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0C4(Value: Integer); begin end;

procedure TSpriteAnimMargins.dep_007ED19C(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1AC(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1BC(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1CC(Value: Integer); begin end;

end.
