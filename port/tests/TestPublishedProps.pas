unit TestPublishedProps;
{ The published properties of the game's classes against the original's RTTI. The table below lists, for the main
  classes (project, viewer, scene, actors, objects, effects, terrain), every published property of the original
  game's class information: name, type kind, float type and the default of the ordinal properties. The game's own
  data files are read by key through OSWSerializer, not through RTTI; the published properties are what the
  component streaming (TReader/TWriter, DefineProperties) and RTTI users see, and the port keeps them as the
  original declared them. The table was generated from the class information of the original executable. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, TypInfo, fpcunit, testregistry,
  OSWAnimatedSprite, OSWApplicationFileIO, OSWAtmosphere, OSWImposter, OSWMovement, OSWObjects, OSWParticleFX, OSWPerlinPFX,
  OSWScene, OSWTexture, OSWThorFX, OSWWin32Viewer, XArrowBrush, XBehaviours, XButton, XCastleGenerator,
  XCliff, XCollisionTags, XGroup, XGroupDataViewer, XLODActor, XMapCover, XObjectCollection, XParticleFX,
  XProject, XTerrain, XTile, XViewer, D7Types, OSWFountainFX, OSWFullScreenViewer, OSWHUDObjects, OSWSpriteFX,
  OSWTrail, OSWVectorFileObjects, XBaseActor, XCover, XCursor, XHorizonRender, XMiniMap, XRenderer, XVideoPlayer,
  XWorldViewer;

type
  TTestPublishedProps = class(TTestCase)
  published
    procedure TestTableOfTheOriginal;
    procedure TestDefaultsOfTheOriginal;
    procedure TestRenamedEffectSourcesArePublishedUnderTheOriginalNames;
    procedure TestDeclarationsOfTheOriginal;
    procedure TestEnumerationsOfTheOriginal;
    procedure TestTypesNamedAsInDelphi7;
    procedure TestSceneViewerOnClickStoredByFunction;
  end;

implementation

const
  NoDefault = Low(LongInt);

type
  TPropRow = record
    C: TClass;
    N: string;
    K: TTypeKind;
    F: string;        { float type name, '' when not a float }
    D: LongInt;       { default of an ordinal property, NoDefault for none or for other kinds }
  end;

const
  cRows: array[0..683] of TPropRow = (
    (C: TXProject; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXProject; N: 'MachineLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Resource'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Viewer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Render'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'RenderTree'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Terrain'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'CursorLayer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Map'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'MapWidth'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'MapHeight'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'Races'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Scene'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Environment'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'SpacePartition'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Players'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'DateTimeManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'DecalManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Cadencer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Mode'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TXProject; N: 'FileNameProject'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'FileNameGameMap'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'FileGameMapVersion'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'MapCoreVersion'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'EditManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'GameManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'RecordManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'ProjectName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'StartMapFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'MapName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'MapDescription'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'PatternPlayerName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'GuiBaseControl'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'DeltaTime'; K: tkFloat; F: 'ftDouble'; D: NoDefault),
    (C: TXProject; N: 'NewTime'; K: tkFloat; F: 'ftDouble'; D: NoDefault),
    (C: TXProject; N: 'TriggerManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'AIRegionManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'MouseRayX'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXProject; N: 'MouseRayY'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXProject; N: 'MouseRayZ'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXProject; N: 'CameraTrackList'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'CameraList'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'Camera'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'SoundVolumes'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'AmbientSound'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'SoundManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'WasMouseDown'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'WasMouseUp'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededMap'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededMapFileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenMap'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenMapFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenZone'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenPreset'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenWidth'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenHeight'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenNumCells'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenRandKey'; K: tkInt64; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenSeasonSetLibInd'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenSeasonInd'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenWaterInd'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenMapInfoFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenTrigFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenSndVolFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenAmbSndFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenInitMachineFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenInitMachineState'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenGuiFile'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenGuiState'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenLightName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenCastleTypeName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenBorder'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededGenPostGenerationState'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededNewMap'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededNewMapWidth'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededNewMapHeight'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededNewMapTilebrush'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededClose'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'NeededReload'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'WallConstructor'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'ProgressPauseMode'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'IsEditMode'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'IsMouseNavigationMode'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'InvokeMouseMove'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'UserProfile'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'SnapShotBitmap'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'ProjectBuildVersion'; K: tkAString; F: ''; D: NoDefault),
    (C: TXProject; N: 'SaveToGameRoot'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'MapGen'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'DecalSetManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'GlobalMapGen'; K: tkClass; F: ''; D: NoDefault),
    (C: TXProject; N: 'AntiAliasing'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TXProject; N: 'UseZLib'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'FormatMap'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXProject; N: 'ClipCursor'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'UseMultithreadedMode'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'UseProgressPlayersThread'; K: tkBool; F: ''; D: NoDefault),
    (C: TXProject; N: 'UseProgressControlThread'; K: tkBool; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXViewer; N: 'Form'; K: tkClass; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Handle'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXViewer; N: 'FullScreenViewer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXViewer; N: 'WindowViewer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXViewer; N: 'MemoryViewer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXViewer; N: 'ViewerMode'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Buffer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Camera'; K: tkClass; F: ''; D: NoDefault),
    (C: TXViewer; N: 'RefreshRate'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Cursor'; K: tkInteger; F: ''; D: 0),
    (C: TXViewer; N: 'StayOnTop'; K: tkBool; F: ''; D: 0),
    (C: TXViewer; N: 'BeforeRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'PostRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'AfterRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnClose'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnKeyUp'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnKeyDown'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnKeyPress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnCloseQuery'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnClick'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnDblClick'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnMouseDown'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnMouseUp'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnMouseMove'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnMouseWheel'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnMouseLeave'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'OnMouseEnter'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Width'; K: tkInteger; F: ''; D: 256),
    (C: TXViewer; N: 'Height'; K: tkInteger; F: ''; D: 256),
    (C: TXViewer; N: 'Left'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Top'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXViewer; N: 'Align'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWSceneViewer; N: 'Hint'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'HelpContext'; K: tkInteger; F: ''; D: 0),
    (C: TOSWSceneViewer; N: 'Camera'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'BeforeRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'PostRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'AfterRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'Buffer'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'FieldOfView'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseLeave'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseEnter'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'Align'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneViewer; N: 'Anchors'; K: tkSet; F: ''; D: 3),
    (C: TOSWSceneViewer; N: 'DragCursor'; K: tkInteger; F: ''; D: -12),
    (C: TOSWSceneViewer; N: 'DragMode'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneViewer; N: 'Enabled'; K: tkBool; F: ''; D: 1),
    (C: TOSWSceneViewer; N: 'PopupMenu'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TOSWSceneViewer; N: 'OnClick'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnDblClick'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnDragDrop'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnDragOver'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnStartDrag'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnEndDrag'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseDown'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseMove'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseUp'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseWheel'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseWheelDown'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnMouseWheelUp'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnKeyDown'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnKeyUp'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnContextPopup'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'TabStop'; K: tkBool; F: ''; D: 0),
    (C: TOSWSceneViewer; N: 'TabOrder'; K: tkInteger; F: ''; D: -1),
    (C: TOSWSceneViewer; N: 'OnEnter'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnExit'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWCamera; N: 'DepthOfView'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'DirectDepthOfView'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'FocalLength'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'SceneScaleX'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'SceneScaleY'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'NearPlaneBias'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'DirectNearPlaneBias'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWCamera; N: 'TargetObject'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'CameraStyle'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWCamera; N: 'OnCustomPerspective'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'OnCustomApply'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'Direction'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'Up'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWCamera; N: 'OnProgress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'FogEnvironment'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'BackgroundColor'; K: tkInteger; F: ''; D: -16777201),
    (C: TOSWSceneBuffer; N: 'AmbientColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'ContextOptions'; K: tkSet; F: ''; D: 5),
    (C: TOSWSceneBuffer; N: 'AccumBufferBits'; K: tkInteger; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'DepthTest'; K: tkBool; F: ''; D: 1),
    (C: TOSWSceneBuffer; N: 'FaceCulling'; K: tkBool; F: ''; D: 1),
    (C: TOSWSceneBuffer; N: 'FogEnable'; K: tkBool; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'Lighting'; K: tkBool; F: ''; D: 1),
    (C: TOSWSceneBuffer; N: 'AntiAliasing'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'DirectAntiAliasing'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'DepthPrecision'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'ColorDepth'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'ShadeModel'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'RenderTexture'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'RenderDepthTexture'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'RenderTextureMipMap'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'RenderTextureFormat'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'RenderTextureTarget'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'OnChange'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'OnStructuralChange'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'BeforeRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'InitiateRendering'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'WrapUpRendering'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'PostRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'AfterRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'DrawState'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWSceneBuffer; N: 'DeferredObjList'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'DeferredDistList'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWDirectOpenGL; N: 'ObjectsSorting'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWDirectOpenGL; N: 'VisibilityCulling'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWDirectOpenGL; N: 'Direction'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'PitchAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'RollAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Scale'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'ShowAxes'; K: tkBool; F: ''; D: 0),
    (C: TOSWDirectOpenGL; N: 'TurnAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Up'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TOSWDirectOpenGL; N: 'OnProgress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Behaviours'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Effects'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Hint'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'UseBuildList'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'OnRender'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWDirectOpenGL; N: 'Blend'; K: tkBool; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXLODActor; N: 'ObjectsSorting'; K: tkEnumeration; F: ''; D: 0),
    (C: TXLODActor; N: 'VisibilityCulling'; K: tkEnumeration; F: ''; D: 0),
    (C: TXLODActor; N: 'Direction'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'PitchAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'RollAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'Scale'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'ShowAxes'; K: tkBool; F: ''; D: 0),
    (C: TXLODActor; N: 'TurnAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'Up'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TXLODActor; N: 'OnProgress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Behaviours'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Effects'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Hint'; K: tkAString; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Material'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'StartFrame'; K: tkInteger; F: ''; D: 0),
    (C: TXLODActor; N: 'EndFrame'; K: tkInteger; F: ''; D: 0),
    (C: TXLODActor; N: 'DirectStartFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'DirectEndFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Reference'; K: tkEnumeration; F: ''; D: 0),
    (C: TXLODActor; N: 'CurrentFrame'; K: tkInteger; F: ''; D: 0),
    (C: TXLODActor; N: 'DirectCurrentFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'CurrentFrameDelta'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'FrameInterpolation'; K: tkEnumeration; F: ''; D: 1),
    (C: TXLODActor; N: 'CurrentFrameBlend'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'StartFrameBlend'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'EndFrameBlend'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'AnimationMode'; K: tkEnumeration; F: ''; D: 0),
    (C: TXLODActor; N: 'Interval'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'OrignInterval'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Options'; K: tkSet; F: ''; D: 0),
    (C: TXLODActor; N: 'OnFrameChanged'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'OnEndFrameReached'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'OnStartFrameReached'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'Animations'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'AutoCentering'; K: tkSet; F: ''; D: 0),
    (C: TXLODActor; N: 'MaterialLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'LightmapLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'UseMeshMaterials'; K: tkBool; F: ''; D: 1),
    (C: TXLODActor; N: 'NormalsOrientation'; K: tkEnumeration; F: ''; D: 0),
    (C: TXLODActor; N: 'MaterialName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'MaterialIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'OnMaterialChanged'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'RenderOptimizeOptions'; K: tkSet; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'HandleList'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'TransformationFrameList'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'GotColors'; K: tkBool; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'ScaleFrames'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'IdentityTLFFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'LODCount'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'LODIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'DirectLODIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'ActorCount'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'ActorIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'DirectActorIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'ActorName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'SqrDistanceToCamera'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'DistanceMax'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'DistanceMax2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'CurrentLODActorItem'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'CurrentLODActorCollection'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'LibActorName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'FileNameTransformationFrameList'; K: tkAString; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'MeshObjectsLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'HorizonRadiusFactor'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'SortID'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'MeshPooled'; K: tkBool; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'MeshChildPooled'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'MeshPoolMinDist'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshPoolMinDist2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshPoolMaxDist'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshPoolMaxDist2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshPoolMinDistIM2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshPoolMaxDistIM2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshChildPoolMaxDist'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'MeshChildPoolMaxDist2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXLODActor; N: 'ShaderLODList'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'DynamicUniforms'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'AAGroup'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'AAGroups'; K: tkClass; F: ''; D: NoDefault),
    (C: TXLODActor; N: 'LibItemOwner'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActorLibItem'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActorRequest'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActor'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActorName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActorFileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActorLoaded'; K: tkBool; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'Properties'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'PropertiesFileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'Priority'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'BaseName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'RaceName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'CategorieName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'LODActorLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectItem; N: 'Race'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectCollection; N: 'LODActorLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectCollection; N: 'Race'; K: tkClass; F: ''; D: NoDefault),
    (C: TXObjectCollection; N: 'RaceName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXObjectCollection; N: 'FileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXTerrain; N: 'ObjectsSorting'; K: tkEnumeration; F: ''; D: 0),
    (C: TXTerrain; N: 'VisibilityCulling'; K: tkEnumeration; F: ''; D: 0),
    (C: TXTerrain; N: 'Direction'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'PitchAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXTerrain; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'RollAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXTerrain; N: 'Scale'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'ShowAxes'; K: tkBool; F: ''; D: 0),
    (C: TXTerrain; N: 'TurnAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXTerrain; N: 'Up'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TXTerrain; N: 'OnProgress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Behaviours'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Effects'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Hint'; K: tkAString; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'CubeSize'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXTerrain; N: 'EdgeColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'VisibleAtRunTime'; K: tkBool; F: ''; D: 0),
    (C: TXTerrain; N: 'Amalgamate'; K: tkBool; F: ''; D: 0),
    (C: TXTerrain; N: 'CamInvarianceMode'; K: tkEnumeration; F: ''; D: 0),
    (C: TXTerrain; N: 'OnVisibilityDetermination'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'HeightField'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Width'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'Height'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'TerrainSet'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'TerrainData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'ParentSceneObject'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'WaterManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTerrain; N: 'RayCastPrecision'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDummyCube; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'ObjectsSorting'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'VisibilityCulling'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'Direction'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'PitchAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDummyCube; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'RollAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDummyCube; N: 'Scale'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'ShowAxes'; K: tkBool; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'TurnAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDummyCube; N: 'Up'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TOSWDummyCube; N: 'OnProgress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'Behaviours'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'Effects'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'Hint'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'CubeSize'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWDummyCube; N: 'EdgeColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWDummyCube; N: 'VisibleAtRunTime'; K: tkBool; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'Amalgamate'; K: tkBool; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'CamInvarianceMode'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWDummyCube; N: 'OnVisibilityDetermination'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWAtmosphere; N: 'Sun'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'Own'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'Slices'; K: tkInteger; F: ''; D: 60),
    (C: TOSWAtmosphere; N: 'Opacity'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAtmosphere; N: 'AtmosphereRadius'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAtmosphere; N: 'PlanetRadius'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAtmosphere; N: 'LowAtmColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'HighAtmColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'BlendingMode'; K: tkEnumeration; F: ''; D: 1),
    (C: TOSWAtmosphere; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'ObjectsSorting'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWAtmosphere; N: 'ShowAxes'; K: tkBool; F: ''; D: 0),
    (C: TOSWAtmosphere; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TOSWAtmosphere; N: 'OnProgress'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'Behaviours'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAtmosphere; N: 'Effects'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWPerlinPFXManager; N: 'Cadencer'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Renderer'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'OnCreateParticle'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ManagerName'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ZTest'; K: tkBool; F: ''; D: 1),
    (C: TOSWPerlinPFXManager; N: 'ZSort'; K: tkBool; F: ''; D: 1),
    (C: TOSWPerlinPFXManager; N: 'NoFog'; K: tkBool; F: ''; D: 0),
    (C: TOSWPerlinPFXManager; N: 'Acceleration'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Friction'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'BlendingMode'; K: tkEnumeration; F: ''; D: 2),
    (C: TOSWPerlinPFXManager; N: 'AspectRatio'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Rotation'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ShareSprites'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ShareMaterialLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ShareLibMaterialName'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ShareLibMaterial'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'TexMapSize'; K: tkInteger; F: ''; D: 6),
    (C: TOSWPerlinPFXManager; N: 'Smoothness'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Brightness'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'Gamma'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'NoiseSeed'; K: tkInteger; F: ''; D: 0),
    (C: TOSWPerlinPFXManager; N: 'NoiseScale'; K: tkInteger; F: ''; D: 100),
    (C: TOSWPerlinPFXManager; N: 'NoiseAmplitude'; K: tkInteger; F: ''; D: 50),
    (C: TOSWPerlinPFXManager; N: 'PointLightImage'; K: tkBool; F: ''; D: 0),
    (C: TOSWPerlinPFXManager; N: 'ColorMode'; K: tkEnumeration; F: ''; D: 1),
    (C: TOSWPerlinPFXManager; N: 'SpritesPerTexture'; K: tkEnumeration; F: ''; D: 1),
    (C: TOSWPerlinPFXManager; N: 'ParticleSize'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ColorInner'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'ColorOuter'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWPerlinPFXManager; N: 'LifeColors'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Manager'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Target'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'TargetObject'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Offset'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'GlowSize'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWBThorFX; N: 'CoreSize'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWBThorFX; N: 'Vibrate'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWBThorFX; N: 'InnerColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'OuterColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'CoreColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Core'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Glow'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'Wildness'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWBThorFX; N: 'ZWrite'; K: tkBool; F: ''; D: 0),
    (C: TOSWBThorFX; N: 'ZTest'; K: tkBool; F: ''; D: 1),
    (C: TOSWBThorFX; N: 'OnCalcPoint'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'OnCalcPointState'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'CoreBlendingMode'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWBThorFX; N: 'GlowBlendingMode'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWStaticImposterBuilder; N: 'RenderPoint'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'BackColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'BuildOffset'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'ImposterOptions'; K: tkSet; F: ''; D: 2),
    (C: TOSWStaticImposterBuilder; N: 'ImposterReference'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWStaticImposterBuilder; N: 'AlphaTreshold'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'OnLoadingImposter'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'OnImposterLoaded'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'ImposterRegister'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'PixelBuffer'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'FBOEnable'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'MagFilter'; K: tkEnumeration; F: ''; D: 1),
    (C: TOSWStaticImposterBuilder; N: 'MinFilter'; K: tkEnumeration; F: ''; D: 1),
    (C: TOSWStaticImposterBuilder; N: 'Compression'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWStaticImposterBuilder; N: 'MinDistance'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'MinDistance2'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'Lighting'; K: tkEnumeration; F: ''; D: 1),
    (C: TOSWStaticImposterBuilder; N: 'Coronas'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'SampleSize'; K: tkInteger; F: ''; D: 32),
    (C: TOSWStaticImposterBuilder; N: 'SamplingRatioBias'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'SamplesAlphaScale'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWStaticImposterBuilder; N: 'TextureSizeInfo'; K: tkAString; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXArrowBrush; N: 'OnGetLineNode'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'LineStyle'; K: tkClass; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'MaterialLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'MaterialName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'StartPosition'; K: tkClass; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'EndPosition'; K: tkClass; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'DirectionStart'; K: tkClass; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'DirectionEnd'; K: tkClass; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'Intersected'; K: tkBool; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'ZOffset'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'Angle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowWidth'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowHeight'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowThickBase'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowThickMiddle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowThickTop'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowOffsetBase'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowOffsetTop'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'Procedural'; K: tkBool; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'ArrowMaterialWidth'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXArrowBrush; N: 'BlendMode'; K: tkBool; F: ''; D: NoDefault),
    (C: TXArrowBrush; N: 'Blend'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXPFXLibSource; N: 'LibSourceID'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'LibSourceName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'LibManagerName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'LibManagerIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'SourceData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'FireData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'TracerData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'ThorData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'FountainData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'TrailData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'AtmosphereData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'SpriteData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'AnimatedSpriteData'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXLibSource; N: 'PFXItem'; K: tkClass; F: ''; D: NoDefault),
    (C: TXPFXSourceLibrary; N: 'PFXCollection'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMovement; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWMovement; N: 'Paths'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMovement; N: 'AutoStartNextPath'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWMovement; N: 'ActivePathIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TOSWMovement; N: 'ActivePath'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMovementPath; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWMovementPath; N: 'PathSplineMode'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWMovementPath; N: 'StartTime'; K: tkFloat; F: 'ftDouble'; D: NoDefault),
    (C: TOSWMovementPath; N: 'EstimateTime'; K: tkFloat; F: 'ftDouble'; D: NoDefault),
    (C: TOSWMovementPath; N: 'Looped'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWMovementPath; N: 'Nodes'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMovementPath; N: 'ShowPath'; K: tkBool; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'CurrentFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'StartFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'EndFrame'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'FrameWidth'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'FrameHeight'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'LibMaterialName'; K: tkAString; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'Frames'; K: tkClass; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'Dimensions'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'Interval'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'FrameRate'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TSpriteAnimation; N: 'Margins'; K: tkClass; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'ImageWidth'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'ImageHeight'; K: tkInteger; F: ''; D: NoDefault),
    (C: TSpriteAnimation; N: 'Uniforms'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWAnimatedSprite; N: 'Animations'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Animation'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'MaterialLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Interval'; K: tkInteger; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AnimationIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AnimationMode'; K: tkEnumeration; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'PixelRatio'; K: tkInteger; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Rotation'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'MirrorU'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'MirrorV'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'FrameRate'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Position'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Scale'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TOSWAnimatedSprite; N: 'OnFrameChanged'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'OnEndFrameReached'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'OnStartFrameReached'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'NoZWrite'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'NoZTest'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'UseLifeColor'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'StartColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'StartTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'LifeColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'LifeTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'EndColor'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'EndTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'BirthTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'CurrTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'OnEndTimeReached'; K: tkMethod; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'TimeLoop'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'TimeLoopBackward'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'TimeBounceBackward'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'StartPower'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'EndPower'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Turn'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'LerpScale'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'LerpRotation'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'StartScale'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'StartRotation'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'EndScale'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'EndRotation'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'SleepTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'TurnTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'TurnDelta'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaStartFactor'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaEndFactor'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaTime'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaDelta'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaPower'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaReset'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaDisabled'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AlphaInvisible'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'Enabled'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AnimationLibMaterial'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWAnimatedSprite; N: 'AnimationIndMaterial'; K: tkInteger; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'BackProperties'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'FrontProperties'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'BlendingMode'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWMaterial; N: 'MaterialOptions'; K: tkSet; F: ''; D: 0),
    (C: TOSWMaterial; N: 'Texture'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'FaceCulling'; K: tkEnumeration; F: ''; D: 0),
    (C: TOSWMaterial; N: 'TextureLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'LibTextureName'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'LibTexture'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'MaterialLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'LibMaterialName'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'LibMaterial'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'TextureEx'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'RegUserEnabled'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWMaterial; N: 'NotifyTexEnabled'; K: tkBool; F: ''; D: NoDefault),
    (C: TOSWDDSImage; N: 'DDSFileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWDDSImage; N: 'IgnoreDDSDetailLevel'; K: tkBool; F: ''; D: NoDefault),
    (C: TXVariationItem; N: 'Green'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXVariationItem; N: 'VariationName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXVariationItem; N: 'VariationItem'; K: tkClass; F: ''; D: NoDefault),
    (C: TXVariationItem; N: 'Frequency'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXTileCollisionTag; N: 'TileBlock'; K: tkAString; F: ''; D: NoDefault),
    (C: TXTileCollisionTag; N: 'Tag'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXAngleCollisionTag; N: 'StartAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXAngleCollisionTag; N: 'EndAngle'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXAngleCollisionTag; N: 'Tag'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXTileCollisionTagCollection; N: 'FileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXAngleCollisionTagCollection; N: 'FileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXWaterProxy; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXWaterProxy; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXWaterProxy; N: 'Terrain'; K: tkClass; F: ''; D: NoDefault),
    (C: TXWaterProxy; N: 'WaterManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXWaterProxy; N: 'RayCastIntersected'; K: tkBool; F: ''; D: NoDefault),
    (C: TXWaterProxy; N: 'WaterOffset'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TOSWApplicationFileIO; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TOSWApplicationFileIO; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TOSWApplicationFileIO; N: 'DlcLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWApplicationFileIO; N: 'ModLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TOSWApplicationFileIO; N: 'PakCollect'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroups; N: 'Player'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroups; N: 'StateMachine'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroups; N: 'Interval'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXGroups; N: 'DateTimeManager'; K: tkClass; F: ''; D: NoDefault),
    (C: TXButtonCollection; N: 'FileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXButtonCollection; N: 'MaterialLibraryInterface'; K: tkClass; F: ''; D: NoDefault),
    (C: TXButtonCollection; N: 'OnSetupElement'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXTerrainLocalParamsCollection; N: 'Owner'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'Tag'; K: tkInteger; F: ''; D: 0),
    (C: TXGroupDataViewer; N: 'Visible'; K: tkBool; F: ''; D: 1),
    (C: TXGroupDataViewer; N: 'GroupDataViewerCollection'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'GroupDataViewerCollectionRenderFix'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'MaterialLibrary'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'GroupZonesCollection'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'PlayerZonesCollection'; K: tkClass; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'RayCast'; K: tkMethod; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentLibMaterialIndex'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentBlinked'; K: tkBool; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentBlinkingCount'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentBlinkingFreq'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentFade'; K: tkBool; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentFadeCount'; K: tkInteger; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentFadeFreq'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentSize'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentMinDistance'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentMidDistance'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentMaxDistance'; K: tkFloat; F: 'ftSingle'; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentAutoDestroy'; K: tkBool; F: ''; D: NoDefault),
    (C: TXGroupDataViewer; N: 'CurrentSelectionViewer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTileBlockLibrary; N: 'NULLTileBlock'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTileBlockLibrary; N: 'MaterialLibContainer'; K: tkClass; F: ''; D: NoDefault),
    (C: TXTileBlockLibrary; N: 'TileBlocksLibMatFileName'; K: tkAString; F: ''; D: NoDefault),
    (C: TXTLFAnimationBehaviour; N: 'Name'; K: tkAString; F: ''; D: NoDefault),
    (C: TXTLFAnimationBehaviour; N: 'TLFObject'; K: tkClass; F: ''; D: NoDefault)
  );

type
  TFixedRow = record
    C: TClass;
    N: string;
    Pub: Boolean;     { published in the original }
    K: TTypeKind;
    T: string;        { name of the property's type in the original }
    D: LongInt;       { default of an ordinal property, NoDefault for none or for other kinds }
  end;

const
  { The properties whose declaration in the port differed from the original's class information (type, kind,
    missing, published although the original keeps them public) and that were brought to the original's
    declaration; the last five: TXBaseActor publishes again what TOSWBaseMesh keeps public. }
  cFixed: array[0..86] of TFixedRow = (
    (C: TSpriteAnimation; N: 'Uniforms'; Pub: True; K: tkClass; T: 'TXDynamicUniforms'; D: NoDefault),
    (C: TOSWBAnimatedSpriteFX; N: 'Manager'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBAtmosphereFX; N: 'Manager'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBAtmosphereFX; N: 'Unscale'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBAtmosphereFX; N: 'Unrotate'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBAtmosphereFX; N: 'Unposition'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBFountainFX; N: 'Manager'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWFullScreenViewer; N: 'VSync'; Pub: True; K: tkEnumeration; T: 'TVSyncMode'; D: 0),
    (C: TOSWHUDSprite; N: 'Material'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWSprite; N: 'Material'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWSceneBuffer; N: 'BackgroundColor'; Pub: True; K: tkInteger; T: 'TColor'; D: -16777201),
    (C: TOSWBSpriteFX; N: 'Manager'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBTrailFX; N: 'Manager'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBaseMesh; N: 'AutoCentering'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBaseMesh; N: 'MaterialLibrary'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBaseMesh; N: 'LightmapLibrary'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBaseMesh; N: 'UseMeshMaterials'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBaseMesh; N: 'NormalsOrientation'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWBaseMesh; N: 'IgnoreMissingTextures'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TOSWSceneViewer; N: 'VSync'; Pub: True; K: tkEnumeration; T: 'TVSyncMode'; D: 1),
    (C: TOSWSceneViewer; N: 'OnTouchMove'; Pub: True; K: tkMethod; T: 'TTouchEvent'; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnTouchUp'; Pub: True; K: tkMethod; T: 'TTouchEvent'; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnTouchDown'; Pub: True; K: tkMethod; T: 'TTouchEvent'; D: NoDefault),
    (C: TOSWSceneViewer; N: 'OnClick'; Pub: True; K: tkMethod; T: 'TNotifyEvent'; D: NoDefault),
    (C: TXBaseActor; N: 'IgnoreMissingTextures'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXWaterProxy; N: 'WaterManager'; Pub: True; K: tkClass; T: 'TXWaterManager'; D: NoDefault),
    (C: TXCoverMesh; N: 'AutoCentering'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXCoverMesh; N: 'MaterialLibrary'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXCoverMesh; N: 'LightmapLibrary'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXCoverMesh; N: 'UseMeshMaterials'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXCoverMesh; N: 'NormalsOrientation'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXCoverMesh; N: 'IgnoreMissingTextures'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXCursorLayer; N: 'Material'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXHorizonRender; N: 'Players'; Pub: True; K: tkClass; T: 'TXPlayers'; D: NoDefault),
    (C: TXLODActor; N: 'DynamicUniforms'; Pub: True; K: tkClass; T: 'TXDynamicUniforms'; D: NoDefault),
    (C: TXLODActor; N: 'IgnoreMissingTextures'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXMiniMap; N: 'Material'; Pub: False; K: tkUnknown; T: ''; D: NoDefault),
    (C: TXObjectItem; N: 'Race'; Pub: True; K: tkClass; T: 'TCollection'; D: NoDefault),
    (C: TXObjectCollection; N: 'Race'; Pub: True; K: tkClass; T: 'TCollection'; D: NoDefault),
    (C: TXProject; N: 'GameMapType'; Pub: True; K: tkEnumeration; T: 'TXGameMapType'; D: NoDefault),
    (C: TXRenderTree; N: 'SceneCliffCollection'; Pub: True; K: tkClass; T: 'TXDummyCollection'; D: NoDefault),
    (C: TXRenderTree; N: 'SceneObjectCollection'; Pub: True; K: tkClass; T: 'TXDummyCollection'; D: NoDefault),
    (C: TXRenderTree; N: 'CursorLayer'; Pub: True; K: tkClass; T: 'TXCursorLayer'; D: NoDefault),
    (C: TXRenderTree; N: 'PerfView'; Pub: True; K: tkClass; T: 'TXPerfView'; D: NoDefault),
    (C: TXRenderTree; N: 'PerfViewRender'; Pub: True; K: tkClass; T: 'TXPerfView'; D: NoDefault),
    (C: TXRenderTree; N: 'PerfViewProgress'; Pub: True; K: tkClass; T: 'TXPerfView'; D: NoDefault),
    (C: TXRenderTree; N: 'PerfViewLanSend'; Pub: True; K: tkClass; T: 'TXPerfView'; D: NoDefault),
    (C: TXRenderTree; N: 'PerfViewLanRecv'; Pub: True; K: tkClass; T: 'TXPerfView'; D: NoDefault),
    (C: TXRenderTree; N: 'SelectionBrush'; Pub: True; K: tkClass; T: 'TXSelectionBrush'; D: NoDefault),
    (C: TXRenderTree; N: 'Environment'; Pub: True; K: tkClass; T: 'TXEnvironment'; D: NoDefault),
    (C: TXRenderTree; N: 'GuiBaseControl'; Pub: True; K: tkClass; T: 'TXBaseControl'; D: NoDefault),
    (C: TXRenderTree; N: 'ProgressBar'; Pub: True; K: tkClass; T: 'TXProgressBar'; D: NoDefault),
    (C: TXRenderTree; N: 'Listener'; Pub: True; K: tkClass; T: 'TOSWDummyCube'; D: NoDefault),
    (C: TXRenderTree; N: 'SceneCamerasCollection'; Pub: True; K: tkClass; T: 'TOSWDummyCube'; D: NoDefault),
    (C: TXRenderTree; N: 'WorldViewer'; Pub: True; K: tkClass; T: 'TXWorldViewer'; D: NoDefault),
    (C: TXRenderTree; N: 'PatternMask'; Pub: True; K: tkClass; T: 'TXPatternMask'; D: NoDefault),
    (C: TXRenderTree; N: 'ArmiesViewer'; Pub: True; K: tkClass; T: 'TXArmiesViewer'; D: NoDefault),
    (C: TXRenderTree; N: 'AIRegionViewer'; Pub: True; K: tkClass; T: 'TXAIRegionViewer'; D: NoDefault),
    (C: TXRenderTree; N: 'ArrowBrush'; Pub: True; K: tkClass; T: 'TXArrowBrush'; D: NoDefault),
    (C: TXRenderTree; N: 'GroupDataViewer'; Pub: True; K: tkClass; T: 'TXGroupDataViewer'; D: NoDefault),
    (C: TXRenderTree; N: 'HighlightRender'; Pub: True; K: tkClass; T: 'TXHighlightRender'; D: NoDefault),
    (C: TXRenderTree; N: 'PerlinFXRenderer'; Pub: True; K: tkClass; T: 'TOSWParticleFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'FireFXRenderer'; Pub: True; K: tkClass; T: 'TOSWFireFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'TracerFXRenderer'; Pub: True; K: tkClass; T: 'TXTracerFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'ThorFXRenderer'; Pub: True; K: tkClass; T: 'TOSWThorFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'FountainFXRenderer'; Pub: True; K: tkClass; T: 'TOSWFountainFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'TrailFXRenderer'; Pub: True; K: tkClass; T: 'TOSWTrailFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'AtmosphereFXRenderer'; Pub: True; K: tkClass; T: 'TOSWAtmosphereFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'SpriteFXRenderer'; Pub: True; K: tkClass; T: 'TOSWSpriteFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'AnimatedSpriteFXRenderer'; Pub: True; K: tkClass; T: 'TOSWAnimatedSpriteFXRenderer'; D: NoDefault),
    (C: TXRenderTree; N: 'MiniMap'; Pub: True; K: tkClass; T: 'TXMiniMap'; D: NoDefault),
    (C: TXRenderTree; N: 'HDRType'; Pub: True; K: tkEnumeration; T: 'TXHDRType'; D: NoDefault),
    (C: TXRenderTree; N: 'OutShaderRender'; Pub: True; K: tkClass; T: 'TOSWDummyCube'; D: NoDefault),
    (C: TXRenderTree; N: 'GraphDebugger'; Pub: True; K: tkClass; T: 'TXGraphDebugger'; D: NoDefault),
    (C: TXTerrain; N: 'WaterManager'; Pub: True; K: tkClass; T: 'TXWaterManager'; D: NoDefault),
    (C: TXVideoPlayer; N: 'Handle'; Pub: True; K: tkInteger; T: 'HWND'; D: NoDefault),
    (C: TXViewer; N: 'Handle'; Pub: True; K: tkInteger; T: 'HWND'; D: NoDefault),
    (C: TXViewer; N: 'VSyncMode'; Pub: True; K: tkEnumeration; T: 'TVSyncMode'; D: 1),
    (C: TXViewer; N: 'TextureFilteringQuality'; Pub: True; K: tkEnumeration; T: 'TOSWTextureFilteringQuality'; D: NoDefault),
    (C: TXViewer; N: 'AntiAliasing'; Pub: True; K: tkEnumeration; T: 'TOSWAntiAliasing'; D: NoDefault),
    (C: TXViewer; N: 'DirectAntiAliasing'; Pub: True; K: tkEnumeration; T: 'TOSWAntiAliasing'; D: NoDefault),
    (C: TXWorldViewer; N: 'Map'; Pub: True; K: tkClass; T: 'TObject'; D: NoDefault),
    (C: TXBaseActor; N: 'AutoCentering'; Pub: True; K: tkSet; T: 'TMeshAutoCenterings'; D: 0),
    (C: TXBaseActor; N: 'MaterialLibrary'; Pub: True; K: tkClass; T: 'TOSWMaterialLibrary'; D: NoDefault),
    (C: TXBaseActor; N: 'LightmapLibrary'; Pub: True; K: tkClass; T: 'TOSWMaterialLibrary'; D: NoDefault),
    (C: TXBaseActor; N: 'UseMeshMaterials'; Pub: True; K: tkBool; T: 'Boolean'; D: 1),
    (C: TXBaseActor; N: 'NormalsOrientation'; Pub: True; K: tkEnumeration; T: 'TMeshNormalsOrientation'; D: 0)
  );

procedure TTestPublishedProps.TestTableOfTheOriginal;
var
  I: Integer;
  P: PPropInfo;
  S, Errors: string;
  Bad: Integer;
begin
  Errors := '';
  Bad := 0;
  for I := Low(cRows) to High(cRows) do
    with cRows[I] do
    begin
      S := C.ClassName + '.' + N;
      P := GetPropInfo(C, N);
      if P = nil then
      begin
        Errors := Errors + ' missing ' + S + ';';
        Inc(Bad);
        Continue;
      end;
      if P^.PropType^.Kind <> K then
        Errors := Errors + ' kind ' + S + ' ' + GetEnumName(TypeInfo(TTypeKind), Ord(P^.PropType^.Kind)) + ';'
      else if (K = tkFloat) and (GetEnumName(TypeInfo(TFloatType), Ord(GetTypeData(P^.PropType)^.FloatType)) <> F) then
        Errors := Errors + ' float ' + S + ';'
      else if (D <> NoDefault) and (P^.Default <> D) then
        Errors := Errors + ' default ' + S + ' ' + IntToStr(P^.Default) + ';'
      else if (D = NoDefault) and (K in [tkInteger, tkEnumeration, tkBool, tkSet, tkChar]) and
        (P^.Default <> NoDefault) then
        Errors := Errors + ' default ' + S + ' ' + IntToStr(P^.Default) + ' (original: none);'
      else
        Continue;
      Inc(Bad);
    end;
  AssertEquals('differences:' + Errors, 0, Bad);
end;

procedure TTestPublishedProps.TestDefaultsOfTheOriginal;

  procedure Check(C: TClass; const AName: string; D: LongInt);
  var
    P: PPropInfo;
  begin
    P := GetPropInfo(C, AName);
    AssertNotNull(C.ClassName + '.' + AName + ' published', P);
    AssertEquals(C.ClassName + '.' + AName + ' default', D, P^.Default);
  end;

begin
  Check(TOSWAtmosphere, 'Slices', 60);
  Check(TOSWAtmosphere, 'BlendingMode', Ord(abmOneMinusSrcAlpha));
  Check(TOSWStaticImposterBuilder, 'SampleSize', 32);   { the constructor still sets 16, as the original does }
  Check(TOSWDummyCube, 'CamInvarianceMode', Ord(cimNone));
  Check(TXTerrain, 'CamInvarianceMode', Ord(cimNone));
  Check(TOSWPerlinPFXManager, 'TexMapSize', 6);
  Check(TOSWPerlinPFXManager, 'NoiseSeed', 0);
  Check(TOSWPerlinPFXManager, 'NoiseScale', 100);
  Check(TOSWPerlinPFXManager, 'NoiseAmplitude', 50);
  Check(TOSWPerlinPFXManager, 'PointLightImage', 0);
  Check(TOSWPerlinPFXManager, 'ColorMode', Ord(scmInner));
  Check(TOSWPerlinPFXManager, 'SpritesPerTexture', Ord(sptFour));
  Check(TOSWBThorFX, 'ZWrite', 0);
  Check(TOSWBThorFX, 'ZTest', 1);
  Check(TOSWSceneBuffer, 'BackgroundColor', LongInt($FF00000F));
  Check(TOSWSceneBuffer, 'DrawState', Ord(dsRendering));
  Check(TXViewer, 'Width', 256);
  Check(TXViewer, 'Height', 256);
  Check(TXViewer, 'StayOnTop', 0);
  Check(TXViewer, 'Cursor', 0);
end;

procedure TTestPublishedProps.TestRenamedEffectSourcesArePublishedUnderTheOriginalNames;
const
  cOrig: array[0..8] of string = ('SourceData', 'FireData', 'TracerData', 'ThorData', 'FountainData', 'TrailData',
    'AtmosphereData', 'SpriteData', 'AnimatedSpriteData');
  cPort: array[0..8] of string = ('Source', 'Fire', 'Tracer', 'Thor', 'Fountain', 'Trail', 'Atmosphere', 'Sprite',
    'AnimatedSprite');
var
  I: Integer;
begin
  for I := 0 to High(cOrig) do
  begin
    AssertNotNull(cOrig[I] + ' published', GetPropInfo(TXPFXLibSource, cOrig[I]));
    AssertNull(cPort[I] + ' (port name) not published', GetPropInfo(TXPFXLibSource, cPort[I]));
  end;
end;

procedure TTestPublishedProps.TestDeclarationsOfTheOriginal;
var
  I: Integer;
  P: PPropInfo;
  S, Errors: string;
  Bad: Integer;
begin
  Errors := '';
  Bad := 0;
  for I := Low(cFixed) to High(cFixed) do
    with cFixed[I] do
    begin
      S := C.ClassName + '.' + N;
      P := GetPropInfo(C, N);
      if not Pub then
      begin
        if P <> nil then
        begin
          Errors := Errors + ' published ' + S + ' (original: public);';
          Inc(Bad);
        end;
        Continue;
      end;
      if P = nil then
        Errors := Errors + ' missing ' + S + ';'
      else if P^.PropType^.Kind <> K then
        Errors := Errors + ' kind ' + S + ' ' + GetEnumName(TypeInfo(TTypeKind), Ord(P^.PropType^.Kind)) + ';'
      else if not SameText(P^.PropType^.Name, T) then
        Errors := Errors + ' type ' + S + ' ' + P^.PropType^.Name + ' (original: ' + T + ');'
      else if (D <> NoDefault) and (P^.Default <> D) then
        Errors := Errors + ' default ' + S + ' ' + IntToStr(P^.Default) + ';'
      else if (D = NoDefault) and (K in [tkInteger, tkEnumeration, tkBool, tkSet, tkChar]) and
        (P^.Default <> NoDefault) then
        Errors := Errors + ' default ' + S + ' ' + IntToStr(P^.Default) + ' (original: none);'
      else
        Continue;
      Inc(Bad);
    end;
  AssertEquals('differences:' + Errors, 0, Bad);
end;

procedure TTestPublishedProps.TestEnumerationsOfTheOriginal;

  procedure Check(T: PTypeInfo; const Names: array of string);
  var
    I: Integer;
  begin
    AssertEquals(T^.Name + ' kind', Ord(tkEnumeration), Ord(T^.Kind));
    AssertEquals(T^.Name + ' count', Length(Names), GetTypeData(T)^.MaxValue + 1);
    for I := 0 to High(Names) do
      AssertEquals(T^.Name + ' ' + IntToStr(I), Names[I], GetEnumName(T, I));
  end;

begin
  Check(TypeInfo(TVSyncMode), ['vsmSync', 'vsmNoSync']);
  Check(TypeInfo(TXGameMapType), ['gmtOriginal', 'gmtSave', 'gmtReplay']);
  Check(TypeInfo(TXHDRType), ['htNone', 'htPseudoHDR']);
  { they replace byte fields of the original's layout }
  AssertEquals('TVSyncMode size', 1, SizeOf(TVSyncMode));
  AssertEquals('TXGameMapType size', 1, SizeOf(TXGameMapType));
  AssertEquals('TXHDRType size', 1, SizeOf(TXHDRType));
end;

procedure TTestPublishedProps.TestTypesNamedAsInDelphi7;
var
  TD: PTypeData;
begin
  AssertEquals('HWND', 'HWND', PTypeInfo(TypeInfo(D7Types.HWND))^.Name);
  AssertEquals('HWND size', 4, SizeOf(D7Types.HWND));
  AssertEquals('HWND unsigned', Ord(otULong), Ord(GetTypeData(TypeInfo(D7Types.HWND))^.OrdType));
  AssertEquals('TColor', 'TColor', PTypeInfo(TypeInfo(D7Types.TColor))^.Name);
  AssertEquals('TColor size', 4, SizeOf(D7Types.TColor));
  AssertEquals('TColor signed', Ord(otSLong), Ord(GetTypeData(TypeInfo(D7Types.TColor))^.OrdType));
  { the method type of the touch events: x, y, touchwidth, touchheight: Integer; touchid: Cardinal;
    multitouch: Boolean }
  TD := GetTypeData(TypeInfo(TTouchEvent));
  AssertEquals('TTouchEvent kind', Ord(mkProcedure), Ord(TD^.MethodKind));
  AssertEquals('TTouchEvent parameters', 6 + 1, TD^.ParamCount);   { FPC lists the hidden Self too }
end;

procedure TTestPublishedProps.TestSceneViewerOnClickStoredByFunction;
var
  P: PPropInfo;
begin
  { the original: stored IsOnClickStored (VCL TControl, not stored while an action supplies the handler) }
  P := GetPropInfo(TOSWSceneViewer, 'OnClick');
  AssertNotNull('OnClick published', P);
  AssertEquals('stored by a static method', ptStatic, (P^.PropProcs shr 4) and 3);
end;

initialization
  RegisterTest(TTestPublishedProps);
end.
