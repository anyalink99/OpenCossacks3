unit EngineDecl;

{ Declarations of game and editor classes this unit touches: layouts and routines only. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList;

type
  TVector4f = array[0..3] of Single;
  TVector3f = array[0..2] of Single;
  PVector = ^TVector4f;
  TXCliffApply = Byte;
  TXTileInf = record Tiles: array[0..3] of Byte; Collision: Byte; Color: TVector4f; end;
  TAffineVector = TVector3f;
  THeightFieldGrid = (hgNone, hgStep, hgCells4, hgCells2, hgCells1, hgOverlay);
  THeightFieldGrids = set of THeightFieldGrid;
  THeightFieldDrawMode = (hdmTextured, hdmWireframe, hdmHidden);
  TXTerrainBrush = record TileBlock: SmallInt; CliffBlock: SmallInt; WaterBlock: SmallInt; Ramp: Boolean; Level: Byte; Depth: Byte; Size: Byte; Round: Boolean; AngleX: Single; AngleZ: Single; end;
  TXBrushDecalPaint = record Name: string; Angle: Single; Width: Single; Height: Single; end;
  TXBrushPatternPaint = record Name: string; end;
  TXHeightBrushMode = (hbmNone, hbmRaise, hbmLower, hbmSmooth, hbmPlateau, hbmRandom);
  TXMaskBrushMode = (mbmNone, mbmDraw, mbmClear, mbmFill);
  TXBrushColorOp = (mbcoNone, mbcoReplace, mbcoAdd, mbcoMul, mbcoMix, mbcoClear);
  TXBrushColorPaint = record Smooth: Boolean; Mode: TXBrushColorOp; Color: TVector4f; end;
  TXConstructorMode = (cmTowers, cmGates);
  TCamString = string[20];
  TXCameraInfo = record Name: TCamString; Data: array[0..23] of Integer; end;
  PXCameraInfo = ^TXCameraInfo;
  TBaseDragControlObject = class;
  TCameraInfoEditForm = class;
  TDragDockObject = class;
  TFormCapture = class;
  TFormEditObject = class;
  TMainForm = class;
  TOSWCadenceAbleComponent = class;
  TOSWUpdateAbleComponent = class;
  TOSWBaseSceneObject = class;
  TOSWCamera = class;
  TOSWUpdateAbleObject = class;
  TOSWCoordinates = class;
  TOSWCustomSceneObject = class;
  TPatternForm = class;
  TPersistentObject = class;
  TPersistentObjectList = class;
  TRColorEditor = class;
  TXAnimationsLibrary = class;
  TXBaseProperty = class;
  TXBrushData = class;
  TXCamera = class;
  TXCameraList = class;
  TXCastleCollection = class;
  TXCastleItem = class;
  TXCliffBlockSet = class;
  TXDecal = class;
  TXDecalCollection = class;
  TXDecalItem = class;
  TXDecalManager = class;
  TXDesignProperty = class;
  TXEditManager = class;
  TXFrmTools = class;
  TXGameObject = class;
  TXGroup = class;
  TXLODActorLibrary = class;
  TXLocaleTableList = class;
  TXWallBlockCollection = class;
  TXMainWallBlockCollection = class;
  TXWallBlockItem = class;
  TXMainWallBlockItem = class;
  TXMap = class;
  TXObjectCollection = class;
  TXObjectItem = class;
  TXPFXSourceLibrary = class;
  TXPattern = class;
  TXPatternCollection = class;
  TXPatternMask = class;
  TXPickedObjects = class;
  TXPlayer = class;
  TXPlayers = class;
  TXProject = class;
  TXProperties = class;
  TXRace = class;
  TXRaces = class;
  TXRenderTree = class;
  TXResource = class;
  TXSeasonSet = class;
  TXSpacePartition = class;
  TXTerrainSet = class;
  TXTileBlock = class;
  TXTileBlockLibrary = class;
  TXTileSeasonLibrary = class;
  TXTrackPoint = class;
  TXViewer = class;
  TXWallConstructor = class;
  TXWaterFields = class;

  TXBrushType = (mbtNone, mbtHeight, mbtTexture, mbtCliff, mbtGameObject, mbtDecal, mbtCollision, mbtConstructor, mbtArea, mbtPattern, mbtPatternMask, mbtColor);
  TXBrushStateType = (bstNone, bstStart, bstProcess, bstEnd);
  TXEditEvent = (eetNone, eetManipulator, eetPick, eetCameraPosition, eetCameraLift, eetCameraDistance, eetCameraRotate, eetGameObjectCreate, eetGameObjectsMove, eetGameObjectsRotate, eetTerrainPaint, eetTerrainChangeHeight, eetDecalPaint, eetCollisionPaint, eetPatternPaint, eetPatternMaskPaint, eetColorPaint);
  TXBlockType = (btWall, btTower, btGates);
  TXEditManagerEvent = procedure(Sender: TObject; State: TXBrushStateType) of object;
  TXBrushGameObject = record BaseName: string; RaceName: string; Position: TAffineVector; Properties: array[0..6] of TObject; Player: TXPlayer; end;

  TBaseDragControlObject = class(TDragObject)
  public
    FPad34: array[0..7] of Byte;
  public
    procedure Virt24; virtual;
    procedure Virt28; virtual;
  end;

  TCameraInfoEditForm = class(TForm)
  public
    FPad2F8: array[0..203] of Byte;
  public
    procedure SetPCameraInfo(A1: PXCameraInfo); // @007023B0
    procedure ButtonCancelClick(A1: TObject); // @00702AA4
  end;

  TDragDockObject = class(TBaseDragControlObject)
  public
    FPad3C: array[0..51] of Byte;
  public
    procedure Virt2C; virtual;
    procedure Virt30; virtual;
    procedure Virt34; virtual;
    procedure Virt38; virtual;
  end;

  TFormCapture = class(TForm)
  public
    FPad2F8: array[0..203] of Byte;
  public
    constructor Create(AOwner: TComponent; Project: TXProject); reintroduce; virtual; // @006102CC
  end;

  TFormEditObject = class(TForm)
  public
    FPad2F8: array[0..59] of Byte;
    FMainWallBlock: TXMainWallBlockItem;
    FPad338: array[0..3] of Byte;
  public
    property MainWallBlock: TXMainWallBlockItem read FMainWallBlock write FMainWallBlock;
  end;

  TMainForm = class(TForm)
  public
    FPad2F8: array[0..327] of Byte;
    ToolsSelectionBrushSpaceItem: TMenuItem;
    FPad444: array[0..819] of Byte;
    TerrainBrush: TXTerrainBrush;
    BrushGameObject: TXBrushGameObject;
  public
    procedure ToolsSelectionBrushSpaceItemClick(A1: TObject); // @0078ECB0
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  public
  public
    procedure Virt30; virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
  public
    procedure Virt34; virtual;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    FPad30: array[0..19] of Byte;
    FPosition: TOSWCoordinates;
    FPad48: array[0..87] of Byte;
  public
    procedure Virt38; virtual;
    procedure Virt3C; virtual;
    procedure Virt40; virtual;
    procedure Virt44; virtual;
    procedure Virt48; virtual;
    procedure Virt4C; virtual;
    procedure Virt50; virtual;
    procedure Virt54; virtual;
    procedure Virt58; virtual;
    procedure Virt5C; virtual;
    procedure Virt60; virtual;
    procedure Virt64; virtual;
    procedure Virt68; virtual;
    procedure Virt6C; virtual;
    procedure Virt70; virtual;
    procedure Virt74; virtual;
    procedure Virt78; virtual;
    procedure Virt7C; virtual;
    procedure Virt80; virtual;
    procedure Virt84; virtual;
    procedure Virt88; virtual;
    procedure Virt8C; virtual;
    procedure Virt90; virtual;
    procedure Virt94; virtual;
    procedure Virt98; virtual;
    procedure Virt9C; virtual;
    procedure VirtA0; virtual;
    procedure VirtA4; virtual;
    procedure VirtA8; virtual;
    procedure VirtAC; virtual;
    function Get(A1: Integer): TOSWBaseSceneObject; // @004DB17C
    function GetCount: Integer; // @004DB19C
    function GetAbsolutePosition: TVector4f; // @004DB834
    property Position: TOSWCoordinates read FPosition write FPosition;
    property Count: Integer read GetCount;
    property AbsolutePosition: TVector4f read GetAbsolutePosition;
  end;

  TOSWCamera = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..19] of Byte;
    FTargetObject: TOSWBaseSceneObject;
    FPadB8: array[0..47] of Byte;
  public
    procedure SetTargetObject(Value: TOSWBaseSceneObject); // @004DFE90
    property TargetObject: TOSWBaseSceneObject read FTargetObject write SetTargetObject;
  end;

  TOSWUpdateAbleObject = class(TPersistent)
  public
    FPad4: array[0..19] of Byte;
  public
    procedure VirtC; virtual;
    procedure Virt10; virtual;
  end;

  TOSWCoordinates = class(TOSWUpdateAbleObject)
  public
    FPad18: array[0..3] of Byte;
    FCoords: TVector4f;
    FPad2C: array[0..3] of Byte;
  public
    procedure SetAsVector(const A1: TVector4f); // @00A12794
    property Coords: TVector4f read FCoords write FCoords;
    property AsVector: TVector4f read FCoords write SetAsVector;
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..7] of Byte;
  public
  end;

  TPatternForm = class(TForm)
  public
    FPad2F8: array[0..203] of Byte;
  public
    procedure SetPattern(A1: TXPattern); // @0070101C
  end;

  TPersistentObject = class(TPersistent)
  public
    FPad4: array[0..3] of Byte;
  public
    procedure VirtC; virtual;
    procedure Virt10; virtual;
    procedure Virt14; virtual;
    procedure Virt18; virtual;
    procedure Virt1C; virtual;
    procedure Virt20; virtual;
    procedure Virt24; virtual;
    procedure Virt28; virtual;
    procedure Virt2C; virtual;
    procedure Virt30; virtual;
    procedure Virt34; virtual;
    procedure Virt38; virtual;
    procedure Virt3C; virtual;
  end;

  TPersistentObjectList = class(TPersistentObject)
  public
    FPad8: array[0..19] of Byte;
  public
    procedure Virt40; virtual;
    procedure Virt44; virtual;
    procedure Virt48; virtual;
    procedure Virt4C; virtual;
  end;

  TRColorEditor = class(TFrame)
  public
    FPad220: array[0..31] of Byte;
    FOnChange: TNotifyEvent;
    FPad248: array[0..27] of Byte;
  public
    procedure SetColorValueInt(A1: Integer; A2: Integer; A3: Integer; A4: Integer); // @00618994
    procedure SetColor(const A1: TVector4f); // @006189C0
    function GetColor: TVector4f; // @00618A44
    constructor Create(A1: TComponent); override; // @00618B60
    property Color: TVector4f read GetColor write SetColor;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TXAnimationsLibrary = class(TObject)
  public
    FPad4: array[0..15] of Byte;
  public
    procedure Virt0; virtual;
  end;

  TXBaseProperty = class(TObject)
  public
    FPad4: array[0..7] of Byte;
  public
    procedure Virt0; virtual;
    procedure Virt4; virtual;
    procedure Virt8; virtual;
    procedure VirtC; virtual;
    procedure Virt10; virtual;
    procedure Virt14; virtual;
    procedure Virt18; virtual;
    procedure Virt1C; virtual;
  end;

  TXBrushData = class(TObject)
  public
    FName: string;
    FPad8: array[0..151] of Byte;
  public
    property Name: string read FName write FName;
  end;

  TXCamera = class(TOSWCamera)
  public
    FPadE8: array[0..747] of Byte;
  public
    function SetPropertiesToInfo(A1: PXCameraInfo): Boolean; // @0091C41C
  end;

  TXCameraList = class(TList)
  public
    FPad10: array[0..255] of Byte;
    FSmoothingChange: Boolean;
    FPad111: array[0..2] of Byte;
    FSmoothingTime: Single;
    FPad118: array[0..3] of Byte;
    FMainCamera: TXCamera;
  public
    function AddCamera(A1: TCamString): Integer; // @0091CF20
    function RemoveCamera(A1: TCamString): Boolean; // @0091CFAC
    function ReadFromCamera(A1: TCamString; A2: PXCameraInfo): Boolean; // @0091CFCC
    function GetCamera(A1: TCamString): PXCameraInfo; // @0091D000
    function SetCurrentCamera(A1: TCamString): Boolean; // @0091D078
    procedure SaveToStream(A1: TStream); // @0091D4AC
    procedure LoadFromStream(A1: TStream; A2: Boolean); // @0091D714
    property SmoothingChange: Boolean read FSmoothingChange write FSmoothingChange;
    property SmoothingTime: Single read FSmoothingTime write FSmoothingTime;
    property MainCamera: TXCamera read FMainCamera write FMainCamera;
    property Camera[A1: TCamString]: PXCameraInfo read GetCamera;
  end;

  TXCastleCollection = class(TCollection)
  public
  public
    function GetCastle(A1: Integer): TXCastleItem; // @008B8DB0
    function GetCastleByname(const A1: string): TXCastleItem; // @008B8DDC
    function GetCastleByPlayerName(const A1: string): TXCastleItem; // @008B8E60
    function GetMainWallBlockByname(const A1: string): TXMainWallBlockItem; // @008B8FC8
    function GetMainWallBlockByCustomName(const CustomName: string): TXMainWallBlockItem; // @008B908C
    property Castle[A1: Integer]: TXCastleItem read GetCastle;
    property CastleByname[const A1: string]: TXCastleItem read GetCastleByname;
    property CastleByPlayerName[const A1: string]: TXCastleItem read GetCastleByPlayerName;
    property MainWallBlockByname[const A1: string]: TXMainWallBlockItem read GetMainWallBlockByname;
    property MainWallBlockByCustomName[const CustomName: string]: TXMainWallBlockItem read GetMainWallBlockByCustomName;
  end;

  TXCastleItem = class(TCollectionItem)
  public
    FName: string;
    FRaceName: string;
    Fplayername: string;
    FPad18: array[0..3] of Byte;
    FMainWallBlocks: TXMainWallBlockCollection;
  public
    function GetMainWallBlock(A1: Integer): TXMainWallBlockItem; // @008B8B00
    function GetMainWallBlockByname(const A1: string): TXMainWallBlockItem; // @008B8B28
    property MainWallBlock[A1: Integer]: TXMainWallBlockItem read GetMainWallBlock;
    property MainWallBlockByname[const A1: string]: TXMainWallBlockItem read GetMainWallBlockByname;
    property Name: string read FName write FName;
    property RaceName: string read FRaceName write FRaceName;
    property playername: string read Fplayername write Fplayername;
    property MainWallBlocks: TXMainWallBlockCollection read FMainWallBlocks write FMainWallBlocks;
  end;

  TXCliffBlockSet = class(TObject)
  public
    FPad4: array[0..907] of Byte;
    FName: string;
    FPad394: array[0..171] of Byte;
  public
    property Name: string read FName write FName;
  end;

  TXDecal = class(TOSWCustomSceneObject)
  public
    FName: string;
    FPadAC: array[0..3] of Byte;
    FWidth: Single;
    FHeight: Single;
    FPadB8: array[0..99] of Byte;
    FSelected: Boolean;
    FPad11D: array[0..58] of Byte;
  public
    procedure SetWidth(Value: Single); // @009862A4
    procedure SetHeight(Value: Single); // @009862BC
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property Selected: Boolean read FSelected write FSelected;
    property Name: string read FName write FName;
  end;

  TXDecalCollection = class(TCollection)
  public
    FPad18: array[0..15] of Byte;
  public
    function GetDecalItem(A1: Integer): TXDecalItem; // @00987408
    function GetIndexByName(const Name: string): Integer; // @00987454
    function GetDecal(const A1: string): TXDecal; // @009874D8
    property DecalItem[A1: Integer]: TXDecalItem read GetDecalItem;
    property IndexByName[const Name: string]: Integer read GetIndexByName;
    property Decal[const A1: string]: TXDecal read GetDecal;
  end;

  TXDecalItem = class(TCollectionItem)
  public
    FName: string;
    FPad10: array[0..3] of Byte;
  public
    property Name: string read FName write FName;
  end;

  TXDecalManager = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    Collection: TXDecalCollection;
    FPadC: array[0..23] of Byte;
  public
  end;

  TXDesignProperty = class(TXBaseProperty)
  public
    FVisibleAtDesignTime: Boolean;
    FPadD: array[0..6] of Byte;
  public
    property VisibleAtDesignTime: Boolean read FVisibleAtDesignTime write FVisibleAtDesignTime;
  end;

  TXEditManager = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    FField0008: Cardinal;
    FEditBrushType: TXBrushType;
    FPadD: array[0..66] of Byte;
    FSelectionBrushState: TXBrushStateType;
    FPad51: array[0..26] of Byte;
    EventGameObject: TXBrushGameObject;
    FPadA0: array[0..195] of Byte;
    FPickedObjects: TXPickedObjects;
    FPad168: array[0..35] of Byte;
    FTerrainBrush: TXTerrainBrush;
    FHeightBrushMode: TXHeightBrushMode;
    FPad1A1: array[0..2] of Byte;
    DecalPaint: TXBrushDecalPaint;
    PatternPaint: TXBrushPatternPaint;
    ColorPaint: TXBrushColorPaint;
    FHeightFactor: Single;
    FCollisionBrushMode: TXMaskBrushMode;
    FPatternBrushMode: TXMaskBrushMode;
    FPad1D2: array[0..13] of Byte;
    FGameObjectCount: Integer;
    FGameObjectRadius: Single;
    FPad1E8: array[0..263] of Byte;
  public
    procedure ExcludeEditEvent(A1: TXEditEvent); // @008A937C
    procedure SetEditBrushType(A1: TXBrushType); // @008A9E48
    function RestoreBrushDataList(A1: Integer): Boolean; // @008A9ED8
    function GetBrushDataList(A1: Integer): TXBrushData; // @008A9F80
    function AddBrushDataList(const A1: string): TXBrushData; // @008A9FA0
    function DelBrushDataList(A1: Integer): Boolean; // @008AA058
    function NumBrushDataList: Integer; // @008AA078
    procedure UpdatePicked; // @008AA084
    procedure SetTerrainBrush(const Value: TXTerrainBrush); // @008AA218
    procedure SetBrushGameObject(const Value: TXBrushGameObject); // @008AA7EC
    function GetBrushGameObject: TXBrushGameObject; // @008AA810
    procedure SetCollision(A1: Single; A2: Single; A3: Integer; A4: Single; A5: Boolean); // @008AA8E4
    procedure SetPatternMask(A1: Single; A2: Single; A3: Single; A4: Boolean; A5: Boolean); // @008AA928
    property Field0008: Cardinal read FField0008 write FField0008;
    property EditBrushType: TXBrushType read FEditBrushType write FEditBrushType;
    property SelectionBrushState: TXBrushStateType read FSelectionBrushState write FSelectionBrushState;
    property PickedObjects: TXPickedObjects read FPickedObjects write FPickedObjects;
    property TerrainBrush: TXTerrainBrush read FTerrainBrush write FTerrainBrush;
    property HeightBrushMode: TXHeightBrushMode read FHeightBrushMode write FHeightBrushMode;
    property HeightFactor: Single read FHeightFactor write FHeightFactor;
    property CollisionBrushMode: TXMaskBrushMode read FCollisionBrushMode write FCollisionBrushMode;
    property PatternBrushMode: TXMaskBrushMode read FPatternBrushMode write FPatternBrushMode;
    property GameObjectCount: Integer read FGameObjectCount write FGameObjectCount;
    property GameObjectRadius: Single read FGameObjectRadius write FGameObjectRadius;
    property BrushGameObject: TXBrushGameObject read GetBrushGameObject write SetBrushGameObject;
    property BrushDataList[A1: Integer]: TXBrushData read GetBrushDataList;
  end;

  TXFrmTools = class(TObject)
  public
  public
    class procedure SetValue(AControl: TControl; AValue: Integer); // @0061BED4
  end;

  TXGameObject = class(TOSWBaseSceneObject)
  public
    FActive: Boolean;
    FActor: TObject;
    FOwnerPlayer: TObject;
    FGroup: TObject;
    FStateTargetObject: TObject;
    FField0408: TObject;
    FStateTargetPosition: array[0..11] of Byte;
    FField0794: Single;
    FObjectData: TObject;
    FField0495: TObject;
    FCollisionData: TObject;
    FAnimationController: TObject;
    FDecal: TObject;
    FField0433: array[0..11] of Byte;
    FField0148: array[0..11] of Byte;
    FField0432: array[0..11] of Byte;
    FField0146: array[0..11] of Byte;
    FField0226: Boolean;
    FField0544: TNotifyEvent;
    OnEvent1081: TNotifyEvent;
    OnEvent1082: TNotifyEvent;
    FField0556: string;
    FField0553: string;
    FField0558: string;
    FField0557: Integer;
    FField0554: Integer;
    FField0559: Integer;
    FField0801: Single;
    FField0418: Double;
    FPicked: Boolean;
    FField0378: Integer;
    FField0370: Integer;
    FField0379: Boolean;
    FField0163: Integer;
    FField0164: Integer;
    FField0165: Integer;
    FField0166: Integer;
    FCollidedTag: Integer;
    FUniqueID: Integer;
    FField0743: Single;
    FField0746: Integer;
    FField0694: TObject;
    FField0771: TObject;
    FField0808: Integer;
    FField0638: Integer;
    FTagUpdates: TObject;
    DynamicUniforms: TObject;
    FCollisionInertia: TObject;
    FField0169: Boolean;
    FField0651: TObject;
    FField0843: Integer;
    FField0741: Boolean;
    FField0337: TNotifyEvent;
  public
    destructor Destroy; override; // @00936D34
    function GetCustomName: string; // @0093B6FC
    function GetBaseName: string; // @0093B76C
    property Picked: Boolean read FPicked write FPicked;
    property CustomName: string read GetCustomName;
    property BaseName: string read GetBaseName;
  end;

  TXGroup = class(TCollectionItem)
  public
    FPadC: array[0..419] of Byte;
  public
  end;

  TXLODActorLibrary = class(TCollection)
  public
    FPad18: array[0..23] of Byte;
  public
  end;

  TXLocaleTableList = class(TObject)
  public
    FPad4: array[0..15] of Byte;
  public
  end;

  TXWallBlockCollection = class(TCollection)
  public
  public
  end;

  TXMainWallBlockCollection = class(TXWallBlockCollection)
  public
  public
    function GetMainWallBlock(A1: Integer): TXMainWallBlockItem; // @008B87E4
    property MainWallBlock[A1: Integer]: TXMainWallBlockItem read GetMainWallBlock;
  end;

  TXWallBlockItem = class(TCollectionItem)
  public
    FName: string;
    FPad10: array[0..19] of Byte;
  public
    property Name: string read FName write FName;
  end;

  TXMainWallBlockItem = class(TXWallBlockItem)
  public
    FPad24: array[0..11] of Byte;
    FBlockType: TXBlockType;
    FPad31: array[0..6] of Byte;
    FIndependent: Boolean;
    FPad39: array[0..6] of Byte;
    FPreviousBlock: TXMainWallBlockItem;
    FNextBlock: TXMainWallBlockItem;
    FPad48: array[0..35] of Byte;
  public
    destructor Destroy; override; // @008B3BE0
    property BlockType: TXBlockType read FBlockType write FBlockType;
    property Independent: Boolean read FIndependent write FIndependent;
    property PreviousBlock: TXMainWallBlockItem read FPreviousBlock write FPreviousBlock;
    property NextBlock: TXMainWallBlockItem read FNextBlock write FNextBlock;
  end;

  TXMap = class(TObject)
  public
    FPad4: array[0..19] of Byte;
    FSeasonSet: TXSeasonSet;
    FPad1C: array[0..3] of Byte;
    FDecalManager: TXDecalManager;
    FPad24: array[0..107] of Byte;
  public
    property SeasonSet: TXSeasonSet read FSeasonSet write FSeasonSet;
    property DecalManager: TXDecalManager read FDecalManager write FDecalManager;
  end;

  TXObjectCollection = class(TCollection)
  public
    FPad18: array[0..19] of Byte;
  public
    procedure GetCategorieStringList(A1: TStringList; const A2: string); // @0058878C
    procedure GetObjectItemsList(A1: TList; const A2: string); // @00588868
  end;

  TXObjectItem = class(TCollectionItem)
  public
    FPadC: array[0..11] of Byte;
  public
    procedure SetProperties(Value: TXProperties); // @005882E0
    function GetProperties: TXProperties; // @005882EC
    function GetBaseName: string; // @00588304
    function GetRaceName: string; // @0058832C
    procedure SetBaseName(const Value: string); // @0058838C
    procedure SetRaceName(const Value: string); // @005883AC
    property Properties: TXProperties read GetProperties write SetProperties;
    property BaseName: string read GetBaseName write SetBaseName;
    property RaceName: string read GetRaceName write SetRaceName;
  end;

  TXPFXSourceLibrary = class(TCollection)
  public
    FPad18: array[0..3] of Byte;
  public
  end;

  TXPattern = class(TObject)
  public
    FPad4: array[0..15] of Byte;
    FName: string;
    FPad18: array[0..119] of Byte;
  public
    procedure LoadFromArea(const MinPoint, MaxPoint: TAffineVector); // @008C4F44
    procedure DeleteDataFile; // @008CBF88
    property Name: string read FName write FName;
  end;

  TXPatternCollection = class(TObject)
  public
    FPad4: array[0..39] of Byte;
  public
    function Add: TXPattern; // @008CD520
    function GetPattern(A1: Integer): TXPattern; // @008CD544
    function GetPatternByName(const A1: string): TXPattern; // @008CD558
    function GetIndexByName(const A1: string): Integer; // @008CD5A8
    procedure Delete(A1: Integer); // @008CD5F0
    function GetCount: Integer; // @008CD64C
    procedure SaveToFile(const A1: string); // @008CD71C
    property Count: Integer read GetCount;
    property Pattern[A1: Integer]: TXPattern read GetPattern;
    property PatternByName[const A1: string]: TXPattern read GetPatternByName;
    property IndexByName[const A1: string]: Integer read GetIndexByName;
  end;

  TXPatternMask = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..11] of Byte;
    FMinPoint: TAffineVector;
    FMaxPoint: TAffineVector;
    FPadC4: array[0..27] of Byte;
  public
    property MinPoint: TAffineVector read FMinPoint write FMinPoint;
    property MaxPoint: TAffineVector read FMaxPoint write FMaxPoint;
  end;

  TXPickedObjects = class(TObject)
  public
    FPad4: array[0..15] of Byte;
  public
    procedure Virt0; virtual;
    procedure PickObject(A1: TObject); virtual;
    procedure UnpickObject(Obj: TObject); virtual;
    procedure VirtC; virtual;
  end;

  TXPlayer = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    FRace: TXRace;
    FName: string;
    FPad10: array[0..95] of Byte;
    FSelectable: Boolean;
    FPad71: array[0..14] of Byte;
  public
    function GetPlayerIndex: Integer; // @008FFF54
    procedure SetPlayerRace(A1: TXRace); // @008FFFC4
    property Race: TXRace read FRace write FRace;
    property Name: string read FName write FName;
    property Selectable: Boolean read FSelectable write FSelectable;
    property PlayerIndex: Integer read GetPlayerIndex;
  end;

  TXPlayers = class(TOSWCadenceAbleComponent)
  public
    FPad30: array[0..127] of Byte;
  public
    function GetPlayer(A1: Integer): TXPlayer; // @00901588
    function GetPlayerByname(const A1: string): TXPlayer; // @009015B0
    function Add: TXPlayer; // @00901ADC
    function Count: Integer; // @00901C98
    procedure SetPlayersToStrings(A1: TStrings); // @00902584
    property Player[A1: Integer]: TXPlayer read GetPlayer;
    property PlayerByname[const A1: string]: TXPlayer read GetPlayerByname;
  end;

  TXProject = class(TComponent)
  public
    FPad30: array[0..31] of Byte;
    FResource: TXResource;
    FViewer: TXViewer;
    FPad58: array[0..3] of Byte;
    FMap: TXMap;
    FPlayers: TXPlayers;
    FEditManager: TXEditManager;
    FPad68: array[0..255] of Byte;
    FWallConstructor: TXWallConstructor;
    FPad16C: array[0..103] of Byte;
  public
    function GetRaces: TXRaces; // @0086A0F8
    function GetRenderTree: TXRenderTree; // @0086A280
    function GetSpacePartition: TXSpacePartition; // @0086A2C8
    function GetCameraList: TXCameraList; // @0086A300
    function GetCamera: TXCamera; // @0086A310
    property Resource: TXResource read FResource;
    property Viewer: TXViewer read FViewer;
    property RenderTree: TXRenderTree read GetRenderTree;
    property Map: TXMap read FMap;
    property Races: TXRaces read GetRaces;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Players: TXPlayers read FPlayers;
    property EditManager: TXEditManager read FEditManager;
    property CameraList: TXCameraList read GetCameraList;
    property Camera: TXCamera read GetCamera;
    property WallConstructor: TXWallConstructor read FWallConstructor write FWallConstructor;
  end;

  TXProperties = class(TObject)
  public
    FPad4: array[0..11] of Byte;
    FDesignProperty: TXDesignProperty;
    FPad14: array[0..79] of Byte;
  public
    property DesignProperty: TXDesignProperty read FDesignProperty write FDesignProperty;
  end;

  TXRace = class(TCollectionItem)
  public
    FPadC: array[0..3] of Byte;
    FName: string;
    FPad14: array[0..31] of Byte;
    FObjectCollection: TXObjectCollection;
  public
    function GetObjectItemByBasename(const A1: string): TXObjectItem; // @00586F48
    procedure SetObjectCollection(Value: TXObjectCollection); // @00586F98
    property ObjectItemByBasename[const A1: string]: TXObjectItem read GetObjectItemByBasename;
    property Name: string read FName write FName;
    property ObjectCollection: TXObjectCollection read FObjectCollection write SetObjectCollection;
  end;

  TXRaces = class(TCollection)
  public
    FPad18: array[0..7] of Byte;
  public
    function GetRaceByname(const A1: string): TXRace; // @00587234
    property RaceByname[const A1: string]: TXRace read GetRaceByname;
  end;

  TXRenderTree = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..27] of Byte;
    FCameraList: TXCameraList;
    FPadC0: array[0..27] of Byte;
    FPatternMask: TXPatternMask;
    FPadE0: array[0..131] of Byte;
  public
    property CameraList: TXCameraList read FCameraList;
    property PatternMask: TXPatternMask read FPatternMask;
  end;

  TXResource = class(TObject)
  public
    FPad4: array[0..355] of Byte;
    FPatternCollection: TXPatternCollection;
    FPatternCollectionFileName: string;
    FPad170: array[0..47] of Byte;
  public
    property PatternCollection: TXPatternCollection read FPatternCollection write FPatternCollection;
    property PatternCollectionFileName: string read FPatternCollectionFileName write FPatternCollectionFileName;
  end;

  TXSeasonSet = class(TObject)
  public
    FPad4: array[0..131] of Byte;
  public
    function GetDefaultSeason: TXTerrainSet; // @0058B950
    property DefaultSeason: TXTerrainSet read GetDefaultSeason;
  end;

  TXSpacePartition = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..319] of Byte;
  public
  end;

  TXTerrainSet = class(TObject)
  public
    FPad4: array[0..27] of Byte;
  public
    function GetTileBlock(A1: Integer): TXTileBlock; // @009A9B60
    function GetCliffBlockSet(A1: Integer): TXCliffBlockSet; // @009A9BCC
    function GetCount: Integer; // @009A9C48
    function FindCliffBlockSet(const A1: string): Integer; // @009A9CEC
    property Count: Integer read GetCount;
    property TileBlock[A1: Integer]: TXTileBlock read GetTileBlock;
    property CliffBlockSet[A1: Integer]: TXCliffBlockSet read GetCliffBlockSet;
  end;

  TXTileBlock = class(TObject)
  public
    FPad4: array[0..19] of Byte;
    FTileBlockName: string;
    FPad1C: array[0..23] of Byte;
    FAngleX: Single;
    FAngleZ: Single;
  public
    property TileBlockName: string read FTileBlockName write FTileBlockName;
    property AngleX: Single read FAngleX write FAngleX;
    property AngleZ: Single read FAngleZ write FAngleZ;
  end;

  TXTileBlockLibrary = class(TPersistentObjectList)
  public
    FPad1C: array[0..11] of Byte;
  public
  end;

  TXTileSeasonLibrary = class(TObject)
  public
    FPad4: array[0..7] of Byte;
  public
  end;

  TXTrackPoint = class(TObject)
  public
    FPad4: array[0..371] of Byte;
  public
    procedure Virt0; virtual;
  end;

  TXViewer = class(TComponent)
  public
    FPad30: array[0..139] of Byte;
  public
    procedure Invalidate; // @00591B3C
  end;

  TXWallConstructor = class(TObject)
  public
    FProject: TXProject;
    FPosition: TAffineVector;
    FPad14: array[0..19] of Byte;
    FPlayers: TXPlayers;
    FCastleTypes: TXCastleCollection;
    FCastles: TXCastleCollection;
    FCurrentCastle: TXCastleItem;
    FPad38: array[0..11] of Byte;
    FCastleType: TXCastleItem;
    FDefaultTower: TXMainWallBlockItem;
    FDefaultWall: TXMainWallBlockItem;
    FDefaultGates: TXMainWallBlockItem;
    FConstructorMode: TXConstructorMode;
    FPad55: array[0..2] of Byte;
    FSelectionCount: Integer;
    FPad5C: array[0..12] of Byte;
    FAddWalls: Boolean;
    FUseObjectAngle: Boolean;
    FPad6B: array[0..0] of Byte;
    FObjectAngle: Single;
    FUseWallAngle: Boolean;
    FPad71: array[0..2] of Byte;
    FWallAngle: Single;
    FModifyPosition: Boolean;
    FPad79: array[0..6] of Byte;
  public
    constructor Create; reintroduce; // @008B3B2C
    function AddCastle(const A1: string): TXCastleItem; // @008B3C90
    function SelectedObject: TXGameObject; // @008B3EE8
    function CastlePlayer(const A1: string): TXPlayer; // @008B3FA0
    function GetGameObjectByWallBlock(Block: TXMainWallBlockItem): TXGameObject; // @008B3FC4
    function CurrentCastleType: TXCastleItem; // @008B3FF0
    function AddTower(A1: Single; A2: Single; A3: Boolean): TXMainWallBlockItem; // @008B4608
    procedure ResetLastTowerPositions; // @008B55D0
    procedure SaveToBinStream(A1: TStream); // @008B588C
    procedure LoadFromBinStream(A1: TStream); // @008B5C8C
    property Project: TXProject read FProject write FProject;
    property Position: TAffineVector read FPosition write FPosition;
    property Players: TXPlayers read FPlayers write FPlayers;
    property CastleTypes: TXCastleCollection read FCastleTypes write FCastleTypes;
    property Castles: TXCastleCollection read FCastles write FCastles;
    property CurrentCastle: TXCastleItem read FCurrentCastle write FCurrentCastle;
    property CastleType: TXCastleItem read FCastleType write FCastleType;
    property DefaultTower: TXMainWallBlockItem read FDefaultTower write FDefaultTower;
    property DefaultWall: TXMainWallBlockItem read FDefaultWall write FDefaultWall;
    property DefaultGates: TXMainWallBlockItem read FDefaultGates write FDefaultGates;
    property ConstructorMode: TXConstructorMode read FConstructorMode write FConstructorMode;
    property SelectionCount: Integer read FSelectionCount write FSelectionCount;
    property AddWalls: Boolean read FAddWalls write FAddWalls;
    property UseObjectAngle: Boolean read FUseObjectAngle write FUseObjectAngle;
    property ObjectAngle: Single read FObjectAngle write FObjectAngle;
    property UseWallAngle: Boolean read FUseWallAngle write FUseWallAngle;
    property WallAngle: Single read FWallAngle write FWallAngle;
    property ModifyPosition: Boolean read FModifyPosition write FModifyPosition;
    property GameObjectByWallBlock[Block: TXMainWallBlockItem]: TXGameObject read GetGameObjectByWallBlock;
  end;

  TXWaterFields = class(TObject)
  public
    FPad4: array[0..11] of Byte;
  public
  end;

implementation

destructor TXGameObject.Destroy;
begin
end;

destructor TXMainWallBlockItem.Destroy;
begin
end;


procedure TBaseDragControlObject.Virt24;
begin
end;

procedure TBaseDragControlObject.Virt28;
begin
end;

procedure TCameraInfoEditForm.SetPCameraInfo(A1: PXCameraInfo);
begin
end;

procedure TCameraInfoEditForm.ButtonCancelClick(A1: TObject);
begin
end;

procedure TDragDockObject.Virt2C;
begin
end;

procedure TDragDockObject.Virt30;
begin
end;

procedure TDragDockObject.Virt34;
begin
end;

procedure TDragDockObject.Virt38;
begin
end;

constructor TFormCapture.Create(AOwner: TComponent; Project: TXProject);
begin
end;

procedure TMainForm.ToolsSelectionBrushSpaceItemClick(A1: TObject);
begin
end;

procedure TOSWCadenceAbleComponent.Virt30;
begin
end;

procedure TOSWUpdateAbleComponent.Virt34;
begin
end;

procedure TOSWBaseSceneObject.Virt38;
begin
end;

procedure TOSWBaseSceneObject.Virt3C;
begin
end;

procedure TOSWBaseSceneObject.Virt40;
begin
end;

procedure TOSWBaseSceneObject.Virt44;
begin
end;

procedure TOSWBaseSceneObject.Virt48;
begin
end;

procedure TOSWBaseSceneObject.Virt4C;
begin
end;

procedure TOSWBaseSceneObject.Virt50;
begin
end;

procedure TOSWBaseSceneObject.Virt54;
begin
end;

procedure TOSWBaseSceneObject.Virt58;
begin
end;

procedure TOSWBaseSceneObject.Virt5C;
begin
end;

procedure TOSWBaseSceneObject.Virt60;
begin
end;

procedure TOSWBaseSceneObject.Virt64;
begin
end;

procedure TOSWBaseSceneObject.Virt68;
begin
end;

procedure TOSWBaseSceneObject.Virt6C;
begin
end;

procedure TOSWBaseSceneObject.Virt70;
begin
end;

procedure TOSWBaseSceneObject.Virt74;
begin
end;

procedure TOSWBaseSceneObject.Virt78;
begin
end;

procedure TOSWBaseSceneObject.Virt7C;
begin
end;

procedure TOSWBaseSceneObject.Virt80;
begin
end;

procedure TOSWBaseSceneObject.Virt84;
begin
end;

procedure TOSWBaseSceneObject.Virt88;
begin
end;

procedure TOSWBaseSceneObject.Virt8C;
begin
end;

procedure TOSWBaseSceneObject.Virt90;
begin
end;

procedure TOSWBaseSceneObject.Virt94;
begin
end;

procedure TOSWBaseSceneObject.Virt98;
begin
end;

procedure TOSWBaseSceneObject.Virt9C;
begin
end;

procedure TOSWBaseSceneObject.VirtA0;
begin
end;

procedure TOSWBaseSceneObject.VirtA4;
begin
end;

procedure TOSWBaseSceneObject.VirtA8;
begin
end;

procedure TOSWBaseSceneObject.VirtAC;
begin
end;

function TOSWBaseSceneObject.Get(A1: Integer): TOSWBaseSceneObject;
begin
end;

function TOSWBaseSceneObject.GetCount: Integer;
begin
end;

function TOSWBaseSceneObject.GetAbsolutePosition: TVector4f;
begin
end;

procedure TOSWCamera.SetTargetObject(Value: TOSWBaseSceneObject);
begin
end;

procedure TOSWUpdateAbleObject.VirtC;
begin
end;

procedure TOSWUpdateAbleObject.Virt10;
begin
end;

procedure TOSWCoordinates.SetAsVector(const A1: TVector4f);
begin
end;

procedure TPatternForm.SetPattern(A1: TXPattern);
begin
end;

procedure TPersistentObject.VirtC;
begin
end;

procedure TPersistentObject.Virt10;
begin
end;

procedure TPersistentObject.Virt14;
begin
end;

procedure TPersistentObject.Virt18;
begin
end;

procedure TPersistentObject.Virt1C;
begin
end;

procedure TPersistentObject.Virt20;
begin
end;

procedure TPersistentObject.Virt24;
begin
end;

procedure TPersistentObject.Virt28;
begin
end;

procedure TPersistentObject.Virt2C;
begin
end;

procedure TPersistentObject.Virt30;
begin
end;

procedure TPersistentObject.Virt34;
begin
end;

procedure TPersistentObject.Virt38;
begin
end;

procedure TPersistentObject.Virt3C;
begin
end;

procedure TPersistentObjectList.Virt40;
begin
end;

procedure TPersistentObjectList.Virt44;
begin
end;

procedure TPersistentObjectList.Virt48;
begin
end;

procedure TPersistentObjectList.Virt4C;
begin
end;

procedure TRColorEditor.SetColorValueInt(A1: Integer; A2: Integer; A3: Integer; A4: Integer);
begin
end;

procedure TRColorEditor.SetColor(const A1: TVector4f);
begin
end;

function TRColorEditor.GetColor: TVector4f;
begin
end;

constructor TRColorEditor.Create(A1: TComponent);
begin
end;

procedure TXAnimationsLibrary.Virt0;
begin
end;

procedure TXBaseProperty.Virt0;
begin
end;

procedure TXBaseProperty.Virt4;
begin
end;

procedure TXBaseProperty.Virt8;
begin
end;

procedure TXBaseProperty.VirtC;
begin
end;

procedure TXBaseProperty.Virt10;
begin
end;

procedure TXBaseProperty.Virt14;
begin
end;

procedure TXBaseProperty.Virt18;
begin
end;

procedure TXBaseProperty.Virt1C;
begin
end;

function TXCamera.SetPropertiesToInfo(A1: PXCameraInfo): Boolean;
begin
end;

function TXCameraList.AddCamera(A1: TCamString): Integer;
begin
end;

function TXCameraList.RemoveCamera(A1: TCamString): Boolean;
begin
end;

function TXCameraList.ReadFromCamera(A1: TCamString; A2: PXCameraInfo): Boolean;
begin
end;

function TXCameraList.GetCamera(A1: TCamString): PXCameraInfo;
begin
end;

function TXCameraList.SetCurrentCamera(A1: TCamString): Boolean;
begin
end;

procedure TXCameraList.SaveToStream(A1: TStream);
begin
end;

procedure TXCameraList.LoadFromStream(A1: TStream; A2: Boolean);
begin
end;

function TXCastleCollection.GetCastle(A1: Integer): TXCastleItem;
begin
end;

function TXCastleCollection.GetCastleByname(const A1: string): TXCastleItem;
begin
end;

function TXCastleCollection.GetCastleByPlayerName(const A1: string): TXCastleItem;
begin
end;

function TXCastleCollection.GetMainWallBlockByname(const A1: string): TXMainWallBlockItem;
begin
end;

function TXCastleCollection.GetMainWallBlockByCustomName(const CustomName: string): TXMainWallBlockItem;
begin
end;

function TXCastleItem.GetMainWallBlock(A1: Integer): TXMainWallBlockItem;
begin
end;

function TXCastleItem.GetMainWallBlockByname(const A1: string): TXMainWallBlockItem;
begin
end;

procedure TXDecal.SetWidth(Value: Single);
begin
end;

procedure TXDecal.SetHeight(Value: Single);
begin
end;

function TXDecalCollection.GetDecalItem(A1: Integer): TXDecalItem;
begin
end;

function TXDecalCollection.GetIndexByName(const Name: string): Integer;
begin
end;

function TXDecalCollection.GetDecal(const A1: string): TXDecal;
begin
end;

procedure TXEditManager.ExcludeEditEvent(A1: TXEditEvent);
begin
end;

procedure TXEditManager.SetEditBrushType(A1: TXBrushType);
begin
end;

function TXEditManager.RestoreBrushDataList(A1: Integer): Boolean;
begin
end;

function TXEditManager.GetBrushDataList(A1: Integer): TXBrushData;
begin
end;

function TXEditManager.AddBrushDataList(const A1: string): TXBrushData;
begin
end;

function TXEditManager.DelBrushDataList(A1: Integer): Boolean;
begin
end;

function TXEditManager.NumBrushDataList: Integer;
begin
end;

procedure TXEditManager.UpdatePicked;
begin
end;

procedure TXEditManager.SetTerrainBrush(const Value: TXTerrainBrush);
begin
end;

procedure TXEditManager.SetBrushGameObject(const Value: TXBrushGameObject);
begin
end;

function TXEditManager.GetBrushGameObject: TXBrushGameObject;
begin
end;

procedure TXEditManager.SetCollision(A1: Single; A2: Single; A3: Integer; A4: Single; A5: Boolean);
begin
end;

procedure TXEditManager.SetPatternMask(A1: Single; A2: Single; A3: Single; A4: Boolean; A5: Boolean);
begin
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Integer);
begin
end;

function TXGameObject.GetCustomName: string;
begin
end;

function TXGameObject.GetBaseName: string;
begin
end;

function TXMainWallBlockCollection.GetMainWallBlock(A1: Integer): TXMainWallBlockItem;
begin
end;

procedure TXObjectCollection.GetCategorieStringList(A1: TStringList; const A2: string);
begin
end;

procedure TXObjectCollection.GetObjectItemsList(A1: TList; const A2: string);
begin
end;

procedure TXObjectItem.SetProperties(Value: TXProperties);
begin
end;

function TXObjectItem.GetProperties: TXProperties;
begin
end;

function TXObjectItem.GetBaseName: string;
begin
end;

function TXObjectItem.GetRaceName: string;
begin
end;

procedure TXObjectItem.SetBaseName(const Value: string);
begin
end;

procedure TXObjectItem.SetRaceName(const Value: string);
begin
end;

procedure TXPattern.LoadFromArea(const MinPoint, MaxPoint: TAffineVector);
begin
end;

procedure TXPattern.DeleteDataFile;
begin
end;

function TXPatternCollection.Add: TXPattern;
begin
end;

function TXPatternCollection.GetPattern(A1: Integer): TXPattern;
begin
end;

function TXPatternCollection.GetPatternByName(const A1: string): TXPattern;
begin
end;

function TXPatternCollection.GetIndexByName(const A1: string): Integer;
begin
end;

procedure TXPatternCollection.Delete(A1: Integer);
begin
end;

function TXPatternCollection.GetCount: Integer;
begin
end;

procedure TXPatternCollection.SaveToFile(const A1: string);
begin
end;

procedure TXPickedObjects.Virt0;
begin
end;

procedure TXPickedObjects.PickObject(A1: TObject);
begin
end;

procedure TXPickedObjects.UnpickObject(Obj: TObject);
begin
end;

procedure TXPickedObjects.VirtC;
begin
end;

function TXPlayer.GetPlayerIndex: Integer;
begin
end;

procedure TXPlayer.SetPlayerRace(A1: TXRace);
begin
end;

function TXPlayers.GetPlayer(A1: Integer): TXPlayer;
begin
end;

function TXPlayers.GetPlayerByname(const A1: string): TXPlayer;
begin
end;

function TXPlayers.Add: TXPlayer;
begin
end;

function TXPlayers.Count: Integer;
begin
end;

procedure TXPlayers.SetPlayersToStrings(A1: TStrings);
begin
end;

function TXProject.GetRaces: TXRaces;
begin
end;

function TXProject.GetRenderTree: TXRenderTree;
begin
end;

function TXProject.GetSpacePartition: TXSpacePartition;
begin
end;

function TXProject.GetCameraList: TXCameraList;
begin
end;

function TXProject.GetCamera: TXCamera;
begin
end;

function TXRace.GetObjectItemByBasename(const A1: string): TXObjectItem;
begin
end;

procedure TXRace.SetObjectCollection(Value: TXObjectCollection);
begin
end;

function TXRaces.GetRaceByname(const A1: string): TXRace;
begin
end;

function TXSeasonSet.GetDefaultSeason: TXTerrainSet;
begin
end;

function TXTerrainSet.GetTileBlock(A1: Integer): TXTileBlock;
begin
end;

function TXTerrainSet.GetCliffBlockSet(A1: Integer): TXCliffBlockSet;
begin
end;

function TXTerrainSet.GetCount: Integer;
begin
end;

function TXTerrainSet.FindCliffBlockSet(const A1: string): Integer;
begin
end;

procedure TXTrackPoint.Virt0;
begin
end;

procedure TXViewer.Invalidate;
begin
end;

constructor TXWallConstructor.Create;
begin
end;

function TXWallConstructor.AddCastle(const A1: string): TXCastleItem;
begin
end;

function TXWallConstructor.SelectedObject: TXGameObject;
begin
end;

function TXWallConstructor.CastlePlayer(const A1: string): TXPlayer;
begin
end;

function TXWallConstructor.GetGameObjectByWallBlock(Block: TXMainWallBlockItem): TXGameObject;
begin
end;

function TXWallConstructor.CurrentCastleType: TXCastleItem;
begin
end;

function TXWallConstructor.AddTower(A1: Single; A2: Single; A3: Boolean): TXMainWallBlockItem;
begin
end;

procedure TXWallConstructor.ResetLastTowerPositions;
begin
end;

procedure TXWallConstructor.SaveToBinStream(A1: TStream);
begin
end;

procedure TXWallConstructor.LoadFromBinStream(A1: TStream);
begin
end;

end.
