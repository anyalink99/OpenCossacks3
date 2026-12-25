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
  TAIXArgsEditor = class;
  TAIXEditor = class;
  TAIXVarsEditor = class;
  TAboutBox = class;
  TPersistentObject = class;
  TBaseList = class;
  TBaseVectorList = class;
  TAffineVectorList = class;
  TAngleCollisionTagCollectionForm = class;
  TCameraEditForm = class;
  TCameraTrackListEditForm = class;
  TCollisionForm = class;
  TDSBaseObject = class;
  TDSTypeBase = class;
  TDSUnit = class;
  TDSManager = class;
  TDecalConnectionForm = class;
  TEnvironmentForm = class;
  TFormAIRegion = class;
  TFormAmbientSound = class;
  TFormAnimationPreview = class;
  TFormAnimationsLibrary = class;
  TFormArrowBrush = class;
  TFormBehaviours = class;
  TFormButtonCollection = class;
  TFormCandencerSetup = class;
  TFormCapture = class;
  TFormConfig = class;
  TFormCover = class;
  TFormCursorCollection = class;
  TFormDecalCollection = class;
  TFormEditActor = class;
  TFormFontCollection = class;
  TFormGroups = class;
  TFormHelloScreen = class;
  TFormInitMachine = class;
  TFormLODActorLibrary = class;
  TFormLocaleTableList = class;
  TFormMapGen = class;
  TFormMapInfo = class;
  TFormMaterialLibrary = class;
  TFormMaterialLibraryInterfaceCollection = class;
  TFormOSWMaterialLibrary = class;
  TFormPFXManager = class;
  TFormPFXSourceEditor = class;
  TFormPlayers = class;
  TFormProject = class;
  TFormProperties = class;
  TFormRaceList = class;
  TFormResource = class;
  TFormRestartProperties = class;
  TFormScenarios = class;
  TFormSceneObjectInfo = class;
  TFormSecondViewer = class;
  TFormSoundCollection = class;
  TFormSoundManager = class;
  TFormSoundVolumes = class;
  TFormStateMachines = class;
  TFormStretchBrush = class;
  TFormTerrainBorders = class;
  TFormTrackPointLibrary = class;
  TFormTriggerEditor = class;
  TFormWaters = class;
  TGUIEditor = class;
  TGlobalMapForm = class;
  TLightPatternForm = class;
  TLightShaderForm = class;
  TLineParametersForm = class;
  TNewMapDlg = class;
  TOSWApplicationFileIO = class;
  TOSWCadenceAbleComponent = class;
  TOSWUpdateAbleComponent = class;
  TOSWBaseSceneObject = class;
  TOSWBaseGui = class;
  TOSWBaseGuiControl = class;
  TOSWBaseGuiTextControl = class;
  TOSWCustomSceneObject = class;
  TOSWImmaterialSceneObject = class;
  TOSWSceneObject = class;
  TOSWBaseMesh = class;
  TOSWCollection = class;
  TOSWBehaviours = class;
  TOSWCadencer = class;
  TOSWCamera = class;
  TOSWCameraInvariantObject = class;
  TOSWUpdateAbleObject = class;
  TOSWColor = class;
  TOSWCoordinates = class;
  TOSWDummyCube = class;
  TOSWFogEnvironment = class;
  TOSWImageGuiControl = class;
  TOSWLensFlare = class;
  TOSWLibMaterial = class;
  TOSWMaterialLibrary = class;
  TOSWNonVisualViewer = class;
  TOSWMemoryViewer = class;
  TOSWModLibrary = class;
  TOSWObjectEffects = class;
  TOSWParserEx = class;
  TOSWParserStruct = class;
  TOSWSceneBuffer = class;
  TOSWSceneViewer = class;
  TOSWShader = class;
  TOSWSoundLibrary = class;
  TOSWSoundSamples = class;
  TOSWSprite = class;
  TOSWTextureLensFlare = class;
  TPHDRForm = class;
  TPaletteForm = class;
  TPersistentObjectList = class;
  TReplaceTilesDlg = class;
  TReplaceUnitsDlg = class;
  TResetHeightFieldDlg = class;
  TSelectionBrushForm = class;
  TTileCollisionTagCollectionForm = class;
  TTrackPointEditForm = class;
  TWaterFieldsForm = class;
  TXAIRegionManager = class;
  TXAIRegionViewer = class;
  TXAmbientThreadCollection = class;
  TXAnimationsLibrary = class;
  TXArmiesViewer = class;
  TXArrowBrush = class;
  TXBaseActor = class;
  TXGuiLayer = class;
  TXBaseControl = class;
  TXBaseProperty = class;
  TXBaseState = class;
  TXBrushSceneObject = class;
  TXButtonCollection = class;
  TXCamera = class;
  TXCameraList = class;
  TXCameraTrackList = class;
  TXCliffBlockSetLibrary = class;
  TXCloudsBlock = class;
  TXCoverManager = class;
  TXCursorsCollection = class;
  TXDMScript = class;
  TXDateTimeManager = class;
  TXDecal = class;
  TXDecalCollection = class;
  TXDecalManager = class;
  TXDecalSet = class;
  TXDecalSetList = class;
  TXDecalSetManager = class;
  TXEditManager = class;
  TXEditorBrush = class;
  TXEnvironment = class;
  TXFontCollection = class;
  TXGameManager = class;
  TXGameObject = class;
  TXGlobalMapGenerator = class;
  TXGroup = class;
  TXHeightField = class;
  TXHorizonRender = class;
  TXLODActor = class;
  TXLODActorLibItem = class;
  TXLODActorLibrary = class;
  TXLan = class;
  TXLanManager = class;
  TXLightShader = class;
  TXLocaleTable = class;
  TXLocaleTableList = class;
  TXMap = class;
  TXMaterialLibraryInterface = class;
  TXMiniMap = class;
  TXPFXCollection = class;
  TXPFXSourceLibrary = class;
  TXPHDRCollection = class;
  TXParticleCubeManager = class;
  TXPatternMask = class;
  TXPickedObjects = class;
  TXPlayer = class;
  TXPlayers = class;
  TXProject = class;
  TXProperties = class;
  TXQueryMachine = class;
  TXRace = class;
  TXRaces = class;
  TXRecordManager = class;
  TXRenderTree = class;
  TXResource = class;
  TXScenarioList = class;
  TXSeasonSet = class;
  TXSeasonSetLibrary = class;
  TXSelectionBrush = class;
  TXShadowMap = class;
  TXSkyDome = class;
  TXSoundLibrary = class;
  TXSoundLibraryCollection = class;
  TXSoundLibraryItem = class;
  TXSoundManager = class;
  TXSoundVolumes = class;
  TXSpacePartition = class;
  TXStateMachine = class;
  TXStateMachineArgs = class;
  TXStateMachineLibrary = class;
  TXStateMachineStack = class;
  TXStretchBrush = class;
  TXTerrain = class;
  TXTerrainBorders = class;
  TXTerrainData = class;
  TXTerrainDataLite = class;
  TXTerrainSet = class;
  TXTerrainSetLibrary = class;
  TXTileBlock = class;
  TXTileBlockLibrary = class;
  TXTileSeason = class;
  TXTileSeasonLibrary = class;
  TXTrackPoint = class;
  TXTrackPointLibrary = class;
  TXViewer = class;
  TXWaterFields = class;
  TXWaterManager = class;
  TXWideTable = class;
  TXWorldViewer = class;
  TfrmChildrenEditor = class;
  TfrmDebug = class;
  TfrmGameObjectEditor = class;
  TfrmObjectManager = class;

  TXEditorBrushMode = (ebmNone, ebmMove, ebmRotate, ebmScale);
  TXBrushStateType = (bstNone, bstStart, bstProcess, bstEnd);
  TXSeasonType = (stSummer, stAutumn, stWinter, stSpring);
  TFogMode = (fmLinear, fmExp, fmExp2);
  TFogDistance = (fdDefault, fdEyeRadial, fdEyePlane);
  TContextOption = (roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting, roStereo, roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers);
  TOSWShadeModel = (smDefault, smSmooth, smFlat);
  TXBrushType = (mbtNone, mbtHeight, mbtTexture, mbtCliff, mbtGameObject, mbtDecal, mbtCollision, mbtConstructor, mbtArea, mbtPattern, mbtPatternMask, mbtColor);
  TXProjectMode = (pmNone, pmEdit, pmRun);
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  TXHDRType = (htNone, htPseudoHDR);
  TVSyncMode = (vsmSync, vsmNoSync);
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x, tfAnisotropic8x, tfAnisotropic16x);
  TXWaterReflectionMode = (wrmLow, wrmMedium, wrmHigh, wrmUltra);
  TContextOptions = set of TContextOption;
  TXTerrainDataLites = array[0..7] of TXTerrainDataLite;
  TXEditManagerEvent = procedure(Sender: TObject; State: TXBrushStateType) of object;
  TXBrushGameObject = record BaseName: string; RaceName: string; Position: TAffineVector; Properties: array[0..6] of TObject; Player: TXPlayer; end;

  TAIXArgsEditor = class(TForm)
  public
    FPad2F8: array[0..19] of Byte;
  public
    procedure SetArguments(A1: TXStateMachineArgs); // @00653BF0
  end;

  TAIXEditor = class(TForm)
  public
    FPad2F8: array[0..571] of Byte;
  public
    procedure SetStateMachine(A1: TXStateMachine); // @006567D4
    procedure SetOnEnter(A1: TNotifyEvent); // @0065B2D4
    procedure SetOnExit(A1: TNotifyEvent); // @0065B314
  end;

  TAIXVarsEditor = class(TForm)
  public
    FPad2F8: array[0..31] of Byte;
  public
    procedure SetVariables(A1: TXStateMachineStack); // @00632148
  end;

  TAboutBox = class(TForm)
  public
    FPad2F8: array[0..23] of Byte;
  public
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

  TBaseList = class(TPersistentObject)
  public
    FPad8: array[0..27] of Byte;
  public
    procedure Virt40; virtual;
  end;

  TBaseVectorList = class(TBaseList)
  public
  public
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
  end;

  TAffineVectorList = class(TBaseVectorList)
  public
    FPad24: array[0..3] of Byte;
  public
  end;

  TAngleCollisionTagCollectionForm = class(TForm)
  public
    FPad2F8: array[0..71] of Byte;
  public
    procedure SetAngleCollisionTagCollection(Value: TCollection); // @007035D8
  end;

  TCameraEditForm = class(TForm)
  public
    FPad2F8: array[0..455] of Byte;
  public
    procedure SetCamera(A1: TXCamera); // @007047DC
    procedure RefreshCamera; // @007047E8
  end;

  TCameraTrackListEditForm = class(TForm)
  public
    FPad2F8: array[0..43] of Byte;
    FCameraTrackList: TXCameraTrackList;
    FPad328: array[0..7] of Byte;
  public
    procedure SetCameraTrackList(Value: TXCameraTrackList); // @006DBFE0
    property CameraTrackList: TXCameraTrackList read FCameraTrackList write SetCameraTrackList;
  end;

  TCollisionForm = class(TForm)
  public
    FPad2F8: array[0..27] of Byte;
    FMap: TXMap;
  public
    property Map: TXMap read FMap write FMap;
  end;

  TDSBaseObject = class(TObject)
  public
    FPad4: array[0..19] of Byte;
  public
    procedure Virt0; virtual;
    procedure Virt4; virtual;
    procedure Virt8; virtual;
    procedure VirtC; virtual;
    procedure Virt10; virtual;
    procedure Virt14; virtual;
    procedure Virt18; virtual;
    procedure Virt1C; virtual;
    procedure Virt20; virtual;
    procedure Virt24; virtual;
  end;

  TDSTypeBase = class(TDSBaseObject)
  public
    FPad18: array[0..27] of Byte;
  public
    procedure Virt28; virtual;
  end;

  TDSUnit = class(TDSTypeBase)
  public
    FPad34: array[0..3] of Byte;
  public
    procedure Virt2C; virtual;
    procedure Virt30; virtual;
    procedure Virt34; virtual;
    procedure Virt38; virtual;
    procedure Virt3C; virtual;
    procedure Virt40; virtual;
    procedure Virt44; virtual;
    procedure Virt48; virtual;
  end;

  TDSManager = class(TDSUnit)
  public
    FPad38: array[0..15] of Byte;
    FHasErrors: Boolean;
    FPad49: array[0..2] of Byte;
  public
    procedure Virt4C; virtual;
    property HasErrors: Boolean read FHasErrors write FHasErrors;
  end;

  TDecalConnectionForm = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
    FProject: TObject;
    FDecalSet: TXDecalSet;
    FSameRoad: Boolean;
    FPad345: array[0..2] of Byte;
    FRandKey: Int64;
    FPositions: TAffineVectorList;
  public
    procedure SetProject(Value: TObject); // @00747C54
    property Positions: TAffineVectorList read FPositions write FPositions;
    property Project: TObject read FProject write SetProject;
    property DecalSet: TXDecalSet read FDecalSet write FDecalSet;
    property SameRoad: Boolean read FSameRoad write FSameRoad;
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

  TEnvironmentForm = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
  public
    procedure SetEnvironment(A1: TXEnvironment); // @006F6CA8
  end;

  TFormAIRegion = class(TForm)
  public
    FPad2F8: array[0..151] of Byte;
    FAIRegionManager: TXAIRegionManager;
  public
    procedure SetAIRegionManager(Value: TXAIRegionManager); // @0065C488
    property AIRegionManager: TXAIRegionManager read FAIRegionManager write SetAIRegionManager;
  end;

  TFormAmbientSound = class(TForm)
  public
    FPad2F8: array[0..183] of Byte;
    FClassAmbientSound: TXAmbientThreadCollection;
  public
    procedure SetClassAmbientSound(Value: TXAmbientThreadCollection); // @00627C30
    property ClassAmbientSound: TXAmbientThreadCollection read FClassAmbientSound write SetClassAmbientSound;
  end;

  TFormAnimationPreview = class(TForm)
  public
    FPad2F8: array[0..103] of Byte;
  public
    procedure SetAnimateObject(A1: TXGameObject); // @0073B0A4
    procedure SetProject(A1: TXProject); // @0073B3B4
  end;

  TFormAnimationsLibrary = class(TForm)
  public
    FPad2F8: array[0..63] of Byte;
  public
    procedure SetAnimationsLib(A1: TXAnimationsLibrary); // @00732EA8
  end;

  TFormArrowBrush = class(TForm)
  public
    FPad2F8: array[0..115] of Byte;
  public
    procedure SetArrowBrush(A1: TXArrowBrush); // @007179A4
  end;

  TFormBehaviours = class(TForm)
  public
    FPad2F8: array[0..19] of Byte;
    FBehaviours: TOSWBehaviours;
  public
    procedure SetBehaviours(Value: TOSWBehaviours); // @006D0C20
    property Behaviours: TOSWBehaviours read FBehaviours write SetBehaviours;
  end;

  TFormButtonCollection = class(TForm)
  public
    FPad2F8: array[0..263] of Byte;
    FClassButtonCollection: TXButtonCollection;
  public
    procedure SetClassButtonCollection(Value: TXButtonCollection); // @0062EAAC
    property ClassButtonCollection: TXButtonCollection read FClassButtonCollection write SetClassButtonCollection;
  end;

  TFormCandencerSetup = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
  public
    procedure SetProject(A1: TXProject); // @00726AEC
  end;

  TFormCapture = class(TForm)
  public
    FPad2F8: array[0..203] of Byte;
  public
    constructor Create(AOwner: TComponent; Project: TXProject); reintroduce; virtual; // @006102CC
  end;

  TFormConfig = class(TForm)
  public
    FPad2F8: array[0..147] of Byte;
  public
    procedure SaveProfile; // @00785910
    procedure SelectProfile; // @00787890
  end;

  TFormCover = class(TForm)
  public
    FPad2F8: array[0..43] of Byte;
    FProject: TXProject;
  public
    property Project: TXProject read FProject write FProject;
  end;

  TFormCursorCollection = class(TForm)
  public
    FPad2F8: array[0..147] of Byte;
    FCursorCollection: TXCursorsCollection;
  public
    procedure SetCursorCollection(Value: TXCursorsCollection); // @00621DB8
    property CursorCollection: TXCursorsCollection read FCursorCollection write SetCursorCollection;
  end;

  TFormDecalCollection = class(TForm)
  public
    FPad2F8: array[0..75] of Byte;
    FDecalCollection: TXDecalCollection;
  public
    procedure SetDecalCollection(Value: TXDecalCollection); // @0062D1EC
    property DecalCollection: TXDecalCollection read FDecalCollection write SetDecalCollection;
  end;

  TFormEditActor = class(TForm)
  public
    FPad2F8: array[0..399] of Byte;
    FClassLODActor: TXLODActor;
    FPad48C: array[0..3] of Byte;
  public
    procedure SetClassLODActor(Value: TXLODActor); // @0068A670
    property ClassLODActor: TXLODActor read FClassLODActor write SetClassLODActor;
  end;

  TFormFontCollection = class(TForm)
  public
    FPad2F8: array[0..119] of Byte;
    FFontCollection: TXFontCollection;
  public
    procedure SetFontCollection(Value: TXFontCollection); // @006F99A0
    property FontCollection: TXFontCollection read FFontCollection write SetFontCollection;
  end;

  TFormGroups = class(TForm)
  public
    FPad2F8: array[0..323] of Byte;
    FPlayers: TXPlayers;
    FPad440: array[0..11] of Byte;
  public
    procedure SetPlayers(Value: TXPlayers); // @006D4C54
    function GetSelectedGroup: TXGroup; // @006D4EE0
    procedure SetSelectedGroup(Value: TXGroup); // @006D4F50
    property Players: TXPlayers read FPlayers write SetPlayers;
    property SelectedGroup: TXGroup read GetSelectedGroup write SetSelectedGroup;
  end;

  TFormHelloScreen = class(TForm)
  public
    FPad2F8: array[0..3] of Byte;
  public
  end;

  TFormInitMachine = class(TForm)
  public
    FPad2F8: array[0..75] of Byte;
  public
    procedure SetProject(A1: TXProject); // @006DC914
  end;

  TFormLODActorLibrary = class(TForm)
  public
    FPad2F8: array[0..95] of Byte;
    FProject: TXProject;
  public
    procedure SetProject(Value: TXProject); // @006F7DF8
    property Project: TXProject read FProject write SetProject;
  end;

  TFormLocaleTableList = class(TForm)
  public
    FPad2F8: array[0..87] of Byte;
  public
  end;

  TFormMapGen = class(TForm)
  public
    FPad2F8: array[0..391] of Byte;
    FProject: TXProject;
    FPad484: array[0..7] of Byte;
  public
    procedure SetProject(Value: TXProject); // @0073FC60
    property Project: TXProject read FProject write SetProject;
  end;

  TFormMapInfo = class(TForm)
  public
    FPad2F8: array[0..11] of Byte;
  public
  end;

  TFormMaterialLibrary = class(TForm)
  public
    FPad2F8: array[0..23] of Byte;
    ListBoxFrmMaterialLibraryMaterials: TListBox;
    FPad314: array[0..155] of Byte;
    FClassMaterialLibrary: TXMaterialLibraryInterface;
    FPad3B4: array[0..11] of Byte;
  public
    procedure SetClassMaterialLibrary(Value: TXMaterialLibraryInterface); // @0061EE14
    procedure ListBoxFrmMaterialLibraryMaterialsClick(A1: TObject); // @0061F044
    property ClassMaterialLibrary: TXMaterialLibraryInterface read FClassMaterialLibrary write SetClassMaterialLibrary;
  end;

  TFormMaterialLibraryInterfaceCollection = class(TForm)
  public
    FPad2F8: array[0..51] of Byte;
    FProject: TXProject;
  public
    procedure SetProject(Value: TXProject); // @00620FB0
    property Project: TXProject read FProject write SetProject;
  end;

  TFormOSWMaterialLibrary = class(TForm)
  public
    FPad2F8: array[0..119] of Byte;
    FClassMaterialLibrary: TOSWMaterialLibrary;
    FPad374: array[0..7] of Byte;
  public
    procedure SetClassMaterialLibrary(Value: TOSWMaterialLibrary); // @00664510
    property ClassMaterialLibrary: TOSWMaterialLibrary read FClassMaterialLibrary write SetClassMaterialLibrary;
  end;

  TFormPFXManager = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
    FPFXCollection: TXPFXCollection;
  public
    procedure SetPFXCollection(Value: TXPFXCollection); // @00666D98
    property PFXCollection: TXPFXCollection read FPFXCollection write SetPFXCollection;
  end;

  TFormPFXSourceEditor = class(TForm)
  public
    FPad2F8: array[0..2003] of Byte;
    FPFXSourceLibrary: TXPFXSourceLibrary;
    FObjectEffects: TOSWObjectEffects;
  public
    procedure SetPFXSourceLibrary(Value: TXPFXSourceLibrary); // @00696728
    procedure SetObjectEffects(Value: TOSWObjectEffects); // @00696908
    property PFXSourceLibrary: TXPFXSourceLibrary read FPFXSourceLibrary write SetPFXSourceLibrary;
    property ObjectEffects: TOSWObjectEffects read FObjectEffects write SetObjectEffects;
  end;

  TFormPlayers = class(TForm)
  public
    FPad2F8: array[0..195] of Byte;
  public
    procedure SetPlayers(A1: TXPlayers); // @007114F4
  end;

  TFormProject = class(TForm)
  public
    FPad2F8: array[0..51] of Byte;
    FProject: TXProject;
  public
    procedure SetProject(Value: TXProject); // @006DDE2C
    property Project: TXProject read FProject write SetProject;
  end;

  TFormProperties = class(TForm)
  public
    FPad2F8: array[0..2035] of Byte;
    FClassProperties: TXProperties;
    FPadAF0: array[0..7] of Byte;
    FAnimationsLibrary: TXAnimationsLibrary;
  public
    procedure SetClassProperties(Value: TXProperties); // @0067A068
    procedure DisabledBaseFields; // @0068560C
    procedure EnabledBaseFields; // @00685938
    property ClassProperties: TXProperties read FClassProperties write SetClassProperties;
    property AnimationsLibrary: TXAnimationsLibrary read FAnimationsLibrary write FAnimationsLibrary;
  end;

  TFormRaceList = class(TForm)
  public
    FPad2F8: array[0..143] of Byte;
    FClassRaces: TXRaces;
    FPad38C: array[0..3] of Byte;
  public
    procedure SetClassRaces(Value: TXRaces); // @006DFD64
    property ClassRaces: TXRaces read FClassRaces write SetClassRaces;
  end;

  TFormResource = class(TForm)
  public
    FPad2F8: array[0..303] of Byte;
  public
    procedure SetProject(A1: TXProject); // @006FD1AC
  end;

  TFormRestartProperties = class(TForm)
  public
    FPad2F8: array[0..135] of Byte;
    FProject: TXProject;
  public
    property Project: TXProject read FProject write FProject;
  end;

  TFormScenarios = class(TForm)
  public
    FPad2F8: array[0..75] of Byte;
    FScenarioList: TXScenarioList;
  public
    procedure SetScenarioList(Value: TXScenarioList); // @0071D3E4
    property ScenarioList: TXScenarioList read FScenarioList write SetScenarioList;
  end;

  TFormSceneObjectInfo = class(TForm)
  public
    FPad2F8: array[0..179] of Byte;
  public
    class procedure Execute(Obj: TOSWBaseSceneObject; Cadencer: TOSWCadencer); // @0068E78C
  end;

  TFormSecondViewer = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
  public
  end;

  TFormSoundCollection = class(TForm)
  public
    FPad2F8: array[0..59] of Byte;
    FClassSoundCollection: TXSoundLibraryCollection;
    FPad338: array[0..7] of Byte;
  public
    procedure SetClassSoundCollection(Value: TXSoundLibraryCollection); // @00629700
    property ClassSoundCollection: TXSoundLibraryCollection read FClassSoundCollection write SetClassSoundCollection;
  end;

  TFormSoundManager = class(TForm)
  public
    FPad2F8: array[0..123] of Byte;
    FSoundManager: TXSoundManager;
  public
    procedure SetSoundManager(Value: TXSoundManager); // @0062A598
    property SoundManager: TXSoundManager read FSoundManager write SetSoundManager;
  end;

  TFormSoundVolumes = class(TForm)
  public
    FPad2F8: array[0..179] of Byte;
    FProject: TXProject;
  public
    procedure SetClassSoundVolumes(A1: TXSoundVolumes); // @00625394
    property Project: TXProject read FProject write FProject;
  end;

  TFormStateMachines = class(TForm)
  public
    FPad2F8: array[0..51] of Byte;
    FProject: TXProject;
    FPad330: array[0..3] of Byte;
  public
    procedure SetStateMachineLibrary(A1: TXStateMachineLibrary); // @006547C8
    property Project: TXProject read FProject write FProject;
  end;

  TFormStretchBrush = class(TForm)
  public
    FPad2F8: array[0..159] of Byte;
  public
    procedure SetStretchBrush(A1: TXStretchBrush); // @00718F60
  end;

  TFormTerrainBorders = class(TForm)
  public
    FPad2F8: array[0..111] of Byte;
  public
    procedure SetTerrainBorders(A1: TXTerrainBorders); // @00738D28
  end;

  TFormTrackPointLibrary = class(TForm)
  public
    FPad2F8: array[0..55] of Byte;
  public
    function Execute(Value: TXTrackPointLibrary): TFormTrackPointLibrary; // @0073A5D0
  end;

  TFormTriggerEditor = class(TForm)
  public
    FPad2F8: array[0..143] of Byte;
    FProject: TXProject;
  public
    procedure SetProject(Value: TXProject); // @006D8354
    property Project: TXProject read FProject write SetProject;
  end;

  TFormWaters = class(TForm)
  public
    FPad2F8: array[0..339] of Byte;
    FWaterManager: TXWaterManager;
  public
    procedure SetWaterManager(Value: TXWaterManager); // @00723D90
    property WaterManager: TXWaterManager read FWaterManager write SetWaterManager;
  end;

  TGUIEditor = class(TForm)
  public
    FPad2F8: array[0..283] of Byte;
    FBaseControl: TXBaseControl;
  public
    procedure SetBaseControl(Value: TXBaseControl); // @00715C28
    property BaseControl: TXBaseControl read FBaseControl write SetBaseControl;
  end;

  TGlobalMapForm = class(TForm)
  public
    FPad2F8: array[0..563] of Byte;
    FProject: TObject;
  public
    procedure SetProject(Value: TObject); // @00745F08
    property Project: TObject read FProject write SetProject;
  end;

  TLightPatternForm = class(TForm)
  public
    FPad2F8: array[0..31] of Byte;
    FProject: TObject;
  public
    property Project: TObject read FProject write FProject;
  end;

  TLightShaderForm = class(TForm)
  public
    FPad2F8: array[0..71] of Byte;
  public
    procedure SetLightShader(A1: TXLightShader); // @00737390
  end;

  TLineParametersForm = class(TForm)
  public
    FPad2F8: array[0..35] of Byte;
  public
  end;

  TNewMapDlg = class(TForm)
  public
    FPad2F8: array[0..55] of Byte;
    ComboBoxInitialTerrainBlock: TComboBox;
    FPad334: array[0..31] of Byte;
    FTerrain: TXTerrain;
    FSeasonSet: TXSeasonSet;
    FSeasonSetLibrary: TXSeasonSetLibrary;
    FPad360: array[0..4] of Byte;
    FMapWidth: Byte;
    FMapHeight: Byte;
    FPad367: array[0..0] of Byte;
    FRandomHeight: Boolean;
    FChooseTerrainBlock: Boolean;
    FPad36A: array[0..1] of Byte;
  public
    procedure SetSeasonSet(A1: TXSeasonSet); // @006FE9FC
    procedure SetEditAllowed(A1: Boolean); // @006FF0EC
    procedure SetMap(A1: TXMap); // @006FF4F0
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property SeasonSet: TXSeasonSet read FSeasonSet write FSeasonSet;
    property SeasonSetLibrary: TXSeasonSetLibrary read FSeasonSetLibrary write FSeasonSetLibrary;
    property MapWidth: Byte read FMapWidth write FMapWidth;
    property MapHeight: Byte read FMapHeight write FMapHeight;
    property RandomHeight: Boolean read FRandomHeight write FRandomHeight;
    property ChooseTerrainBlock: Boolean read FChooseTerrainBlock write FChooseTerrainBlock;
  end;

  TOSWApplicationFileIO = class(TComponent)
  public
    FPad30: array[0..3] of Byte;
    FModLibrary: TOSWModLibrary;
    FPad38: array[0..7] of Byte;
  public
    procedure Virt30; virtual;
    property ModLibrary: TOSWModLibrary read FModLibrary;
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
    FPad48: array[0..7] of Byte;
    FScaling: TOSWCoordinates;
    FPad54: array[0..15] of Byte;
    FVisible: Boolean;
    FPad65: array[0..6] of Byte;
    FShowAxes: Boolean;
    FPad6D: array[0..50] of Byte;
  public
    procedure SetVisible(A1: Boolean); virtual;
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
    procedure SetRollAngle(A1: Single); // @004DC8B8
    function GetRollAngle: Single; // @004DCBE4
    procedure SetShowAxes(Value: Boolean); // @004DCCA4
    function GetIndex: Integer; // @004DCD10
    function GetBehaviours: TOSWBehaviours; // @004DDB60
    function GetEffects: TOSWObjectEffects; // @004DDBAC
    property Position: TOSWCoordinates read FPosition write FPosition;
    property Scaling: TOSWCoordinates read FScaling write FScaling;
    property Count: Integer read GetCount;
    property AbsolutePosition: TVector4f read GetAbsolutePosition;
    property RollAngle: Single read GetRollAngle write SetRollAngle;
    property Index: Integer read GetIndex;
    property Behaviours: TOSWBehaviours read GetBehaviours;
    property Effects: TOSWObjectEffects read GetEffects;
    property Scale: TOSWCoordinates read FScaling;
    property Visible: Boolean read FVisible write SetVisible;
    property ShowAxes: Boolean read FShowAxes write SetShowAxes;
  end;

  TOSWBaseGui = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..115] of Byte;
  public
    procedure VirtB0; virtual;
    procedure VirtB4; virtual;
    procedure VirtB8; virtual;
    procedure VirtBC; virtual;
    procedure VirtC0; virtual;
    procedure VirtC4; virtual;
    procedure VirtC8; virtual;
    procedure VirtCC; virtual;
    procedure VirtD0; virtual;
    procedure VirtD4; virtual;
    procedure VirtD8; virtual;
    procedure VirtDC; virtual;
    procedure VirtE0; virtual;
    procedure VirtE4; virtual;
  end;

  TOSWBaseGuiControl = class(TOSWBaseGui)
  public
    FPad114: array[0..115] of Byte;
  public
    procedure VirtE8; virtual;
    procedure VirtEC; virtual;
    procedure VirtF0; virtual;
    procedure VirtF4; virtual;
    procedure VirtF8; virtual;
    procedure VirtFC; virtual;
    procedure Virt100; virtual;
    procedure Virt104; virtual;
    procedure Virt108; virtual;
    procedure Virt10C; virtual;
    procedure Virt110; virtual;
    procedure Virt114; virtual;
    procedure Virt118; virtual;
    procedure Virt11C; virtual;
    procedure Virt120; virtual;
    procedure Virt124; virtual;
    procedure Virt128; virtual;
    procedure Virt12C; virtual;
    procedure Virt130; virtual;
    procedure Virt134; virtual;
  end;

  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
  public
    FPad188: array[0..131] of Byte;
  public
    procedure Virt138; virtual;
    procedure Virt13C; virtual;
    procedure Virt140; virtual;
    procedure Virt144; virtual;
    procedure Virt148; virtual;
    procedure Virt14C; virtual;
    procedure Virt150; virtual;
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..7] of Byte;
  public
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  public
  public
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  public
  public
  end;

  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FPadA8: array[0..51] of Byte;
  public
    procedure VirtB0; virtual;
    procedure VirtB4; virtual;
    procedure VirtB8; virtual;
    procedure VirtBC; virtual;
    procedure VirtC0; virtual;
    procedure VirtC4; virtual;
    procedure VirtC8; virtual;
    procedure VirtCC; virtual;
    procedure VirtD0; virtual;
    procedure VirtD4; virtual;
    procedure VirtD8; virtual;
    procedure VirtDC; virtual;
    procedure VirtE0; virtual;
  end;

  TOSWCollection = class(TPersistent)
  public
    FPad4: array[0..11] of Byte;
  public
    procedure VirtC; virtual;
    procedure Virt10; virtual;
    procedure Virt14; virtual;
    procedure Virt18; virtual;
  end;

  TOSWBehaviours = class(TOSWCollection)
  public
  public
  end;

  TOSWCadencer = class(TComponent)
  public
    FPad30: array[0..15] of Byte;
    FEnabled: Boolean;
    FPad41: array[0..146] of Byte;
  public
    procedure SetEnabled(Value: Boolean); // @0051D698
    property Enabled: Boolean read FEnabled write SetEnabled;
  end;

  TOSWCamera = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..19] of Byte;
    FTargetObject: TOSWBaseSceneObject;
    FPadB8: array[0..19] of Byte;
    FSceneScaleX: Single;
    FSceneScaleY: Single;
    FPadD4: array[0..19] of Byte;
  public
    procedure SetTargetObject(Value: TOSWBaseSceneObject); // @004DFE90
    procedure SetSceneScaleX(Value: Single); // @004E0234
    procedure SetSceneScaleY(Value: Single); // @004E0270
    property SceneScaleX: Single read FSceneScaleX write SetSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write SetSceneScaleY;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write SetTargetObject;
  end;

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  public
    FPadA8: array[0..3] of Byte;
  public
  end;

  TOSWUpdateAbleObject = class(TPersistent)
  public
    FPad4: array[0..19] of Byte;
  public
    procedure VirtC; virtual;
    procedure Virt10; virtual;
  end;

  TOSWColor = class(TOSWUpdateAbleObject)
  public
    FColor: TVector4f;
    FPad28: array[0..3] of Byte;
  public
    procedure SetColorVector(const A1: TVector4f); // @004FB738
    property Color: TVector4f read FColor write SetColorVector;
  end;

  TOSWCoordinates = class(TOSWUpdateAbleObject)
  public
    FPad18: array[0..3] of Byte;
    FX: Single;
    FY: Single;
    FZ: Single;
    FPad28: array[0..7] of Byte;
  public
    procedure Translate(const A1: TVector3f); // @00A125B8
    procedure SetAsVector(const A1: TVector4f); // @00A12794
    function GetAsAffineVector: TVector3f; // @00A127EC
    procedure SetCoordinate(Index: Integer; Value: Single); // @00A127F8
    property AsAffineVector: TVector3f read GetAsAffineVector;
    property X: Single index 0 read FX write SetCoordinate;
    property Y: Single index 1 read FY write SetCoordinate;
    property Z: Single index 2 read FZ write SetCoordinate;
  end;

  TOSWDummyCube = class(TOSWCameraInvariantObject)
  public
    FPadAC: array[0..27] of Byte;
  public
  end;

  TOSWFogEnvironment = class(TOSWUpdateAbleObject)
  public
    FPad18: array[0..3] of Byte;
    FFogColor: TOSWColor;
    FFogStart: Single;
    FFogEnd: Single;
    FFogMode: TFogMode;
    FFogDistance: TFogDistance;
    FPad2A: array[0..1] of Byte;
  public
    procedure SetFogColor(Value: TOSWColor); // @004E26E0
    procedure SetFogStart(Value: Single); // @004E26F8
    procedure SetFogEnd(Value: Single); // @004E2714
    procedure SetFogMode(Value: TFogMode); // @004E27CC
    procedure SetFogDistance(Value: TFogDistance); // @004E27D8
    property FogColor: TOSWColor read FFogColor write SetFogColor;
    property FogStart: Single read FFogStart write SetFogStart;
    property FogEnd: Single read FFogEnd write SetFogEnd;
    property FogMode: TFogMode read FFogMode write SetFogMode;
    property FogDistance: TFogDistance read FFogDistance write SetFogDistance;
  end;

  TOSWImageGuiControl = class(TOSWBaseGuiTextControl)
  public
    FPad20C: array[0..87] of Byte;
  public
    procedure Virt154; virtual;
    procedure Virt158; virtual;
    procedure Virt15C; virtual;
    procedure Virt160; virtual;
    procedure Virt164; virtual;
    procedure Virt168; virtual;
    procedure Virt16C; virtual;
  end;

  TOSWLensFlare = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..135] of Byte;
  public
  end;

  TOSWLibMaterial = class(TCollectionItem)
  public
    FPadC: array[0..119] of Byte;
  public
  end;

  TOSWMaterialLibrary = class(TOSWCadenceAbleComponent)
  public
    FPad30: array[0..35] of Byte;
  public
    procedure Virt34; virtual;
    procedure Virt38; virtual;
    procedure ReloadTextures; // @005040B8
  end;

  TOSWNonVisualViewer = class(TComponent)
  public
    FBuffer: TOSWSceneBuffer;
    FWidth: Integer;
    FHeight: Integer;
    FPad3C: array[0..27] of Byte;
  public
    procedure Virt30; virtual;
    procedure Virt34; virtual;
    procedure Virt38; virtual;
    procedure Render(BaseObject: TOSWBaseSceneObject); virtual;
    procedure Virt40; virtual;
    procedure SetCamera(Value: TOSWCamera); // @004E46B4
    function GetCamera: TOSWCamera; // @004E46C0
    procedure SetBuffer(Value: TOSWSceneBuffer); // @004E46CC
    procedure SetWidth(Value: Integer); // @004E46F4
    procedure SetHeight(Value: Integer); // @004E4718
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
  end;

  TOSWMemoryViewer = class(TOSWNonVisualViewer)
  public
    FPad58: array[0..3] of Byte;
  public
  end;

  TOSWModLibrary = class(TObject)
  public
    FPad4: array[0..15] of Byte;
    FFileCount: Integer;
    FPad18: array[0..15] of Byte;
  public
    property FileCount: Integer read FFileCount write FFileCount;
  end;

  TOSWObjectEffects = class(TOSWCollection)
  public
    FPad10: array[0..7] of Byte;
  public
  end;

  TOSWParserEx = class(TObject)
  public
    FPad4: array[0..11] of Byte;
  public
    constructor Create; reintroduce; virtual; // @00A1A690
    function GetCount: Integer; // @00A1B06C
    function GetSection(A1: Integer): TOSWParserStruct; // @00A1B074
    function LoadFromFile(const A1: string): Boolean; // @00A1B09C
    property Count: Integer read GetCount;
    property Section[A1: Integer]: TOSWParserStruct read GetSection;
  end;

  TOSWParserStruct = class(TObject)
  public
    FPad4: array[0..23] of Byte;
  public
    procedure Virt0; virtual;
    function GetCount: Integer; // @00A17844
    function GetChild(const A1: string): TOSWParserStruct; // @00A1788C
    function ReadAsBoolean(const A1: string; A2: Boolean): Boolean; // @00A18648
    function ReadAsInteger(const A1: string; A2: Integer): Integer; // @00A18920
    function ReadAsSingle(const A1: string; A2: Single): Single; // @00A189B0
    function ReadAsString(const A1: string; const A2: string): string; // @00A18A40
    function IsExists(const A1: string): Boolean; // @00A1A44C
    property Count: Integer read GetCount;
    property Child[const A1: string]: TOSWParserStruct read GetChild;
  end;

  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  public
    FPad18: array[0..247] of Byte;
    FFaceCulling: Boolean;
    FFogEnable: Boolean;
    FLighting: Boolean;
    FPad113: array[0..0] of Byte;
    FBackgroundColor: TColor;
    FPad118: array[0..3] of Byte;
    FAmbientColor: TOSWColor;
    FPad120: array[0..2] of Byte;
    FContextOptions: TContextOptions;
    FShadeModel: TOSWShadeModel;
    FPad126: array[0..5] of Byte;
    FFogEnvironment: TOSWFogEnvironment;
    FPad130: array[0..123] of Byte;
  public
    function CreateSnapShotBitmap: TBitmap; // @004E30E8
    procedure SetBackgroundColor(Value: TColor); // @004E427C
    procedure SetAmbientColor(Value: TOSWColor); // @004E428C
    procedure SetContextOptions(Value: TContextOptions); // @004E42E4
    procedure SetFaceCulling(Value: Boolean); // @004E4320
    procedure SetLighting(Value: Boolean); // @004E4330
    procedure SetShadeModel(Value: TOSWShadeModel); // @004E438C
    procedure SetFogEnable(Value: Boolean); // @004E439C
    procedure SetFogEnvironment(Value: TOSWFogEnvironment); // @004E43AC
    property FogEnvironment: TOSWFogEnvironment read FFogEnvironment write SetFogEnvironment;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor;
    property AmbientColor: TOSWColor read FAmbientColor write SetAmbientColor;
    property ContextOptions: TContextOptions read FContextOptions write SetContextOptions;
    property FaceCulling: Boolean read FFaceCulling write SetFaceCulling;
    property FogEnable: Boolean read FFogEnable write SetFogEnable;
    property Lighting: Boolean read FLighting write SetLighting;
    property ShadeModel: TOSWShadeModel read FShadeModel write SetShadeModel;
  end;

  TOSWSceneViewer = class(TWinControl)
  public
    FPad204: array[0..75] of Byte;
  public
    procedure VirtC8; virtual;
    procedure VirtCC; virtual;
    procedure VirtD0; virtual;
    function FramesPerSecond: Single; // @0058EEC0
    procedure ResetPerformanceMonitor; // @0058EED8
  end;

  TOSWShader = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean;
    FPad31: array[0..22] of Byte;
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
    procedure SetEnabled(Value: Boolean); // @004FD638
    property Enabled: Boolean read FEnabled write SetEnabled;
  end;

  TOSWSoundLibrary = class(TComponent)
  public
    FSamples: TOSWSoundSamples;
  public
    procedure SetSamples(Value: TOSWSoundSamples); // @00527C58
    property Samples: TOSWSoundSamples read FSamples write SetSamples;
  end;

  TOSWSoundSamples = class(TCollection)
  public
    FPad18: array[0..3] of Byte;
  public
    procedure ReloadSoundSamples; // @00527B84
  end;

  TOSWSprite = class(TOSWCustomSceneObject)
  public
    FPadA8: array[0..211] of Byte;
  public
  end;

  TOSWTextureLensFlare = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..239] of Byte;
  public
  end;

  TPHDRForm = class(TForm)
  public
    FPad2F8: array[0..363] of Byte;
  public
    procedure SetPHDRCollection(A1: TXPHDRCollection); // @0072CA24
  end;

  TPaletteForm = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
    SelectionBrushButton: TSpeedButton;
    FPad340: array[0..119] of Byte;
    TrackBarBrushSize: TTrackBar;
    FPad3BC: array[0..123] of Byte;
    SpeedButtonSelectRefresh: TSpeedButton;
    CheckBoxSelectDecals: TCheckBox;
    FPad440: array[0..3] of Byte;
    CheckListBoxSelectPlayers: TCheckListBox;
    CheckBoxSelectionAutoRefresh: TCheckBox;
    FPad44C: array[0..87] of Byte;
    RadioButtonColorNone: TRadioButton;
    FPad4A8: array[0..35] of Byte;
  public
    procedure PanelsCheck(A1: Integer); // @00707EF8
    procedure PrepareList; // @00708704
    procedure CorrectMainFormMenu(A1: TObject); // @0070988C
    procedure BuildTerrainsGallery(A1: TObject); // @007099D8
    procedure BuildSelectionPalette(A1: TObject); // @0070BC9C
  end;

  TPersistentObjectList = class(TPersistentObject)
  public
    FPad8: array[0..3] of Byte;
    FCount: Integer;
    FPad10: array[0..7] of Byte;
    FOwnsObjects: Boolean;
    FPad19: array[0..2] of Byte;
  public
    procedure Virt40; virtual;
    procedure Virt44; virtual;
    procedure Virt48; virtual;
    procedure Virt4C; virtual;
    constructor Create; reintroduce; // @00A1FC58
    function Add(A1: TObject): Integer; // @00A1FCDC
    function Get(A1: Integer): TObject; // @00A1FE7C
    property Count: Integer read FCount write FCount;
    property OwnsObjects: Boolean read FOwnsObjects write FOwnsObjects;
  end;

  TReplaceTilesDlg = class(TForm)
  public
    FPad2F8: array[0..39] of Byte;
  public
    procedure SetProject(A1: TXProject); // @0074AE20
  end;

  TReplaceUnitsDlg = class(TForm)
  public
    FPad2F8: array[0..71] of Byte;
    FProject: TXProject;
  public
    property Project: TXProject read FProject write FProject;
  end;

  TResetHeightFieldDlg = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
    FProject: TXProject;
  public
    property Project: TXProject read FProject write FProject;
  end;

  TSelectionBrushForm = class(TLineParametersForm)
  public
    FPad31C: array[0..39] of Byte;
  public
    procedure SetSelectionBrush(A1: TXSelectionBrush); // @006FACEC
  end;

  TTileCollisionTagCollectionForm = class(TForm)
  public
    FPad2F8: array[0..55] of Byte;
  public
    procedure SetTileCollisionTagCollection(Value: TCollection); // @007061F4
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary); // @00706200
  end;

  TTrackPointEditForm = class(TForm)
  public
    FPad2F8: array[0..139] of Byte;
  public
    procedure SetTrackPoint(A1: TXTrackPoint); // @006681C4
  end;

  TWaterFieldsForm = class(TForm)
  public
    FPad2F8: array[0..67] of Byte;
  public
    procedure SetWaterFields(A1: TXWaterFields); // @007488EC
  end;

  TXAIRegionManager = class(TOSWUpdateAbleComponent)
  public
    FPad30: array[0..27] of Byte;
  public
  end;

  TXAIRegionViewer = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..27] of Byte;
  public
  end;

  TXAmbientThreadCollection = class(TObject)
  public
    FPad4: array[0..15] of Byte;
  public
    procedure Virt0; virtual;
  end;

  TXAnimationsLibrary = class(TObject)
  public
    FPad4: array[0..15] of Byte;
  public
    procedure Virt0; virtual;
  end;

  TXArmiesViewer = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..7] of Byte;
    FPlayers: TXPlayers;
    FPadAC: array[0..3] of Byte;
  public
    property Players: TXPlayers read FPlayers write FPlayers;
  end;

  TXArrowBrush = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..115] of Byte;
  public
  end;

  TXBaseActor = class(TOSWBaseMesh)
  public
    FPadDC: array[0..119] of Byte;
  public
    procedure VirtE4; virtual;
    procedure VirtE8; virtual;
    procedure VirtEC; virtual;
  end;

  TXGuiLayer = class(TOSWImageGuiControl)
  public
    FPad264: array[0..23] of Byte;
  public
    procedure Virt170; virtual;
    procedure Virt174; virtual;
  end;

  TXBaseControl = class(TXGuiLayer)
  public
    FPad27C: array[0..303] of Byte;
  public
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

  TXBaseState = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    FName: string;
    FPadC: array[0..19] of Byte;
  public
    procedure Virt0; virtual;
    procedure Virt4; virtual;
    procedure Virt8; virtual;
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
    property Name: string read FName write FName;
  end;

  TXBrushSceneObject = class(TObject)
  public
    FSceneObject: TOSWBaseSceneObject;
    FPad8: array[0..47] of Byte;
  public
    property SceneObject: TOSWBaseSceneObject read FSceneObject write FSceneObject;
  end;

  TXButtonCollection = class(TCollection)
  public
    FPad18: array[0..3] of Byte;
    FMaterialLibraryInterface: TXMaterialLibraryInterface;
    FPad20: array[0..7] of Byte;
  public
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
  end;

  TXCamera = class(TOSWCamera)
  public
    FPadE8: array[0..747] of Byte;
  public
    procedure SetTargetX(A1: Single); // @00918A8C
    procedure SetTargetY(A1: Single); // @00918ACC
    function GetTargetX: Single; // @00918B10
    function GetTargetY: Single; // @00918B28
    property TargetX: Single read GetTargetX write SetTargetX;
    property TargetY: Single read GetTargetY write SetTargetY;
  end;

  TXCameraList = class(TList)
  public
    FPad10: array[0..267] of Byte;
    FMainCamera: TXCamera;
  public
    property MainCamera: TXCamera read FMainCamera write FMainCamera;
  end;

  TXCameraTrackList = class(TOSWUpdateAbleComponent)
  public
    FPad30: array[0..23] of Byte;
  public
  end;

  TXCliffBlockSetLibrary = class(TList)
  public
    FPad10: array[0..23] of Byte;
  public
    procedure Unload; // @009CCDB0
  end;

  TXCloudsBlock = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..1739] of Byte;
  public
  end;

  TXCoverManager = class(TObject)
  public
    FPad4: array[0..167] of Byte;
  public
    procedure LoadFromTextFile(const A1: string); // @0058B1BC
  end;

  TXCursorsCollection = class(TCollection)
  public
    FPad18: array[0..11] of Byte;
  public
  end;

  TXDMScript = class(TDSManager)
  public
    FPad4C: array[0..179] of Byte;
  public
    function GetQueryMachine: TXQueryMachine; // @0085FED8
    property QueryMachine: TXQueryMachine read GetQueryMachine;
  end;

  TXDateTimeManager = class(TObject)
  public
    FPad4: array[0..23] of Byte;
    FEnabled: Boolean;
    FPad1D: array[0..6] of Byte;
  public
    property Enabled: Boolean read FEnabled write FEnabled;
  end;

  TXDecal = class(TOSWCustomSceneObject)
  public
    FPadA8: array[0..175] of Byte;
  public
    procedure SetTexRollAngle(Value: Single); // @00985304
    function GetTexRollAngle: Single; // @00985344
    property TexRollAngle: Single read GetTexRollAngle write SetTexRollAngle;
  end;

  TXDecalCollection = class(TCollection)
  public
    FPad18: array[0..15] of Byte;
  public
  end;

  TXDecalManager = class(TObject)
  public
    FPad4: array[0..31] of Byte;
  public
    procedure Clear; // @00987C40
  end;

  TXDecalSet = class(TObject)
  public
    FName: string;
    FPad8: array[0..43] of Byte;
  public
    property Name: string read FName write FName;
  end;

  TXDecalSetList = class(TPersistentObjectList)
  public
    FPad1C: array[0..19] of Byte;
  public
    procedure LoadFromFile(const A1: string); // @0097C6B0
  end;

  TXDecalSetManager = class(TObject)
  public
    FPad4: array[0..27] of Byte;
    FDecalSetList: TXDecalSetList;
    FPad24: array[0..27] of Byte;
  public
    procedure BuildConnections(const AName: string; APositions: TAffineVectorList; A3: Double = 0; A4: Double = 0); // @0097E3BC
    property DecalSetList: TXDecalSetList read FDecalSetList write FDecalSetList;
  end;

  TXEditManager = class(TObject)
  public
    FPad4: array[0..351] of Byte;
    FPickedObjects: TXPickedObjects;
    FPad168: array[0..33] of Byte;
    FModified: Boolean;
    FPad18B: array[0..70] of Byte;
    FBrushObjectsMoved: Boolean;
    FBrushModifiers: TShiftState;
    FPad1D4: array[0..3] of Byte;
    FOnPicked: TXEditManagerEvent;
    FPad1E0: array[0..271] of Byte;
  public
    procedure SetEditBrushType(A1: TXBrushType); // @008A9E48
    function EditorBrush: TXEditorBrush; // @008A9E4C
    procedure UpdatePicked; // @008AA084
    procedure DestroyPickedGameObjects; // @008AA26C
    property PickedObjects: TXPickedObjects read FPickedObjects write FPickedObjects;
    property Modified: Boolean read FModified write FModified;
    property BrushObjectsMoved: Boolean read FBrushObjectsMoved write FBrushObjectsMoved;
    property BrushModifiers: TShiftState read FBrushModifiers write FBrushModifiers;
    property OnPicked: TXEditManagerEvent read FOnPicked write FOnPicked;
  end;

  TXEditorBrush = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..143] of Byte;
    FMode: TXEditorBrushMode;
    FShowGroupTransform: Boolean;
    FShowWorldTransform: Boolean;
    FPad133: array[0..220] of Byte;
    FShowBoundingBox: Boolean;
    FShowCustAABBinSP: Boolean;
    FPad212: array[0..6] of Byte;
    FShowTrackPoints: Boolean;
    FPad21A: array[0..1] of Byte;
  public
    procedure AddTargetObject(A1: TOSWBaseSceneObject); // @008B21F0
    function GetTargetObjectByIndex(A1: Integer): TXBrushSceneObject; // @008B226C
    function GetTargetsCount: Integer; // @008B22A8
    property Mode: TXEditorBrushMode read FMode write FMode;
    property ShowGroupTransform: Boolean read FShowGroupTransform write FShowGroupTransform;
    property ShowWorldTransform: Boolean read FShowWorldTransform write FShowWorldTransform;
    property ShowBoundingBox: Boolean read FShowBoundingBox write FShowBoundingBox;
    property ShowCustAABBinSP: Boolean read FShowCustAABBinSP write FShowCustAABBinSP;
    property ShowTrackPoints: Boolean read FShowTrackPoints write FShowTrackPoints;
    property TargetsCount: Integer read GetTargetsCount;
    property TargetObjectByIndex[A1: Integer]: TXBrushSceneObject read GetTargetObjectByIndex;
  end;

  TXEnvironment = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..11] of Byte;
    FSkyDome: TXSkyDome;
    FPadB0: array[0..3] of Byte;
    FCloudsBlock: TXCloudsBlock;
    FLensFlare: TOSWLensFlare;
    FTexturedLensFlare: TOSWTextureLensFlare;
    FPadC0: array[0..7] of Byte;
    FParticleCubeManager: TXParticleCubeManager;
    FPadCC: array[0..55] of Byte;
  public
    function GetLensFlareTextured: Boolean; // @005B5AC4
    procedure SetLensFlareTextured(Value: Boolean); // @005B5AD8
    property SkyDome: TXSkyDome read FSkyDome;
    property CloudsBlock: TXCloudsBlock read FCloudsBlock;
    property LensFlare: TOSWLensFlare read FLensFlare;
    property TexturedLensFlare: TOSWTextureLensFlare read FTexturedLensFlare;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write FParticleCubeManager;
    property LensFlareTextured: Boolean read GetLensFlareTextured write SetLensFlareTextured;
  end;

  TXFontCollection = class(TCollection)
  public
  public
    procedure ReloadFonts; // @005BE250
  end;

  TXGameManager = class(TObject)
  public
    FPad4: array[0..259] of Byte;
    FPlayer: TXPlayer;
    FPad10C: array[0..135] of Byte;
  public
    procedure SetPlayer(A1: TXPlayer); // @008AC270
    property Player: TXPlayer read FPlayer write FPlayer;
  end;

  TXGameObject = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..7] of Byte;
    FPlayer: TXPlayer;
    FGroup: TXGroup;
    FPadB0: array[0..23] of Byte;
    FObjectData: TXProperties;
    FTrackPoint: TXTrackPoint;
    FPadD0: array[0..231] of Byte;
  public
    function GetStateMachine: TXStateMachine; // @00936B88
    function GetStateMachineEnabled: Boolean; // @00936BA8
    procedure SetRunProperties(AProperties: TXProperties; const APosition: TAffineVector; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty); // @0093A6C4
    function GetLODActor: TXLODActor; // @0093AF44
    function GetCustomName: string; // @0093B6FC
    function GetBaseName: string; // @0093B76C
    function GetPlayerName: string; // @0093B80C
    procedure ExecuteState(const A1: string); // @0093DCC4
    function GetLibMaterial: TOSWLibMaterial; // @00940950
    property Player: TXPlayer read FPlayer write FPlayer;
    property Group: TXGroup read FGroup write FGroup;
    property ObjectData: TXProperties read FObjectData write FObjectData;
    property TrackPoint: TXTrackPoint read FTrackPoint write FTrackPoint;
    property StateMachine: TXStateMachine read GetStateMachine;
    property StateMachineEnabled: Boolean read GetStateMachineEnabled;
    property LODActor: TXLODActor read GetLODActor;
    property CustomName: string read GetCustomName;
    property BaseName: string read GetBaseName;
    property PlayerName: string read GetPlayerName;
    property LibMaterial: TOSWLibMaterial read GetLibMaterial;
  end;

  TXGlobalMapGenerator = class(TObject)
  public
    FPad4: array[0..259] of Byte;
    FRandKey: Int64;
    FPad110: array[0..163] of Byte;
  public
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

  TXGroup = class(TCollectionItem)
  public
    FName: string;
    FPad10: array[0..415] of Byte;
  public
    function GetGameObject(A1: Integer): TXGameObject; // @009255A8
    procedure AddGameObject(A1: TXGameObject); // @009255F8
    function GetCountGameObjects: Integer; // @009257D0
    procedure CalcCentralPosition; // @00927274
    property GameObject[A1: Integer]: TXGameObject read GetGameObject;
    property Name: string read FName write FName;
    property CountGameObjects: Integer read GetCountGameObjects;
  end;

  TXHeightField = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..11] of Byte;
    FMaterialLibrary: TOSWMaterialLibrary;
    FPadB0: array[0..24] of Byte;
    FDrawMode: THeightFieldDrawMode;
    FGrids: THeightFieldGrids;
    FPadCB: array[0..128] of Byte;
    FTriangleCount: Integer;
    FPad150: array[0..3] of Byte;
    FScaleX: Single;
    FScaleY: Single;
    FPad15C: array[0..12] of Byte;
    FCacheDirty: Boolean;
    FPad16A: array[0..21] of Byte;
    FCoverEnabled: Boolean;
    FCoverPPLEnabled: Boolean;
    FPad182: array[0..1] of Byte;
    FSelfShadowing: Boolean;
    FPad185: array[0..30] of Byte;
  public
    function GetNoCachedTileBlock(A1: Single; A2: Single): TXTileBlock; // @0099112C
    function IsCachedInfo: Boolean; // @00993F5C
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write FMaterialLibrary;
    property DrawMode: THeightFieldDrawMode read FDrawMode write FDrawMode;
    property Grids: THeightFieldGrids read FGrids write FGrids;
    property TriangleCount: Integer read FTriangleCount write FTriangleCount;
    property ScaleX: Single read FScaleX write FScaleX;
    property ScaleY: Single read FScaleY write FScaleY;
    property CacheDirty: Boolean read FCacheDirty write FCacheDirty;
    property CoverEnabled: Boolean read FCoverEnabled write FCoverEnabled;
    property CoverPPLEnabled: Boolean read FCoverPPLEnabled write FCoverPPLEnabled;
    property SelfShadowing: Boolean read FSelfShadowing write FSelfShadowing;
  end;

  TXHorizonRender = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..99] of Byte;
    FEnabled: Boolean;
    FPad105: array[0..26] of Byte;
  public
    procedure UpdateHorizonTexture; // @008E9E74
    property Enabled: Boolean read FEnabled write FEnabled;
  end;

  TXLODActor = class(TXBaseActor)
  public
    FPad154: array[0..31] of Byte;
    FLibActorName: string;
    FPad178: array[0..103] of Byte;
  public
    property LibActorName: string read FLibActorName write FLibActorName;
  end;

  TXLODActorLibItem = class(TCollectionItem)
  public
    FPadC: array[0..19] of Byte;
  public
    function GetMaterialLibraryInterface: TXMaterialLibraryInterface; // @0057BD88
    property MaterialLibraryInterface: TXMaterialLibraryInterface read GetMaterialLibraryInterface;
  end;

  TXLODActorLibrary = class(TCollection)
  public
    FPad18: array[0..23] of Byte;
  public
    function GetLibItemsByName(const A1: string): TXLODActorLibItem; // @0057C068
    property LibraryEntryNamed[const A1: string]: TXLODActorLibItem read GetLibItemsByName;
  end;

  TXLan = class(TObject)
  public
    FPad4: array[0..23] of Byte;
    FMode: Byte;
    FPad1D: array[0..66] of Byte;
    FBytesReceived: Int64;
    FBytesSent: Int64;
    FPad70: array[0..115] of Byte;
  public
    procedure Virt0; virtual;
    procedure Virt4; virtual;
    procedure Virt8; virtual;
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
    property Mode: Byte read FMode write FMode;
    property BytesReceived: Int64 read FBytesReceived write FBytesReceived;
    property BytesSent: Int64 read FBytesSent write FBytesSent;
  end;

  TXLanManager = class(TXLan)
  public
    FPadE4: array[0..11] of Byte;
  public
    procedure Virt40; virtual;
    procedure Virt44; virtual;
    procedure Virt48; virtual;
    procedure Virt4C; virtual;
  end;

  TXLightShader = class(TOSWShader)
  public
    FPad48: array[0..123] of Byte;
  public
  end;

  TXLocaleTable = class(TObject)
  public
    FPad4: array[0..11] of Byte;
  public
    procedure Virt0; virtual;
    function GetValueByKey(const A1: string): string; // @005F7FEC
    property ValueByKey[const A1: string]: string read GetValueByKey;
  end;

  TXLocaleTableList = class(TObject)
  public
    FPad4: array[0..15] of Byte;
  public
  end;

  TXMap = class(TObject)
  public
    FPad4: array[0..19] of Byte;
    FSeasonSet: TXSeasonSet;
    FPad1C: array[0..7] of Byte;
    FWaterFields: TXWaterFields;
    FWaterManager: TXWaterManager;
    FCoverManager: TXCoverManager;
    FPHDRCollection: TXPHDRCollection;
    FPad34: array[0..91] of Byte;
  public
    procedure SetSeasonSet(A1: TXSeasonSet); // @008A4614
    property SeasonSet: TXSeasonSet read FSeasonSet write FSeasonSet;
    property WaterFields: TXWaterFields read FWaterFields write FWaterFields;
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager;
    property CoverManager: TXCoverManager read FCoverManager write FCoverManager;
    property PHDRCollection: TXPHDRCollection read FPHDRCollection write FPHDRCollection;
  end;

  TXMaterialLibraryInterface = class(TComponent)
  public
    FPad30: array[0..7] of Byte;
    FMaterialLibrary: TOSWMaterialLibrary;
    FPad3C: array[0..11] of Byte;
  public
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
  end;

  TXMiniMap = class(TOSWSprite)
  public
    FPad17C: array[0..7] of Byte;
    FPBuffer: TOSWMemoryViewer;
    FPad188: array[0..7] of Byte;
    FChanged: Boolean;
    FPad191: array[0..190] of Byte;
  public
    property PBuffer: TOSWMemoryViewer read FPBuffer;
    property Changed: Boolean read FChanged write FChanged;
  end;

  TXPFXCollection = class(TCollection)
  public
    FPad18: array[0..55] of Byte;
  public
  end;

  TXPFXSourceLibrary = class(TCollection)
  public
    FPad18: array[0..3] of Byte;
  public
  end;

  TXPHDRCollection = class(TObject)
  public
    FPad4: array[0..19] of Byte;
  public
  end;

  TXParticleCubeManager = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    FVisible: Boolean;
    FPad9: array[0..22] of Byte;
  public
    property Visible: Boolean read FVisible write FVisible;
  end;

  TXPatternMask = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..63] of Byte;
  public
  end;

  TXPickedObjects = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    FObjects: TPersistentObjectList;
    FPadC: array[0..7] of Byte;
  public
    procedure Virt0; virtual;
    procedure PickObject(A1: TObject); virtual;
    procedure UnpickObject(Obj: TObject); virtual;
    procedure ClearPickedObjects; virtual;
    function GetPickedObject(A1: Integer): TObject; // @008CE45C
    function CountOfPickedObjects: Integer; // @008CE63C
    procedure PickAllGameObjects; // @008CE644
    procedure PickSpecialGameObjectsByLast; // @008CE6AC
    property Objects: TPersistentObjectList read FObjects write FObjects;
    property PickedObject[A1: Integer]: TObject read GetPickedObject;
  end;

  TXPlayer = class(TObject)
  public
    FPad4: array[0..43] of Byte;
    FGroups: TCollection;
    FPad34: array[0..75] of Byte;
  public
    function AddNewGroup: TXGroup; // @00900AA8
    property Groups: TCollection read FGroups write FGroups;
  end;

  TXPlayers = class(TOSWCadenceAbleComponent)
  public
    FPad30: array[0..19] of Byte;
    FScenarios: TXScenarioList;
    FPad48: array[0..103] of Byte;
  public
    function GetGameManagerPlayer(const A1: string): TXPlayer; // @00902490
    property Scenarios: TXScenarioList read FScenarios write FScenarios;
    property GameManagerPlayer[const A1: string]: TXPlayer read GetGameManagerPlayer;
  end;

  TXProject = class(TComponent)
  public
    FPad30: array[0..27] of Byte;
    FMachineLibrary: TXStateMachineLibrary;
    FResource: TXResource;
    FViewer: TXViewer;
    FPad58: array[0..3] of Byte;
    FMap: TXMap;
    FPlayers: TXPlayers;
    FEditManager: TXEditManager;
    FGameManager: TXGameManager;
    FRecordManager: TXRecordManager;
    FCadencer: TOSWCadencer;
    FMode: TXProjectMode;
    FPad75: array[0..6] of Byte;
    FFileNameGameMap: string;
    FPad80: array[0..7] of Byte;
    FSoundManager: TXSoundManager;
    FPad8C: array[0..55] of Byte;
    FMouseRayX: Single;
    FMouseRayZ: Single;
    FMouseRayY: Single;
    FPadD0: array[0..195] of Byte;
    FSnapShotBitmap: TBitmap;
    FPad198: array[0..19] of Byte;
    FDecalSetManager: TXDecalSetManager;
    FGlobalMapGen: TXGlobalMapGenerator;
    FPad1B4: array[0..27] of Byte;
    FClipCursor: Boolean;
    FPad1D1: array[0..2] of Byte;
  public
    function GetRaces: TXRaces; // @0086A0F8
    procedure SetMode(Value: TXProjectMode); // @0086A274
    function GetRenderTree: TXRenderTree; // @0086A280
    function GetTerrain: TXTerrain; // @0086A288
    function GetDateTimeManager: TXDateTimeManager; // @0086A2A8
    function GetDecalManager: TXDecalManager; // @0086A2B0
    function GetSpacePartition: TXSpacePartition; // @0086A2C8
    function GetGuiBaseControl: TXBaseControl; // @0086A2D8
    function GetAIRegionManager: TXAIRegionManager; // @0086A2F0
    function GetCameraTrackList: TXCameraTrackList; // @0086A2F8
    function GetCamera: TXCamera; // @0086A310
    function GetSoundVolumes: TXSoundVolumes; // @0086A324
    function GetAmbientSound: TXAmbientThreadCollection; // @0086A334
    constructor CreateInitialized(AOwner: TComponent; const FileName: string; Windowed: Boolean; Handle: HWND; Form: TForm); reintroduce; // @0086ACCC
    procedure LoadFromFileProject(const A1: string); // @0086B3F8
    procedure SaveToFileGameMap(const A1: string); // @0086C394
    function LoadFromFileGameMap(const A1: string; const A2: string; A3: Boolean): Boolean; // @0086E378
    procedure ReplaySaveToFile(const A1: string; const A2: string); // @0086E6DC
    procedure NewGameMap(A1: Integer; A2: Integer; A3: Byte; A4: Integer); // @008701C0
    procedure MouseMove(A1: TObject; A2: TShiftState; A3: Integer; A4: Integer); // @00870B34
    procedure MouseDown(A1: TObject; A2: TMouseButton; A3: TShiftState; A4: Integer; A5: Integer); // @00870C88
    procedure MouseUp(A1: TObject; A2: TMouseButton; A3: TShiftState; A4: Integer; A5: Integer); // @00870DE8
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @00870F34
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @00871070
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @008711AC
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @008712EC
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @008713B8
    procedure KeyPress(Sender: TObject; var Key: Char); // @00871480
    procedure Resize(A1: TObject); // @0087148C
    function GetProgressPauseMode: Boolean; // @008716C8
    procedure SetProgressPauseMode(Value: Boolean); // @008716D8
    procedure DoOnActivate; // @00871884
    procedure DoOnDeactivate; // @00871948
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @00871A70
    function GetAntiAliasing: TOSWAntiAliasing; // @00871AA0
    procedure DoClipCursor(A1: Boolean); // @00871AAC
    procedure SetClipCursor(Value: Boolean); // @00871B6C
    procedure ShowPerformance(A1: Boolean; A2: Boolean; A3: Boolean; A4: Boolean; A5: Boolean); // @00871CD8
    procedure CalcPerformanceLan; // @00871EE0
    function EvaluateScript(const A1: string): Boolean; // @00871F68
    function EvaluateThread(const A1: string): Boolean; // @00871F7C
    property MachineLibrary: TXStateMachineLibrary read FMachineLibrary;
    property Resource: TXResource read FResource;
    property Viewer: TXViewer read FViewer;
    property RenderTree: TXRenderTree read GetRenderTree;
    property Terrain: TXTerrain read GetTerrain;
    property Map: TXMap read FMap;
    property Races: TXRaces read GetRaces;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Players: TXPlayers read FPlayers;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property DecalManager: TXDecalManager read GetDecalManager;
    property Cadencer: TOSWCadencer read FCadencer;
    property Mode: TXProjectMode read FMode write SetMode;
    property FileNameGameMap: string read FFileNameGameMap write FFileNameGameMap;
    property EditManager: TXEditManager read FEditManager;
    property GameManager: TXGameManager read FGameManager;
    property RecordManager: TXRecordManager read FRecordManager;
    property GuiBaseControl: TXBaseControl read GetGuiBaseControl;
    property AIRegionManager: TXAIRegionManager read GetAIRegionManager;
    property MouseRayX: Single read FMouseRayX write FMouseRayX;
    property MouseRayY: Single read FMouseRayY write FMouseRayY;
    property MouseRayZ: Single read FMouseRayZ write FMouseRayZ;
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property Camera: TXCamera read GetCamera;
    property SoundVolumes: TXSoundVolumes read GetSoundVolumes;
    property AmbientSound: TXAmbientThreadCollection read GetAmbientSound;
    property SoundManager: TXSoundManager read FSoundManager;
    property ProgressPauseMode: Boolean read GetProgressPauseMode write SetProgressPauseMode;
    property SnapShotBitmap: TBitmap read FSnapShotBitmap;
    property DecalSetManager: TXDecalSetManager read FDecalSetManager write FDecalSetManager;
    property GlobalMapGen: TXGlobalMapGenerator read FGlobalMapGen write FGlobalMapGen;
    property AntiAliasing: TOSWAntiAliasing read GetAntiAliasing write SetAntiAliasing;
    property ClipCursor: Boolean read FClipCursor write SetClipCursor;
  end;

  TXProperties = class(TObject)
  public
    FOwner: TXProperties;
    FPad8: array[0..91] of Byte;
  public
    property Owner: TXProperties read FOwner write FOwner;
  end;

  TXQueryMachine = class(TOSWUpdateAbleComponent)
  public
    FStateMachine: TXStateMachine;
    FPad34: array[0..107] of Byte;
  public
    property StateMachine: TXStateMachine read FStateMachine write FStateMachine;
  end;

  TXRace = class(TCollectionItem)
  public
    FPadC: array[0..43] of Byte;
  public
  end;

  TXRaces = class(TCollection)
  public
    FPad18: array[0..7] of Byte;
  public
  end;

  TXRecordManager = class(TXLanManager)
  public
    FPadF0: array[0..91] of Byte;
  public
    procedure Initialize; // @008A0F9C
  end;

  TXRenderTree = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..19] of Byte;
    FTerrain: TXTerrain;
    FEnvironment: TXEnvironment;
    FCameraList: TXCameraList;
    FPadC0: array[0..3] of Byte;
    FShadowMap: TXShadowMap;
    FSelectionBrush: TXSelectionBrush;
    FPadCC: array[0..6] of Byte;
    FShadowEnable: Boolean;
    FPadD4: array[0..3] of Byte;
    FWorldViewer: TXWorldViewer;
    FPatternMask: TXPatternMask;
    FArmiesViewer: TXArmiesViewer;
    FAIRegionViewer: TXAIRegionViewer;
    FPadE8: array[0..7] of Byte;
    FArrowBrush: TXArrowBrush;
    FPadF4: array[0..39] of Byte;
    FMiniMap: TXMiniMap;
    FPad120: array[0..23] of Byte;
    FStretchBrush: TXStretchBrush;
    FPad13C: array[0..7] of Byte;
    FHorizonRender: TXHorizonRender;
    FPad148: array[0..4] of Byte;
    FHDRType: TXHDRType;
    FPad14E: array[0..1] of Byte;
    FTerrainBorders: TXTerrainBorders;
    FPad154: array[0..11] of Byte;
    FDOFEnable: Boolean;
    FSSAOEnable: Boolean;
    FFXAAEnable: Boolean;
    FPad163: array[0..0] of Byte;
  public
    procedure SetHDRType(Value: TXHDRType); // @005F5544
    procedure SetShadowEnable(Value: Boolean); // @005F685C
    property ShadowMap: TXShadowMap read FShadowMap;
    property SelectionBrush: TXSelectionBrush read FSelectionBrush;
    property Terrain: TXTerrain read FTerrain;
    property Environment: TXEnvironment read FEnvironment;
    property CameraList: TXCameraList read FCameraList;
    property ShadowEnable: Boolean read FShadowEnable write SetShadowEnable;
    property WorldViewer: TXWorldViewer read FWorldViewer;
    property PatternMask: TXPatternMask read FPatternMask;
    property ArmiesViewer: TXArmiesViewer read FArmiesViewer;
    property AIRegionViewer: TXAIRegionViewer read FAIRegionViewer;
    property ArrowBrush: TXArrowBrush read FArrowBrush;
    property StretchBrush: TXStretchBrush read FStretchBrush;
    property MiniMap: TXMiniMap read FMiniMap;
    property HDRType: TXHDRType read FHDRType write SetHDRType;
    property HorizonRender: TXHorizonRender read FHorizonRender;
    property TerrainBorders: TXTerrainBorders read FTerrainBorders;
    property DOFEnable: Boolean read FDOFEnable write FDOFEnable;
    property SSAOEnable: Boolean read FSSAOEnable write FSSAOEnable;
    property FXAAEnable: Boolean read FFXAAEnable write FFXAAEnable;
  end;

  TXResource = class(TObject)
  public
    FPad4: array[0..7] of Byte;
    FDirPath: string;
    FPad10: array[0..15] of Byte;
    FTileBlockLibrary: TXTileBlockLibrary;
    FPad24: array[0..23] of Byte;
    FCoverManagerFileName: string;
    FPad40: array[0..15] of Byte;
    FSeasonSetLibrary: TXSeasonSetLibrary;
    FPad54: array[0..7] of Byte;
    FDecalCollection: TXDecalCollection;
    FPad60: array[0..7] of Byte;
    FButtonCollection: TXButtonCollection;
    FPad6C: array[0..11] of Byte;
    FSoundLibraryCollection: TXSoundLibraryCollection;
    FPad7C: array[0..11] of Byte;
    FPFXCollection: TXPFXCollection;
    FPad8C: array[0..3] of Byte;
    FPFXSourceLibrary: TXPFXSourceLibrary;
    FPad94: array[0..11] of Byte;
    FLODActorLibrary: TXLODActorLibrary;
    FPadA4: array[0..75] of Byte;
    FCursorsCollection: TXCursorsCollection;
    FPadF4: array[0..3] of Byte;
    FFontCollection: TXFontCollection;
    FPadFC: array[0..19] of Byte;
    FTileCollisionTagCollection: TCollection;
    FPad114: array[0..3] of Byte;
    FAngleCollisionTagCollection: TCollection;
    FPad11C: array[0..27] of Byte;
    FLocaleTable: TXLocaleTable;
    FLocaleTableList: TXLocaleTableList;
    FWideTable: TXWideTable;
    FPad144: array[0..11] of Byte;
    FBrushMaterialLibrary: TXMaterialLibraryInterface;
    FAnimationsLibrary: TXAnimationsLibrary;
    FTrackPointLibrary: TXTrackPointLibrary;
    FPad15C: array[0..27] of Byte;
    FTileSeasonLibrary: TXTileSeasonLibrary;
    FPad17C: array[0..3] of Byte;
    FDecalSetListFileName: string;
    FPad184: array[0..27] of Byte;
  public
    procedure UnloadTextures(A1: Boolean); // @008C2C0C
    property DirPath: string read FDirPath write FDirPath;
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write FTileBlockLibrary;
    property CoverManagerFileName: string read FCoverManagerFileName write FCoverManagerFileName;
    property SeasonSetLibrary: TXSeasonSetLibrary read FSeasonSetLibrary write FSeasonSetLibrary;
    property DecalCollection: TXDecalCollection read FDecalCollection write FDecalCollection;
    property ButtonCollection: TXButtonCollection read FButtonCollection write FButtonCollection;
    property SoundLibraryCollection: TXSoundLibraryCollection read FSoundLibraryCollection write FSoundLibraryCollection;
    property PFXCollection: TXPFXCollection read FPFXCollection write FPFXCollection;
    property PFXSourceLibrary: TXPFXSourceLibrary read FPFXSourceLibrary write FPFXSourceLibrary;
    property LODActorLibrary: TXLODActorLibrary read FLODActorLibrary write FLODActorLibrary;
    property CursorsCollection: TXCursorsCollection read FCursorsCollection write FCursorsCollection;
    property FontCollection: TXFontCollection read FFontCollection write FFontCollection;
    property TileCollisionTagCollection: TCollection read FTileCollisionTagCollection write FTileCollisionTagCollection;
    property AngleCollisionTagCollection: TCollection read FAngleCollisionTagCollection write FAngleCollisionTagCollection;
    property LocaleTable: TXLocaleTable read FLocaleTable write FLocaleTable;
    property LocaleTableList: TXLocaleTableList read FLocaleTableList write FLocaleTableList;
    property WideTable: TXWideTable read FWideTable write FWideTable;
    property BrushMaterialLibrary: TXMaterialLibraryInterface read FBrushMaterialLibrary write FBrushMaterialLibrary;
    property AnimationsLibrary: TXAnimationsLibrary read FAnimationsLibrary write FAnimationsLibrary;
    property TrackPointLibrary: TXTrackPointLibrary read FTrackPointLibrary write FTrackPointLibrary;
    property TileSeasonLibrary: TXTileSeasonLibrary read FTileSeasonLibrary write FTileSeasonLibrary;
    property DecalSetListFileName: string read FDecalSetListFileName write FDecalSetListFileName;
  end;

  TXScenarioList = class(TObject)
  public
    FPad4: array[0..35] of Byte;
  public
  end;

  TXSeasonSet = class(TObject)
  public
    FPad4: array[0..19] of Byte;
    FSeasonIndex: TXSeasonType;
    FPad19: array[0..2] of Byte;
    FTerrainSetLibrary: TXTerrainSetLibrary;
    FPad20: array[0..103] of Byte;
  public
    function GetSeason(A1: TXSeasonType): TXTerrainSet; // @0058B918
    procedure SetDefaultIndex(A1: TXSeasonType); // @0058B924
    function GetDefaultSeason: TXTerrainSet; // @0058B950
    property SeasonIndex: TXSeasonType read FSeasonIndex write FSeasonIndex;
    property TerrainSetLibrary: TXTerrainSetLibrary read FTerrainSetLibrary write FTerrainSetLibrary;
    property DefaultSeason: TXTerrainSet read GetDefaultSeason;
    property Season[A1: TXSeasonType]: TXTerrainSet read GetSeason;
  end;

  TXSeasonSetLibrary = class(TList)
  public
    FDefaultIndex: Integer;
    FPad14: array[0..7] of Byte;
  public
    procedure SetDefaultIndex(A1: Integer); // @0058BA88
    function GetDefaultSet: TXSeasonSet; // @0058BAAC
    property DefaultIndex: Integer read FDefaultIndex write FDefaultIndex;
    property DefaultSet: TXSeasonSet read GetDefaultSet;
  end;

  TXSelectionBrush = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..59] of Byte;
  public
  end;

  TXShadowMap = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..239] of Byte;
    FLightShader: TXLightShader;
    FPad194: array[0..27] of Byte;
  public
    property LightShader: TXLightShader read FLightShader;
  end;

  TXSkyDome = class(TOSWCameraInvariantObject)
  public
    FPadAC: array[0..3] of Byte;
    FVisible: Boolean;
    FPadB1: array[0..58] of Byte;
  public
    property Visible: Boolean read FVisible write FVisible;
  end;

  TXSoundLibrary = class(TOSWSoundLibrary)
  public
    FPad34: array[0..7] of Byte;
  public
  end;

  TXSoundLibraryCollection = class(TCollection)
  public
  public
    function GetItems(A1: Integer): TXSoundLibraryItem; // @009E0030
    property Items[A1: Integer]: TXSoundLibraryItem read GetItems;
  end;

  TXSoundLibraryItem = class(TCollectionItem)
  public
    FSoundLibrary: TXSoundLibrary;
  public
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @009DFFF4
    property SoundLibrary: TXSoundLibrary read FSoundLibrary write SetSoundLibrary;
  end;

  TXSoundManager = class(TObject)
  public
    FPad4: array[0..3] of Byte;
  public
  end;

  TXSoundVolumes = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..7] of Byte;
  public
  end;

  TXSpacePartition = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..319] of Byte;
  public
  end;

  TXStateMachine = class(TObject)
  public
    FPad4: array[0..19] of Byte;
    FStack: TXStateMachineStack;
    FArgs: TXStateMachineArgs;
    FPad20: array[0..11] of Byte;
  public
    function GetStates(A1: Integer): TXBaseState; // @009E1D38
    function StateCount: Integer; // @009E1DEC
    property Stack: TXStateMachineStack read FStack write FStack;
    property Args: TXStateMachineArgs read FArgs write FArgs;
    property States[A1: Integer]: TXBaseState read GetStates;
  end;

  TXStateMachineArgs = class(TObject)
  public
    FPad4: array[0..11] of Byte;
  public
  end;

  TXStateMachineLibrary = class(TObject)
  public
    FPad4: array[0..7] of Byte;
  public
    procedure Virt0; virtual;
  end;

  TXStateMachineStack = class(TObject)
  public
    FPad4: array[0..7] of Byte;
  public
    procedure Virt0; virtual;
  end;

  TXStretchBrush = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..111] of Byte;
  public
  end;

  TXTerrain = class(TOSWDummyCube)
  public
    FTerrainData: TXTerrainData;
    FHeightField: TXHeightField;
    FPadD0: array[0..3] of Byte;
    FWidth: Integer;
    FHeight: Integer;
    FPadDC: array[0..11] of Byte;
    FTerrainBorders: TXTerrainBorders;
    FPadEC: array[0..3] of Byte;
  public
    procedure SetWidth(Value: Integer); // @0098862C
    procedure SetHeight(Value: Integer); // @00988638
    procedure Reset(A1: Byte); // @00988660
    procedure ResetRandomHeight; // @009886A0
    procedure Update; // @009886D8
    property TerrainBorders: TXTerrainBorders read FTerrainBorders write FTerrainBorders;
    property HeightField: TXHeightField read FHeightField;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property TerrainData: TXTerrainData read FTerrainData;
  end;

  TXTerrainBorders = class(TOSWSceneObject)
  public
    FGrids: TXTerrainDataLites;
    FPadC8: array[0..151] of Byte;
  public
    property Grids: TXTerrainDataLites read FGrids write FGrids;
  end;

  TXTerrainData = class(TObject)
  public
    FWidth: Integer;
    FHeight: Integer;
    FPadC: array[0..91] of Byte;
  public
    function GetTileInf(A1: Integer; A2: Integer): TXTileInf; // @009AA51C
    procedure SetTileInf(A1: Integer; A2: Integer; A3: TXTileInf); // @009AA56C
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
  end;

  TXTerrainDataLite = class(TObject)
  public
    FWidth: Integer;
    FPad8: array[0..31] of Byte;
  public
    function GetTileInf(A1: Integer; A2: Integer): TXTileInf; // @005B3060
    procedure SetTileInf(A1: Integer; A2: Integer; A3: TXTileInf); // @005B30B0
    property Width: Integer read FWidth write FWidth;
  end;

  TXTerrainSet = class(TObject)
  public
    FPad4: array[0..3] of Byte;
    FDefaultIndex: Integer;
    FPadC: array[0..19] of Byte;
  public
    procedure SetDefaultIndex(A1: Integer); // @009A9B34
    function GetTileBlock(A1: Integer): TXTileBlock; // @009A9B60
    function FindTileBlock(const A1: string): Integer; // @009A9CA4
    property DefaultIndex: Integer read FDefaultIndex write FDefaultIndex;
    property TileBlock[A1: Integer]: TXTileBlock read GetTileBlock;
  end;

  TXTerrainSetLibrary = class(TPersistentObjectList)
  public
    FTileBlockLibrary: TXTileBlockLibrary;
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary;
    FPad24: array[0..7] of Byte;
  public
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary); // @009A9E9C
    procedure SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary); // @009A9EA8
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write SetTileBlockLibrary;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read FCliffBlockSetLibrary write SetCliffBlockSetLibrary;
  end;

  TXTileBlock = class(TObject)
  public
    FPad4: array[0..19] of Byte;
    FTileBlockName: string;
    FPad1C: array[0..31] of Byte;
  public
    property TileBlockName: string read FTileBlockName write FTileBlockName;
  end;

  TXTileBlockLibrary = class(TPersistentObjectList)
  public
    FPad1C: array[0..11] of Byte;
  public
    procedure Unload; // @00558220
  end;

  TXTileSeason = class(TObject)
  public
    FPad4: array[0..19] of Byte;
  public
    function GetTexNameBySeason(Season: TXSeasonType): string; // @005F9B1C
    property TexNameBySeason[Season: TXSeasonType]: string read GetTexNameBySeason;
  end;

  TXTileSeasonLibrary = class(TObject)
  public
    FPad4: array[0..7] of Byte;
  public
    function GetTileSeasonByTexName(const TexName: string): TXTileSeason; // @005F9D58
    property TileSeasonByTexName[const TexName: string]: TXTileSeason read GetTileSeasonByTexName;
  end;

  TXTrackPoint = class(TObject)
  public
    FEnabled: Boolean;
    FPad5: array[0..370] of Byte;
  public
    procedure Virt0; virtual;
    property Enabled: Boolean read FEnabled write FEnabled;
  end;

  TXTrackPointLibrary = class(TObject)
  public
    FPad4: array[0..7] of Byte;
  public
  end;

  TXViewer = class(TComponent)
  public
    FPad30: array[0..3] of Byte;
    FWindowViewer: TOSWSceneViewer;
    FPad38: array[0..131] of Byte;
  public
    function GetHandle: HWND; // @00591090
    procedure SetHandle(Value: HWND); // @005910A4
    function GetBuffer: TOSWSceneBuffer; // @00591444
    function GetVSyncMode: TVSyncMode; // @005914C8
    procedure SetVSyncMode(Value: TVSyncMode); // @005914D0
    function GetOnMouseDown: TMouseEvent; // @00591794
    procedure SetOnMouseDown(Value: TMouseEvent); // @005917A0
    function GetOnMouseUp: TMouseEvent; // @005917B8
    procedure SetOnMouseUp(Value: TMouseEvent); // @005917C4
    function GetOnMouseMove: TMouseMoveEvent; // @005917DC
    procedure SetOnMouseMove(Value: TMouseMoveEvent); // @005917E8
    function GetOnMouseWheel: TMouseWheelEvent; // @00591800
    procedure SetOnMouseWheel(Value: TMouseWheelEvent); // @0059180C
    function GetWidth: Integer; // @0059186C
    procedure SetWidth(Value: Integer); // @00591898
    function GetHeight: Integer; // @005918D0
    procedure SetHeight(Value: Integer); // @005918FC
    function GetLeft: Integer; // @00591934
    procedure SetLeft(Value: Integer); // @0059193C
    function GetTop: Integer; // @00591948
    procedure SetTop(Value: Integer); // @00591950
    function GetAlign: TAlign; // @0059195C
    procedure SetAlign(Value: TAlign); // @00591964
    procedure BeginUpdate; // @00591D9C
    procedure EndUpdate; // @00591DD0
    procedure SetTextureFilteringQuality(Value: TOSWTextureFilteringQuality); // @00591E04
    function GetTextureFilteringQuality: TOSWTextureFilteringQuality; // @00591E7C
    procedure SetSize(A1: Integer; A2: Integer); // @00591EC0
    property Handle: HWND read GetHandle write SetHandle;
    property WindowViewer: TOSWSceneViewer read FWindowViewer;
    property Buffer: TOSWSceneBuffer read GetBuffer;
    property VSyncMode: TVSyncMode read GetVSyncMode write SetVSyncMode;
    property OnMouseDown: TMouseEvent read GetOnMouseDown write SetOnMouseDown;
    property OnMouseUp: TMouseEvent read GetOnMouseUp write SetOnMouseUp;
    property OnMouseMove: TMouseMoveEvent read GetOnMouseMove write SetOnMouseMove;
    property OnMouseWheel: TMouseWheelEvent read GetOnMouseWheel write SetOnMouseWheel;
    property Width: Integer read GetWidth write SetWidth;
    property Height: Integer read GetHeight write SetHeight;
    property Left: Integer read GetLeft write SetLeft;
    property Top: Integer read GetTop write SetTop;
    property Align: TAlign read GetAlign write SetAlign;
    property TextureFilteringQuality: TOSWTextureFilteringQuality read GetTextureFilteringQuality write SetTextureFilteringQuality;
  end;

  TXWaterFields = class(TObject)
  public
    FPad4: array[0..11] of Byte;
  public
  end;

  TXWaterManager = class(TObject)
  public
    FReflectionMode: TXWaterReflectionMode;
    FPad5: array[0..26] of Byte;
  public
    procedure SetReflectionMode(Value: TXWaterReflectionMode); // @009CE118
    property ReflectionMode: TXWaterReflectionMode read FReflectionMode write SetReflectionMode;
  end;

  TXWideTable = class(TObject)
  public
    FPad4: array[0..19] of Byte;
  public
    procedure Virt0; virtual;
    function GetValueByKey(const A1: string): WideString; // @005F950C
    property ValueByKey[const A1: string]: WideString read GetValueByKey;
  end;

  TXWorldViewer = class(TOSWBaseSceneObject)
  public
    FPadA0: array[0..55] of Byte;
    FCollisionVisible: Boolean;
    FTopologyVisible: Boolean;
    FPadDA: array[0..1] of Byte;
  public
    property CollisionVisible: Boolean read FCollisionVisible write FCollisionVisible;
    property TopologyVisible: Boolean read FTopologyVisible write FTopologyVisible;
  end;

  TfrmChildrenEditor = class(TForm)
  public
    FPad2F8: array[0..71] of Byte;
  public
    procedure SetGameObject(A1: TXGameObject); // @006D2018
  end;

  TfrmDebug = class(TForm)
  public
    FPad2F8: array[0..91] of Byte;
  public
    procedure ExecuteState(const A1: string); // @00A23898
  end;

  TfrmGameObjectEditor = class(TForm)
  public
    FPad2F8: array[0..31] of Byte;
    FGameObject: TXGameObject;
  public
    procedure SetGameObject(Value: TXGameObject); // @0068F2E0
    property GameObject: TXGameObject read FGameObject write SetGameObject;
  end;

  TfrmObjectManager = class(TForm)
  public
    FPad2F8: array[0..51] of Byte;
    FPlayers: TXPlayers;
  public
    procedure SetPlayers(Value: TXPlayers); // @006D29A4
    property Players: TXPlayers read FPlayers write SetPlayers;
  end;

implementation

procedure TAIXArgsEditor.SetArguments(A1: TXStateMachineArgs);
begin
end;

procedure TAIXEditor.SetStateMachine(A1: TXStateMachine);
begin
end;

procedure TAIXEditor.SetOnEnter(A1: TNotifyEvent);
begin
end;

procedure TAIXEditor.SetOnExit(A1: TNotifyEvent);
begin
end;

procedure TAIXVarsEditor.SetVariables(A1: TXStateMachineStack);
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

procedure TBaseList.Virt40;
begin
end;

procedure TBaseVectorList.Virt44;
begin
end;

procedure TBaseVectorList.Virt48;
begin
end;

procedure TBaseVectorList.Virt4C;
begin
end;

procedure TBaseVectorList.Virt50;
begin
end;

procedure TBaseVectorList.Virt54;
begin
end;

procedure TBaseVectorList.Virt58;
begin
end;

procedure TBaseVectorList.Virt5C;
begin
end;

procedure TBaseVectorList.Virt60;
begin
end;

procedure TBaseVectorList.Virt64;
begin
end;

procedure TBaseVectorList.Virt68;
begin
end;

procedure TAngleCollisionTagCollectionForm.SetAngleCollisionTagCollection(Value: TCollection);
begin
end;

procedure TCameraEditForm.SetCamera(A1: TXCamera);
begin
end;

procedure TCameraEditForm.RefreshCamera;
begin
end;

procedure TCameraTrackListEditForm.SetCameraTrackList(Value: TXCameraTrackList);
begin
end;

procedure TDSBaseObject.Virt0;
begin
end;

procedure TDSBaseObject.Virt4;
begin
end;

procedure TDSBaseObject.Virt8;
begin
end;

procedure TDSBaseObject.VirtC;
begin
end;

procedure TDSBaseObject.Virt10;
begin
end;

procedure TDSBaseObject.Virt14;
begin
end;

procedure TDSBaseObject.Virt18;
begin
end;

procedure TDSBaseObject.Virt1C;
begin
end;

procedure TDSBaseObject.Virt20;
begin
end;

procedure TDSBaseObject.Virt24;
begin
end;

procedure TDSTypeBase.Virt28;
begin
end;

procedure TDSUnit.Virt2C;
begin
end;

procedure TDSUnit.Virt30;
begin
end;

procedure TDSUnit.Virt34;
begin
end;

procedure TDSUnit.Virt38;
begin
end;

procedure TDSUnit.Virt3C;
begin
end;

procedure TDSUnit.Virt40;
begin
end;

procedure TDSUnit.Virt44;
begin
end;

procedure TDSUnit.Virt48;
begin
end;

procedure TDSManager.Virt4C;
begin
end;

procedure TDecalConnectionForm.SetProject(Value: TObject);
begin
end;

procedure TEnvironmentForm.SetEnvironment(A1: TXEnvironment);
begin
end;

procedure TFormAIRegion.SetAIRegionManager(Value: TXAIRegionManager);
begin
end;

procedure TFormAmbientSound.SetClassAmbientSound(Value: TXAmbientThreadCollection);
begin
end;

procedure TFormAnimationPreview.SetAnimateObject(A1: TXGameObject);
begin
end;

procedure TFormAnimationPreview.SetProject(A1: TXProject);
begin
end;

procedure TFormAnimationsLibrary.SetAnimationsLib(A1: TXAnimationsLibrary);
begin
end;

procedure TFormArrowBrush.SetArrowBrush(A1: TXArrowBrush);
begin
end;

procedure TFormBehaviours.SetBehaviours(Value: TOSWBehaviours);
begin
end;

procedure TFormButtonCollection.SetClassButtonCollection(Value: TXButtonCollection);
begin
end;

procedure TFormCandencerSetup.SetProject(A1: TXProject);
begin
end;

constructor TFormCapture.Create(AOwner: TComponent; Project: TXProject);
begin
end;

procedure TFormConfig.SaveProfile;
begin
end;

procedure TFormConfig.SelectProfile;
begin
end;

procedure TFormCursorCollection.SetCursorCollection(Value: TXCursorsCollection);
begin
end;

procedure TFormDecalCollection.SetDecalCollection(Value: TXDecalCollection);
begin
end;

procedure TFormEditActor.SetClassLODActor(Value: TXLODActor);
begin
end;

procedure TFormFontCollection.SetFontCollection(Value: TXFontCollection);
begin
end;

procedure TFormGroups.SetPlayers(Value: TXPlayers);
begin
end;

function TFormGroups.GetSelectedGroup: TXGroup;
begin
end;

procedure TFormGroups.SetSelectedGroup(Value: TXGroup);
begin
end;

procedure TFormInitMachine.SetProject(A1: TXProject);
begin
end;

procedure TFormLODActorLibrary.SetProject(Value: TXProject);
begin
end;

procedure TFormMapGen.SetProject(Value: TXProject);
begin
end;

procedure TFormMaterialLibrary.SetClassMaterialLibrary(Value: TXMaterialLibraryInterface);
begin
end;

procedure TFormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(A1: TObject);
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.SetProject(Value: TXProject);
begin
end;

procedure TFormOSWMaterialLibrary.SetClassMaterialLibrary(Value: TOSWMaterialLibrary);
begin
end;

procedure TFormPFXManager.SetPFXCollection(Value: TXPFXCollection);
begin
end;

procedure TFormPFXSourceEditor.SetPFXSourceLibrary(Value: TXPFXSourceLibrary);
begin
end;

procedure TFormPFXSourceEditor.SetObjectEffects(Value: TOSWObjectEffects);
begin
end;

procedure TFormPlayers.SetPlayers(A1: TXPlayers);
begin
end;

procedure TFormProject.SetProject(Value: TXProject);
begin
end;

procedure TFormProperties.SetClassProperties(Value: TXProperties);
begin
end;

procedure TFormProperties.DisabledBaseFields;
begin
end;

procedure TFormProperties.EnabledBaseFields;
begin
end;

procedure TFormRaceList.SetClassRaces(Value: TXRaces);
begin
end;

procedure TFormResource.SetProject(A1: TXProject);
begin
end;

procedure TFormScenarios.SetScenarioList(Value: TXScenarioList);
begin
end;

class procedure TFormSceneObjectInfo.Execute(Obj: TOSWBaseSceneObject; Cadencer: TOSWCadencer);
begin
end;

procedure TFormSoundCollection.SetClassSoundCollection(Value: TXSoundLibraryCollection);
begin
end;

procedure TFormSoundManager.SetSoundManager(Value: TXSoundManager);
begin
end;

procedure TFormSoundVolumes.SetClassSoundVolumes(A1: TXSoundVolumes);
begin
end;

procedure TFormStateMachines.SetStateMachineLibrary(A1: TXStateMachineLibrary);
begin
end;

procedure TFormStretchBrush.SetStretchBrush(A1: TXStretchBrush);
begin
end;

procedure TFormTerrainBorders.SetTerrainBorders(A1: TXTerrainBorders);
begin
end;

function TFormTrackPointLibrary.Execute(Value: TXTrackPointLibrary): TFormTrackPointLibrary;
begin
end;

procedure TFormTriggerEditor.SetProject(Value: TXProject);
begin
end;

procedure TFormWaters.SetWaterManager(Value: TXWaterManager);
begin
end;

procedure TGUIEditor.SetBaseControl(Value: TXBaseControl);
begin
end;

procedure TGlobalMapForm.SetProject(Value: TObject);
begin
end;

procedure TLightShaderForm.SetLightShader(A1: TXLightShader);
begin
end;

procedure TNewMapDlg.SetSeasonSet(A1: TXSeasonSet);
begin
end;

procedure TNewMapDlg.SetEditAllowed(A1: Boolean);
begin
end;

procedure TNewMapDlg.SetMap(A1: TXMap);
begin
end;

procedure TOSWApplicationFileIO.Virt30;
begin
end;

procedure TOSWCadenceAbleComponent.Virt30;
begin
end;

procedure TOSWUpdateAbleComponent.Virt34;
begin
end;

procedure TOSWBaseSceneObject.SetVisible(A1: Boolean);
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

procedure TOSWBaseSceneObject.SetRollAngle(A1: Single);
begin
end;

function TOSWBaseSceneObject.GetRollAngle: Single;
begin
end;

procedure TOSWBaseSceneObject.SetShowAxes(Value: Boolean);
begin
end;

function TOSWBaseSceneObject.GetIndex: Integer;
begin
end;

function TOSWBaseSceneObject.GetBehaviours: TOSWBehaviours;
begin
end;

function TOSWBaseSceneObject.GetEffects: TOSWObjectEffects;
begin
end;

procedure TOSWBaseGui.VirtB0;
begin
end;

procedure TOSWBaseGui.VirtB4;
begin
end;

procedure TOSWBaseGui.VirtB8;
begin
end;

procedure TOSWBaseGui.VirtBC;
begin
end;

procedure TOSWBaseGui.VirtC0;
begin
end;

procedure TOSWBaseGui.VirtC4;
begin
end;

procedure TOSWBaseGui.VirtC8;
begin
end;

procedure TOSWBaseGui.VirtCC;
begin
end;

procedure TOSWBaseGui.VirtD0;
begin
end;

procedure TOSWBaseGui.VirtD4;
begin
end;

procedure TOSWBaseGui.VirtD8;
begin
end;

procedure TOSWBaseGui.VirtDC;
begin
end;

procedure TOSWBaseGui.VirtE0;
begin
end;

procedure TOSWBaseGui.VirtE4;
begin
end;

procedure TOSWBaseGuiControl.VirtE8;
begin
end;

procedure TOSWBaseGuiControl.VirtEC;
begin
end;

procedure TOSWBaseGuiControl.VirtF0;
begin
end;

procedure TOSWBaseGuiControl.VirtF4;
begin
end;

procedure TOSWBaseGuiControl.VirtF8;
begin
end;

procedure TOSWBaseGuiControl.VirtFC;
begin
end;

procedure TOSWBaseGuiControl.Virt100;
begin
end;

procedure TOSWBaseGuiControl.Virt104;
begin
end;

procedure TOSWBaseGuiControl.Virt108;
begin
end;

procedure TOSWBaseGuiControl.Virt10C;
begin
end;

procedure TOSWBaseGuiControl.Virt110;
begin
end;

procedure TOSWBaseGuiControl.Virt114;
begin
end;

procedure TOSWBaseGuiControl.Virt118;
begin
end;

procedure TOSWBaseGuiControl.Virt11C;
begin
end;

procedure TOSWBaseGuiControl.Virt120;
begin
end;

procedure TOSWBaseGuiControl.Virt124;
begin
end;

procedure TOSWBaseGuiControl.Virt128;
begin
end;

procedure TOSWBaseGuiControl.Virt12C;
begin
end;

procedure TOSWBaseGuiControl.Virt130;
begin
end;

procedure TOSWBaseGuiControl.Virt134;
begin
end;

procedure TOSWBaseGuiTextControl.Virt138;
begin
end;

procedure TOSWBaseGuiTextControl.Virt13C;
begin
end;

procedure TOSWBaseGuiTextControl.Virt140;
begin
end;

procedure TOSWBaseGuiTextControl.Virt144;
begin
end;

procedure TOSWBaseGuiTextControl.Virt148;
begin
end;

procedure TOSWBaseGuiTextControl.Virt14C;
begin
end;

procedure TOSWBaseGuiTextControl.Virt150;
begin
end;

procedure TOSWBaseMesh.VirtB0;
begin
end;

procedure TOSWBaseMesh.VirtB4;
begin
end;

procedure TOSWBaseMesh.VirtB8;
begin
end;

procedure TOSWBaseMesh.VirtBC;
begin
end;

procedure TOSWBaseMesh.VirtC0;
begin
end;

procedure TOSWBaseMesh.VirtC4;
begin
end;

procedure TOSWBaseMesh.VirtC8;
begin
end;

procedure TOSWBaseMesh.VirtCC;
begin
end;

procedure TOSWBaseMesh.VirtD0;
begin
end;

procedure TOSWBaseMesh.VirtD4;
begin
end;

procedure TOSWBaseMesh.VirtD8;
begin
end;

procedure TOSWBaseMesh.VirtDC;
begin
end;

procedure TOSWBaseMesh.VirtE0;
begin
end;

procedure TOSWCollection.VirtC;
begin
end;

procedure TOSWCollection.Virt10;
begin
end;

procedure TOSWCollection.Virt14;
begin
end;

procedure TOSWCollection.Virt18;
begin
end;

procedure TOSWCadencer.SetEnabled(Value: Boolean);
begin
end;

procedure TOSWCamera.SetTargetObject(Value: TOSWBaseSceneObject);
begin
end;

procedure TOSWCamera.SetSceneScaleX(Value: Single);
begin
end;

procedure TOSWCamera.SetSceneScaleY(Value: Single);
begin
end;

procedure TOSWUpdateAbleObject.VirtC;
begin
end;

procedure TOSWUpdateAbleObject.Virt10;
begin
end;

procedure TOSWColor.SetColorVector(const A1: TVector4f);
begin
end;

procedure TOSWCoordinates.Translate(const A1: TVector3f);
begin
end;

procedure TOSWCoordinates.SetAsVector(const A1: TVector4f);
begin
end;

function TOSWCoordinates.GetAsAffineVector: TVector3f;
begin
end;

procedure TOSWCoordinates.SetCoordinate(Index: Integer; Value: Single);
begin
end;

procedure TOSWFogEnvironment.SetFogColor(Value: TOSWColor);
begin
end;

procedure TOSWFogEnvironment.SetFogStart(Value: Single);
begin
end;

procedure TOSWFogEnvironment.SetFogEnd(Value: Single);
begin
end;

procedure TOSWFogEnvironment.SetFogMode(Value: TFogMode);
begin
end;

procedure TOSWFogEnvironment.SetFogDistance(Value: TFogDistance);
begin
end;

procedure TOSWImageGuiControl.Virt154;
begin
end;

procedure TOSWImageGuiControl.Virt158;
begin
end;

procedure TOSWImageGuiControl.Virt15C;
begin
end;

procedure TOSWImageGuiControl.Virt160;
begin
end;

procedure TOSWImageGuiControl.Virt164;
begin
end;

procedure TOSWImageGuiControl.Virt168;
begin
end;

procedure TOSWImageGuiControl.Virt16C;
begin
end;

procedure TOSWMaterialLibrary.Virt34;
begin
end;

procedure TOSWMaterialLibrary.Virt38;
begin
end;

procedure TOSWMaterialLibrary.ReloadTextures;
begin
end;

procedure TOSWNonVisualViewer.Virt30;
begin
end;

procedure TOSWNonVisualViewer.Virt34;
begin
end;

procedure TOSWNonVisualViewer.Virt38;
begin
end;

procedure TOSWNonVisualViewer.Render(BaseObject: TOSWBaseSceneObject);
begin
end;

procedure TOSWNonVisualViewer.Virt40;
begin
end;

procedure TOSWNonVisualViewer.SetCamera(Value: TOSWCamera);
begin
end;

function TOSWNonVisualViewer.GetCamera: TOSWCamera;
begin
end;

procedure TOSWNonVisualViewer.SetBuffer(Value: TOSWSceneBuffer);
begin
end;

procedure TOSWNonVisualViewer.SetWidth(Value: Integer);
begin
end;

procedure TOSWNonVisualViewer.SetHeight(Value: Integer);
begin
end;

constructor TOSWParserEx.Create;
begin
end;

function TOSWParserEx.GetCount: Integer;
begin
end;

function TOSWParserEx.GetSection(A1: Integer): TOSWParserStruct;
begin
end;

function TOSWParserEx.LoadFromFile(const A1: string): Boolean;
begin
end;

procedure TOSWParserStruct.Virt0;
begin
end;

function TOSWParserStruct.GetCount: Integer;
begin
end;

function TOSWParserStruct.GetChild(const A1: string): TOSWParserStruct;
begin
end;

function TOSWParserStruct.ReadAsBoolean(const A1: string; A2: Boolean): Boolean;
begin
end;

function TOSWParserStruct.ReadAsInteger(const A1: string; A2: Integer): Integer;
begin
end;

function TOSWParserStruct.ReadAsSingle(const A1: string; A2: Single): Single;
begin
end;

function TOSWParserStruct.ReadAsString(const A1: string; const A2: string): string;
begin
end;

function TOSWParserStruct.IsExists(const A1: string): Boolean;
begin
end;

function TOSWSceneBuffer.CreateSnapShotBitmap: TBitmap;
begin
end;

procedure TOSWSceneBuffer.SetBackgroundColor(Value: TColor);
begin
end;

procedure TOSWSceneBuffer.SetAmbientColor(Value: TOSWColor);
begin
end;

procedure TOSWSceneBuffer.SetContextOptions(Value: TContextOptions);
begin
end;

procedure TOSWSceneBuffer.SetFaceCulling(Value: Boolean);
begin
end;

procedure TOSWSceneBuffer.SetLighting(Value: Boolean);
begin
end;

procedure TOSWSceneBuffer.SetShadeModel(Value: TOSWShadeModel);
begin
end;

procedure TOSWSceneBuffer.SetFogEnable(Value: Boolean);
begin
end;

procedure TOSWSceneBuffer.SetFogEnvironment(Value: TOSWFogEnvironment);
begin
end;

procedure TOSWSceneViewer.VirtC8;
begin
end;

procedure TOSWSceneViewer.VirtCC;
begin
end;

procedure TOSWSceneViewer.VirtD0;
begin
end;

function TOSWSceneViewer.FramesPerSecond: Single;
begin
end;

procedure TOSWSceneViewer.ResetPerformanceMonitor;
begin
end;

procedure TOSWShader.Virt38;
begin
end;

procedure TOSWShader.Virt3C;
begin
end;

procedure TOSWShader.Virt40;
begin
end;

procedure TOSWShader.Virt44;
begin
end;

procedure TOSWShader.Virt48;
begin
end;

procedure TOSWShader.Virt4C;
begin
end;

procedure TOSWShader.Virt50;
begin
end;

procedure TOSWShader.Virt54;
begin
end;

procedure TOSWShader.Virt58;
begin
end;

procedure TOSWShader.Virt5C;
begin
end;

procedure TOSWShader.Virt60;
begin
end;

procedure TOSWShader.Virt64;
begin
end;

procedure TOSWShader.SetEnabled(Value: Boolean);
begin
end;

procedure TOSWSoundLibrary.SetSamples(Value: TOSWSoundSamples);
begin
end;

procedure TOSWSoundSamples.ReloadSoundSamples;
begin
end;

procedure TPHDRForm.SetPHDRCollection(A1: TXPHDRCollection);
begin
end;

procedure TPaletteForm.PanelsCheck(A1: Integer);
begin
end;

procedure TPaletteForm.PrepareList;
begin
end;

procedure TPaletteForm.CorrectMainFormMenu(A1: TObject);
begin
end;

procedure TPaletteForm.BuildTerrainsGallery(A1: TObject);
begin
end;

procedure TPaletteForm.BuildSelectionPalette(A1: TObject);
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

constructor TPersistentObjectList.Create;
begin
end;

function TPersistentObjectList.Add(A1: TObject): Integer;
begin
end;

function TPersistentObjectList.Get(A1: Integer): TObject;
begin
end;

procedure TReplaceTilesDlg.SetProject(A1: TXProject);
begin
end;

procedure TSelectionBrushForm.SetSelectionBrush(A1: TXSelectionBrush);
begin
end;

procedure TTileCollisionTagCollectionForm.SetTileCollisionTagCollection(Value: TCollection);
begin
end;

procedure TTileCollisionTagCollectionForm.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
end;

procedure TTrackPointEditForm.SetTrackPoint(A1: TXTrackPoint);
begin
end;

procedure TWaterFieldsForm.SetWaterFields(A1: TXWaterFields);
begin
end;

procedure TXAmbientThreadCollection.Virt0;
begin
end;

procedure TXAnimationsLibrary.Virt0;
begin
end;

procedure TXBaseActor.VirtE4;
begin
end;

procedure TXBaseActor.VirtE8;
begin
end;

procedure TXBaseActor.VirtEC;
begin
end;

procedure TXGuiLayer.Virt170;
begin
end;

procedure TXGuiLayer.Virt174;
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

procedure TXBaseState.Virt0;
begin
end;

procedure TXBaseState.Virt4;
begin
end;

procedure TXBaseState.Virt8;
begin
end;

procedure TXBaseState.VirtC;
begin
end;

procedure TXBaseState.Virt10;
begin
end;

procedure TXBaseState.Virt14;
begin
end;

procedure TXBaseState.Virt18;
begin
end;

procedure TXBaseState.Virt1C;
begin
end;

procedure TXBaseState.Virt20;
begin
end;

procedure TXBaseState.Virt24;
begin
end;

procedure TXBaseState.Virt28;
begin
end;

procedure TXBaseState.Virt2C;
begin
end;

procedure TXBaseState.Virt30;
begin
end;

procedure TXBaseState.Virt34;
begin
end;

procedure TXCamera.SetTargetX(A1: Single);
begin
end;

procedure TXCamera.SetTargetY(A1: Single);
begin
end;

function TXCamera.GetTargetX: Single;
begin
end;

function TXCamera.GetTargetY: Single;
begin
end;

procedure TXCliffBlockSetLibrary.Unload;
begin
end;

procedure TXCoverManager.LoadFromTextFile(const A1: string);
begin
end;

function TXDMScript.GetQueryMachine: TXQueryMachine;
begin
end;

procedure TXDecal.SetTexRollAngle(Value: Single);
begin
end;

function TXDecal.GetTexRollAngle: Single;
begin
end;

procedure TXDecalManager.Clear;
begin
end;

procedure TXDecalSetList.LoadFromFile(const A1: string);
begin
end;

procedure TXDecalSetManager.BuildConnections(const AName: string; APositions: TAffineVectorList; A3: Double = 0; A4: Double = 0);
begin
end;

procedure TXEditManager.SetEditBrushType(A1: TXBrushType);
begin
end;

function TXEditManager.EditorBrush: TXEditorBrush;
begin
end;

procedure TXEditManager.UpdatePicked;
begin
end;

procedure TXEditManager.DestroyPickedGameObjects;
begin
end;

procedure TXEditorBrush.AddTargetObject(A1: TOSWBaseSceneObject);
begin
end;

function TXEditorBrush.GetTargetObjectByIndex(A1: Integer): TXBrushSceneObject;
begin
end;

function TXEditorBrush.GetTargetsCount: Integer;
begin
end;

function TXEnvironment.GetLensFlareTextured: Boolean;
begin
end;

procedure TXEnvironment.SetLensFlareTextured(Value: Boolean);
begin
end;

procedure TXFontCollection.ReloadFonts;
begin
end;

procedure TXGameManager.SetPlayer(A1: TXPlayer);
begin
end;

function TXGameObject.GetStateMachine: TXStateMachine;
begin
end;

function TXGameObject.GetStateMachineEnabled: Boolean;
begin
end;

procedure TXGameObject.SetRunProperties(AProperties: TXProperties; const APosition: TAffineVector; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty);
begin
end;

function TXGameObject.GetLODActor: TXLODActor;
begin
end;

function TXGameObject.GetCustomName: string;
begin
end;

function TXGameObject.GetBaseName: string;
begin
end;

function TXGameObject.GetPlayerName: string;
begin
end;

procedure TXGameObject.ExecuteState(const A1: string);
begin
end;

function TXGameObject.GetLibMaterial: TOSWLibMaterial;
begin
end;

function TXGroup.GetGameObject(A1: Integer): TXGameObject;
begin
end;

procedure TXGroup.AddGameObject(A1: TXGameObject);
begin
end;

function TXGroup.GetCountGameObjects: Integer;
begin
end;

procedure TXGroup.CalcCentralPosition;
begin
end;

function TXHeightField.GetNoCachedTileBlock(A1: Single; A2: Single): TXTileBlock;
begin
end;

function TXHeightField.IsCachedInfo: Boolean;
begin
end;

procedure TXHorizonRender.UpdateHorizonTexture;
begin
end;

function TXLODActorLibItem.GetMaterialLibraryInterface: TXMaterialLibraryInterface;
begin
end;

function TXLODActorLibrary.GetLibItemsByName(const A1: string): TXLODActorLibItem;
begin
end;

procedure TXLan.Virt0;
begin
end;

procedure TXLan.Virt4;
begin
end;

procedure TXLan.Virt8;
begin
end;

procedure TXLan.VirtC;
begin
end;

procedure TXLan.Virt10;
begin
end;

procedure TXLan.Virt14;
begin
end;

procedure TXLan.Virt18;
begin
end;

procedure TXLan.Virt1C;
begin
end;

procedure TXLan.Virt20;
begin
end;

procedure TXLan.Virt24;
begin
end;

procedure TXLan.Virt28;
begin
end;

procedure TXLan.Virt2C;
begin
end;

procedure TXLan.Virt30;
begin
end;

procedure TXLan.Virt34;
begin
end;

procedure TXLan.Virt38;
begin
end;

procedure TXLan.Virt3C;
begin
end;

procedure TXLanManager.Virt40;
begin
end;

procedure TXLanManager.Virt44;
begin
end;

procedure TXLanManager.Virt48;
begin
end;

procedure TXLanManager.Virt4C;
begin
end;

procedure TXLocaleTable.Virt0;
begin
end;

function TXLocaleTable.GetValueByKey(const A1: string): string;
begin
end;

procedure TXMap.SetSeasonSet(A1: TXSeasonSet);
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

procedure TXPickedObjects.ClearPickedObjects;
begin
end;

function TXPickedObjects.GetPickedObject(A1: Integer): TObject;
begin
end;

function TXPickedObjects.CountOfPickedObjects: Integer;
begin
end;

procedure TXPickedObjects.PickAllGameObjects;
begin
end;

procedure TXPickedObjects.PickSpecialGameObjectsByLast;
begin
end;

function TXPlayer.AddNewGroup: TXGroup;
begin
end;

function TXPlayers.GetGameManagerPlayer(const A1: string): TXPlayer;
begin
end;

function TXProject.GetRaces: TXRaces;
begin
end;

procedure TXProject.SetMode(Value: TXProjectMode);
begin
end;

function TXProject.GetRenderTree: TXRenderTree;
begin
end;

function TXProject.GetTerrain: TXTerrain;
begin
end;

function TXProject.GetDateTimeManager: TXDateTimeManager;
begin
end;

function TXProject.GetDecalManager: TXDecalManager;
begin
end;

function TXProject.GetSpacePartition: TXSpacePartition;
begin
end;

function TXProject.GetGuiBaseControl: TXBaseControl;
begin
end;

function TXProject.GetAIRegionManager: TXAIRegionManager;
begin
end;

function TXProject.GetCameraTrackList: TXCameraTrackList;
begin
end;

function TXProject.GetCamera: TXCamera;
begin
end;

function TXProject.GetSoundVolumes: TXSoundVolumes;
begin
end;

function TXProject.GetAmbientSound: TXAmbientThreadCollection;
begin
end;

constructor TXProject.CreateInitialized(AOwner: TComponent; const FileName: string; Windowed: Boolean; Handle: HWND; Form: TForm);
begin
end;

procedure TXProject.LoadFromFileProject(const A1: string);
begin
end;

procedure TXProject.SaveToFileGameMap(const A1: string);
begin
end;

function TXProject.LoadFromFileGameMap(const A1: string; const A2: string; A3: Boolean): Boolean;
begin
end;

procedure TXProject.ReplaySaveToFile(const A1: string; const A2: string);
begin
end;

procedure TXProject.NewGameMap(A1: Integer; A2: Integer; A3: Byte; A4: Integer);
begin
end;

procedure TXProject.MouseMove(A1: TObject; A2: TShiftState; A3: Integer; A4: Integer);
begin
end;

procedure TXProject.MouseDown(A1: TObject; A2: TMouseButton; A3: TShiftState; A4: Integer; A5: Integer);
begin
end;

procedure TXProject.MouseUp(A1: TObject; A2: TMouseButton; A3: TShiftState; A4: Integer; A5: Integer);
begin
end;

procedure TXProject.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXProject.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXProject.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXProject.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;

procedure TXProject.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;

procedure TXProject.KeyPress(Sender: TObject; var Key: Char);
begin
end;

procedure TXProject.Resize(A1: TObject);
begin
end;

function TXProject.GetProgressPauseMode: Boolean;
begin
end;

procedure TXProject.SetProgressPauseMode(Value: Boolean);
begin
end;

procedure TXProject.DoOnActivate;
begin
end;

procedure TXProject.DoOnDeactivate;
begin
end;

procedure TXProject.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
end;

function TXProject.GetAntiAliasing: TOSWAntiAliasing;
begin
end;

procedure TXProject.DoClipCursor(A1: Boolean);
begin
end;

procedure TXProject.SetClipCursor(Value: Boolean);
begin
end;

procedure TXProject.ShowPerformance(A1: Boolean; A2: Boolean; A3: Boolean; A4: Boolean; A5: Boolean);
begin
end;

procedure TXProject.CalcPerformanceLan;
begin
end;

function TXProject.EvaluateScript(const A1: string): Boolean;
begin
end;

function TXProject.EvaluateThread(const A1: string): Boolean;
begin
end;

procedure TXRecordManager.Initialize;
begin
end;

procedure TXRenderTree.SetHDRType(Value: TXHDRType);
begin
end;

procedure TXRenderTree.SetShadowEnable(Value: Boolean);
begin
end;

procedure TXResource.UnloadTextures(A1: Boolean);
begin
end;

function TXSeasonSet.GetSeason(A1: TXSeasonType): TXTerrainSet;
begin
end;

procedure TXSeasonSet.SetDefaultIndex(A1: TXSeasonType);
begin
end;

function TXSeasonSet.GetDefaultSeason: TXTerrainSet;
begin
end;

procedure TXSeasonSetLibrary.SetDefaultIndex(A1: Integer);
begin
end;

function TXSeasonSetLibrary.GetDefaultSet: TXSeasonSet;
begin
end;

function TXSoundLibraryCollection.GetItems(A1: Integer): TXSoundLibraryItem;
begin
end;

procedure TXSoundLibraryItem.SetSoundLibrary(Value: TXSoundLibrary);
begin
end;

function TXStateMachine.GetStates(A1: Integer): TXBaseState;
begin
end;

function TXStateMachine.StateCount: Integer;
begin
end;

procedure TXStateMachineLibrary.Virt0;
begin
end;

procedure TXStateMachineStack.Virt0;
begin
end;

procedure TXTerrain.SetWidth(Value: Integer);
begin
end;

procedure TXTerrain.SetHeight(Value: Integer);
begin
end;

procedure TXTerrain.Reset(A1: Byte);
begin
end;

procedure TXTerrain.ResetRandomHeight;
begin
end;

procedure TXTerrain.Update;
begin
end;

function TXTerrainData.GetTileInf(A1: Integer; A2: Integer): TXTileInf;
begin
end;

procedure TXTerrainData.SetTileInf(A1: Integer; A2: Integer; A3: TXTileInf);
begin
end;

function TXTerrainDataLite.GetTileInf(A1: Integer; A2: Integer): TXTileInf;
begin
end;

procedure TXTerrainDataLite.SetTileInf(A1: Integer; A2: Integer; A3: TXTileInf);
begin
end;

procedure TXTerrainSet.SetDefaultIndex(A1: Integer);
begin
end;

function TXTerrainSet.GetTileBlock(A1: Integer): TXTileBlock;
begin
end;

function TXTerrainSet.FindTileBlock(const A1: string): Integer;
begin
end;

procedure TXTerrainSetLibrary.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
end;

procedure TXTerrainSetLibrary.SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);
begin
end;

procedure TXTileBlockLibrary.Unload;
begin
end;

function TXTileSeason.GetTexNameBySeason(Season: TXSeasonType): string;
begin
end;

function TXTileSeasonLibrary.GetTileSeasonByTexName(const TexName: string): TXTileSeason;
begin
end;

procedure TXTrackPoint.Virt0;
begin
end;

function TXViewer.GetHandle: HWND;
begin
end;

procedure TXViewer.SetHandle(Value: HWND);
begin
end;

function TXViewer.GetBuffer: TOSWSceneBuffer;
begin
end;

function TXViewer.GetVSyncMode: TVSyncMode;
begin
end;

procedure TXViewer.SetVSyncMode(Value: TVSyncMode);
begin
end;

function TXViewer.GetOnMouseDown: TMouseEvent;
begin
end;

procedure TXViewer.SetOnMouseDown(Value: TMouseEvent);
begin
end;

function TXViewer.GetOnMouseUp: TMouseEvent;
begin
end;

procedure TXViewer.SetOnMouseUp(Value: TMouseEvent);
begin
end;

function TXViewer.GetOnMouseMove: TMouseMoveEvent;
begin
end;

procedure TXViewer.SetOnMouseMove(Value: TMouseMoveEvent);
begin
end;

function TXViewer.GetOnMouseWheel: TMouseWheelEvent;
begin
end;

procedure TXViewer.SetOnMouseWheel(Value: TMouseWheelEvent);
begin
end;

function TXViewer.GetWidth: Integer;
begin
end;

procedure TXViewer.SetWidth(Value: Integer);
begin
end;

function TXViewer.GetHeight: Integer;
begin
end;

procedure TXViewer.SetHeight(Value: Integer);
begin
end;

function TXViewer.GetLeft: Integer;
begin
end;

procedure TXViewer.SetLeft(Value: Integer);
begin
end;

function TXViewer.GetTop: Integer;
begin
end;

procedure TXViewer.SetTop(Value: Integer);
begin
end;

function TXViewer.GetAlign: TAlign;
begin
end;

procedure TXViewer.SetAlign(Value: TAlign);
begin
end;

procedure TXViewer.BeginUpdate;
begin
end;

procedure TXViewer.EndUpdate;
begin
end;

procedure TXViewer.SetTextureFilteringQuality(Value: TOSWTextureFilteringQuality);
begin
end;

function TXViewer.GetTextureFilteringQuality: TOSWTextureFilteringQuality;
begin
end;

procedure TXViewer.SetSize(A1: Integer; A2: Integer);
begin
end;

procedure TXWaterManager.SetReflectionMode(Value: TXWaterReflectionMode);
begin
end;

procedure TXWideTable.Virt0;
begin
end;

function TXWideTable.GetValueByKey(const A1: string): WideString;
begin
end;

procedure TfrmChildrenEditor.SetGameObject(A1: TXGameObject);
begin
end;

procedure TfrmDebug.ExecuteState(const A1: string);
begin
end;

procedure TfrmGameObjectEditor.SetGameObject(Value: TXGameObject);
begin
end;

procedure TfrmObjectManager.SetPlayers(Value: TXPlayers);
begin
end;

end.
