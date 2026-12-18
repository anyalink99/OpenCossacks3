unit XRenderer;

interface

uses OSWScene, XGroupDataViewer, XWorldViewer, XPHDR, XFOWRender, OSWSerializer, XHorizonRender, XShadowMap, XTerrain, XTerrainBorders, XTypes, Classes, XSpacePartition, XCamera, XGui, XPerformanceView, XSelectionBrush, XSound, OSWState, OSWMisc, XMiniMap, XViewFrustum, XStretchBrush, XCursor, XTracerFX,
  OSWObjects, OSWThorFX, OSWFountainFX, OSWFireFX, OSWTrail, OSWAtmosphere,
  OSWParticleFX, OSWSpriteFX, OSWAnimatedSprite, XHighlight, XProgressBar,
  XPatternMask, XArmiesViewer, XAIRegionViewer, XArrowBrush, XLODActorLibrary,
  XEnvironment, XGraphDebugger, OSWTexture;

type
  TXRenderTree = class;

  TXRender = class(TComponent) // @size $38
  public
    FScene: TOSWScene; // @offset $30
    procedure PrepareSceneProperties; // @addr $5DAB0C
    destructor Destroy; override; // @addr $5DAAD0
  public
    Tree: TXRenderTree; // @offset $34
    constructor Create(AOwner: TComponent); override; // @addr $5DAA54 @slot $2C
  published
    property Scene: TOSWScene read FScene;
    property RenderTree: TXRenderTree read Tree;
  end;

  TXRenderTree = class(TOSWBaseSceneObject) // @size $164
  public
    FRender: TXRender; // @offset $A0
    FSceneCliffCollection: TXDummyCollection; // @offset $A4
    FSceneObjectCollection: TXDummyCollection; // @offset $A8
    FCameraRoot: TOSWDummyCube; // @offset $AC
    FSpacePartition: TXSpacePartition; // @offset $B0
    FTerrain: TXTerrain; // @offset $B4
    FEnvironment: TXEnvironment; // @offset $B8
    FCameras: TXCameraList; // @offset $BC
    FUseSoundManagerListenerAsObject: TOSWDummyCube; // @offset $C0
    FShadowMap: TXShadowMap; // @offset $C4
    FSelectionBrush: TXSelectionBrush; // @offset $C8
    FGui: TXBaseControl; // @offset $CC
    FRenderEnabled: Boolean; // @offset $D0
    FProgressEnabled: Boolean; // @offset $D1
    FProgressPaused: Boolean; // @offset $D2
    FShadowEnabled: Boolean; // @offset $D3
    FSoundVolumes: TXSoundVolumes; // @offset $D4
    FWorldViewer: TXWorldViewer; // @offset $D8
    FPatternMask: TXPatternMask; // @offset $DC
    FArmiesViewer: TXArmiesViewer; // @offset $E0
    FAIRegionViewer: TXAIRegionViewer; // @offset $E4
    FGroupDataViewer: TXGroupDataViewer; // @offset $E8
    FHighlightRender: TXHighlightRender; // @offset $EC
    FArrowBrush: TXArrowBrush; // @offset $F0
    FParticleRenderer: TOSWParticleFXRenderer; // @offset $F4
    FFireRenderer: TOSWFireFXRenderer; // @offset $F8
    FTracerRenderer: TXTracerFXRenderer; // @offset $FC
    FThorRenderer: TOSWThorFXRenderer; // @offset $100
    FFountainRenderer: TOSWFountainFXRenderer; // @offset $104
    FTrailRenderer: TOSWTrailFXRenderer; // @offset $108
    FAtmosphereRenderer: TOSWAtmosphereFXRenderer; // @offset $10C
    FSpriteRenderer: TOSWSpriteFXRenderer; // @offset $110
    FAnimatedSpriteRenderer: TOSWAnimatedSpriteFXRenderer; // @offset $114
    FFogOfWar: TOSWFOWRender; // @offset $118
    FMiniMap: TXMiniMap; // @offset $11C
    FCursorLayer: TXCursorLayer; // @offset $120
    FPerfView: TXPerfView; // @offset $124
    FPerfViewRender: TXPerfView; // @offset $128
    FPerfViewProgress: TXPerfView; // @offset $12C
    FPerfViewLanSend: TXPerfView; // @offset $130
    FPerfViewLanRecv: TXPerfView; // @offset $134
    FStretchBrush: TXStretchBrush; // @offset $138
    FProgressBar: TXProgressBar; // @offset $13C
    FViewFrustum: TXViewFrustum; // @offset $140
    FHorizon: TXHorizonRender; // @offset $144
    FPHDR: TXPHDR; // @offset $148
    FRenderGUI: Boolean; // @offset $14C
    FHDRType: TXHDRType; // @offset $14D
    FTerrainBorders: TXTerrainBorders; // @offset $150
    FHDRInitialized: Boolean; // @offset $154
    FHDRTypeChanged: Boolean; // @offset $155
    FOverlayRoot: TOSWDummyCube; // @offset $158
    FGraphDebugger: TXGraphDebugger; // @offset $15C
    FDOFEnable: Boolean; // @offset $160
    FSSAOEnable: Boolean; // @offset $161
    FFXAAEnable: Boolean; // @offset $162
    constructor Create(AOwner: TComponent; Render: TXRender); reintroduce; // @addr $5DB2DC
    procedure DestroyRenderTree; // @addr $5DB24C
    destructor Destroy; override; // @addr $5DB398
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5DBCB4 @slot $30
    procedure DoResize; // @addr $5DC74C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5DB610 @slot $98
    procedure DoRenderQuadSSAO(var RCI: TRenderContextInfo); // @addr $5DB3FC
    procedure CalculateQuadrangle(var RCI: TRenderContextInfo); // @addr $5DC27C
    procedure RecreateRenderTree; // @unbound
    procedure ClearCliffCollection; // @unbound
    procedure ClearObjectCollection; // @unbound
    procedure CreateRenderTree; // @addr $5DAB28
    function GetFOWEnable: Boolean; // @addr $5DB29C
    procedure SetFOWEnable(Val: Boolean); // @addr $5DB2A8
    procedure SetShadowEnable(Enabled: Boolean); // @addr $5DC58C
    procedure SetHDRType(Value: TXHDRType); // @addr $5DB274
    procedure CreatePerfViewLan; // @addr $5DC5A4
    procedure ResetRenderTree; // @addr $5DBDC0
  published
    property Render: TXRender read FRender;
    property SceneCliffCollection: TXDummyCollection read FSceneCliffCollection;
    property SceneObjectCollection: TXDummyCollection read FSceneObjectCollection;
    property CursorLayer: TXCursorLayer read FCursorLayer;
    property PerfView: TXPerfView read FPerfView;
    property PerfViewRender: TXPerfView read FPerfViewRender;
    property PerfViewProgress: TXPerfView read FPerfViewProgress;
    property PerfViewLanSend: TXPerfView read FPerfViewLanSend;
    property PerfViewLanRecv: TXPerfView read FPerfViewLanRecv;
    property ShadowMap: TXShadowMap read FShadowMap;
    property SelectionBrush: TXSelectionBrush read FSelectionBrush;
    property SpacePartition: TXSpacePartition read FSpacePartition;
    property Terrain: TXTerrain read FTerrain;
    property Environment: TXEnvironment read FEnvironment;
    property GuiBaseControl: TXBaseControl read FGui;
    property ProgressBar: TXProgressBar read FProgressBar;
    property CameraList: TXCameraList read FCameras;
    property Listener: TOSWDummyCube read FUseSoundManagerListenerAsObject;
    property SceneCamerasCollection: TOSWDummyCube read FCameraRoot;
    property ViewFrustum: TXViewFrustum read FViewFrustum;
    property RenderEnable: Boolean read FRenderEnabled write FRenderEnabled;
    property ProgressEnable: Boolean read FProgressEnabled write FProgressEnabled;
    property ProgressPauseMode: Boolean read FProgressPaused write FProgressPaused;
    property ShadowEnable: Boolean read FShadowEnabled write SetShadowEnable;
    property SoundVolumes: TXSoundVolumes read FSoundVolumes;
    property WorldViewer: TXWorldViewer read FWorldViewer;
    property PatternMask: TXPatternMask read FPatternMask;
    property ArmiesViewer: TXArmiesViewer read FArmiesViewer;
    property AIRegionViewer: TXAIRegionViewer read FAIRegionViewer;
    property ArrowBrush: TXArrowBrush read FArrowBrush;
    property GroupDataViewer: TXGroupDataViewer read FGroupDataViewer;
    property HighlightRender: TXHighlightRender read FHighlightRender;
    property StretchBrush: TXStretchBrush read FStretchBrush;
    property PerlinFXRenderer: TOSWParticleFXRenderer read FParticleRenderer;
    property FireFXRenderer: TOSWFireFXRenderer read FFireRenderer;
    property TracerFXRenderer: TXTracerFXRenderer read FTracerRenderer;
    property ThorFXRenderer: TOSWThorFXRenderer read FThorRenderer;
    property FountainFXRenderer: TOSWFountainFXRenderer read FFountainRenderer;
    property TrailFXRenderer: TOSWTrailFXRenderer read FTrailRenderer;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read FAtmosphereRenderer;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read FSpriteRenderer;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read FAnimatedSpriteRenderer;
    property FOWRender: TOSWFOWRender read FFogOfWar;
    property MiniMap: TXMiniMap read FMiniMap;
    property PHDR: TXPHDR read FPHDR;
    property HDRType: TXHDRType read FHDRType write SetHDRType;
    property HorizonRender: TXHorizonRender read FHorizon;
    property RenderGUI: Boolean read FRenderGUI write FRenderGUI;
    property TerrainBorders: TXTerrainBorders read FTerrainBorders;
    property OutShaderRender: TOSWDummyCube read FOverlayRoot;
    property DOFEnable: Boolean read FDOFEnable write FDOFEnable;
    property SSAOEnable: Boolean read FSSAOEnable write FSSAOEnable;
    property FXAAEnable: Boolean read FFXAAEnable write FFXAAEnable;
    property FOWEnable: Boolean read GetFOWEnable write SetFOWEnable;
    property GraphDebugger: TXGraphDebugger read FGraphDebugger;
  end;

function HDRTypeToString(Value: TXHDRType): AnsiString; // @addr $5DA9DC

function StringToHDRType(Value: AnsiString): TXHDRType; // @addr $5DA9FC

implementation

uses OSWXOpenGL, OSWOpenGL, OSWGeometry, OSWGui,
  XLightShader, XBaseActor, XWater, OSWVectorFileObjects, XCover, XMath{$IFDEF FPC}{$IFNDEF LINUX}, Windows, XPortSettings, XReplayLiveOverlay, XNativeSettingsInjector{$ENDIF}{$ENDIF};

const
  GLModelView = $1700;
  GLProjection = $1701;
  GLQuads = 7;
  GLProjectionMatrix = $0BA7;
  GLModelViewMatrix = $0BA6;
  {$IFDEF FPC}{$IFNDEF LINUX}
  GLTextureFilterControl = $8500;
  GLTextureLodBias = $8501;
  GLTextureUnit0 = $84C0;
  {$ENDIF}{$ENDIF}

{$IFDEF FPC}
type
  TQuadCacheKey = record
    Tree: TXRenderTree;
    TerrainData: Pointer;
    Projection: TMatrix;
    ModelView: TMatrix;
    ViewportW: Integer;
    ViewportH: Integer;
    HDepthOfView: Single;
    VisibilityHeightMargin: Single;
    VisibilityCulling: TXSpacePartitionRenderMode;
  end;

var
  gQuadCacheValid: Boolean = False;
  gQuadCacheKey: TQuadCacheKey;
  gQuadCacheFarQuad: TQuad;
  gQuadCacheVisQuad: TQuad;
  gQuadCacheMinHeight: Single;
  gQuadCacheMaxHeight: Single;
  {$IFDEF CPUX86_64}{$IFNDEF LINUX}
  gQpcInvFreqMs: Double = 0.0;

procedure EnsureQpcFreq;
var
  Freq: Int64;
begin
  if gQpcInvFreqMs = 0.0 then
  begin
    if QueryPerformanceFrequency(Freq) and (Freq > 0) then
      gQpcInvFreqMs := 1000.0 / Freq
    else
      gQpcInvFreqMs := 0.0001;
  end;
end;
  {$ENDIF}{$ENDIF}
  {$IFNDEF LINUX}
procedure SetWorldTextureLodBias(Bias: Single);
var
  UnitIdx: Integer;
begin
  if not GL_EXT_texture_lod_bias then Exit;
  if Assigned(glActiveTextureARB) then
  begin
    for UnitIdx := 0 to 2 do
    begin
      glActiveTextureARB(GLTextureUnit0 + Cardinal(UnitIdx));
      glTexEnvf(GLTextureFilterControl, GLTextureLodBias, Bias);
    end;
    glActiveTextureARB(GLTextureUnit0);
  end
  else
    glTexEnvf(GLTextureFilterControl, GLTextureLodBias, Bias);
end;
  {$ENDIF}

procedure InvalidateQuadCache(Tree: TXRenderTree);
begin
  if gQuadCacheValid and (gQuadCacheKey.Tree = Tree) then
    gQuadCacheValid := False;
  {$IFDEF CPUX86_64}
  gShadowCamProjValid := False;
  {$ENDIF}
end;
{$ENDIF}

{ @routine $5DA9DC HDRTypeToString }
function HDRTypeToString(Value: TXHDRType): AnsiString;
begin
  Result := cTXHDRType[Value];
end;
{ @end $5DA9DC }

{ @routine $5DA9FC StringToHDRType }
function StringToHDRType(Value: AnsiString): TXHDRType;
begin
  Result := TXHDRType(GetEnumByName(cTXHDRType, Value, 0));
end;
{ @end $5DA9FC }

{ @routine $5DAA54 TXRender_Create }
constructor TXRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FScene := TOSWScene.Create(Self);
  PrepareSceneProperties;
  Tree := TXRenderTree.Create(Scene.Objects, Self);
  Scene.Objects.AddChild(Tree);
end;
{ @end $5DAA54 }

{ @routine $5DAAD0 TXRender_Destroy }
destructor TXRender.Destroy;
begin
  if Tree <> nil then
  begin
    Tree.Destroy;
    Tree := nil;
  end;
  if FScene <> nil then
  begin
    FScene.Destroy;
    FScene := nil;
  end;
  inherited Destroy;
end;
{ @end $5DAAD0 }

{ @routine $5DAB0C TXRender_PrepareSceneProperties }
procedure TXRender.PrepareSceneProperties;
begin
  Scene.SetObjectsSorting(osRenderBlendedLast);
  Scene.SetVisibilityCulling(vcObjectBased);
end;
{ @end $5DAB0C }

{ @routine $5DAB28 TXRenderTree_CreateRenderTree }
procedure TXRenderTree.CreateRenderTree;
var
  Camera: TOSWCamera;
begin
  FEnvironment := TXEnvironment(AddNewChildFirst(TXEnvironment));
  FEnvironment.ParticleCubeManager.FAir := FEnvironment.Air;
  FShadowMap := TXShadowMap(AddNewChild(TXShadowMap));
  FShadowMap.FShadowTextureEnabled := True;
  FHorizon := TXHorizonRender(FShadowMap.AddNewChild(TXHorizonRender));
  FEnvironment.HorizonRender := FHorizon;
  FTerrainBorders := FHorizon.TerrainBorders;
  FTerrain := TXTerrain(FShadowMap.AddNewChild(TXTerrain));
  FTerrain.SetTerrainSet(nil);
  FTerrain.FHeightField.ShadowMap := FShadowMap;
  FTerrain.Borders := TXTerrainBordersClass(FTerrainBorders);
  FTerrainBorders.Terrain := FTerrain;
  FTerrainBorders.ReinitBorders;
  FOverlayRoot := TOSWDummyCube(AddNewChild(TOSWDummyCube));
  FOverlayRoot.SetVisible(False);
  FOverlayRoot.SetVisibilityCulling(vcNone);
  FGroupDataViewer := TXGroupDataViewer(FShadowMap.AddNewChild(TXGroupDataViewer));
  FGroupDataViewer.SetVisible(True);
  FHighlightRender := TXHighlightRender(FShadowMap.AddNewChild(TXHighlightRender));
  FHighlightRender.SetVisible(True);
  FSpacePartition := TXSpacePartition(FShadowMap.AddNewChild(TXSpacePartition));
  FTerrain.SpacePartition := FSpacePartition;
  FShadowMap.FHorizon := FHorizon;
  FShadowMap.FTerrain := FTerrain;
  FShadowMap.FGroupDataViewer := FGroupDataViewer;
  FShadowMap.FHighlightRender := FHighlightRender;
  FShadowMap.FSpacePartition := FSpacePartition;
  FCameraRoot := TOSWDummyCube(AddNewChild(TOSWDummyCube));
  FCameras := TXCameraList.Create(FCameraRoot);
  FUseSoundManagerListenerAsObject := TOSWDummyCube(FCameras.FCamera.AddNewChild(TOSWDummyCube));
  FSelectionBrush := TXSelectionBrush(FOverlayRoot.AddNewChild(TXSelectionBrush));
  FGui := TXBaseControl(FOverlayRoot.AddNewChild(TXBaseControl));
  FGui.SetVisibilityCulling(vcNone);
  FGui.SetObjectsSorting(osNone);
  FGui.SetVisible(False);
  SetGuiHookObject(FGui);
  FProgressBar := TXProgressBar(FOverlayRoot.AddNewChild(TXProgressBar));
  FProgressBar.SetVisibilityCulling(vcNone);
  FProgressBar.SetObjectsSorting(osNone);
  FProgressBar.SetVisible(False);
  FSceneCliffCollection := TXDummyCollection(AddNewChild(TXDummyCollection));
  FSceneObjectCollection := TXDummyCollection(AddNewChild(TXDummyCollection));
  FSoundVolumes := TXSoundVolumes(FOverlayRoot.AddNewChild(TXSoundVolumes));
  FWorldViewer := TXWorldViewer(FOverlayRoot.AddNewChild(TXWorldViewer));
  FWorldViewer.SetVisible(False);
  FWorldViewer.SetTerrain(FTerrain);
  FPatternMask := TXPatternMask(FOverlayRoot.AddNewChild(TXPatternMask));
  FPatternMask.SetVisible(False);
  FPatternMask.Terrain := FTerrain;
  FArmiesViewer := TXArmiesViewer(FOverlayRoot.AddNewChild(TXArmiesViewer));
  FArmiesViewer.SetVisible(False);
  FArmiesViewer.Terrain := FTerrain;
  FAIRegionViewer := TXAIRegionViewer(FOverlayRoot.AddNewChild(TXAIRegionViewer));
  FAIRegionViewer.SetVisible(False);
  FAIRegionViewer.Terrain := FTerrain;
  FArrowBrush := TXArrowBrush(FOverlayRoot.AddNewChild(TXArrowBrush));
  FArrowBrush.SetVisible(False);
  FStretchBrush := TXStretchBrush(FOverlayRoot.AddNewChild(TXStretchBrush));
  FStretchBrush.SetVisible(False);
  FHorizon.SetRenderTree(Self);
  FTracerRenderer := TXTracerFXRenderer(AddNewChild(TXTracerFXRenderer));
  FThorRenderer := TOSWThorFXRenderer(AddNewChild(TOSWThorFXRenderer));
  FFountainRenderer := TOSWFountainFXRenderer(AddNewChild(TOSWFountainFXRenderer));
  FFireRenderer := TOSWFireFXRenderer(AddNewChild(TOSWFireFXRenderer));
  FTrailRenderer := TOSWTrailFXRenderer(AddNewChild(TOSWTrailFXRenderer));
  FAtmosphereRenderer := TOSWAtmosphereFXRenderer(AddNewChild(TOSWAtmosphereFXRenderer));
  FParticleRenderer := TOSWParticleFXRenderer(AddNewChild(TOSWParticleFXRenderer));
  FSpriteRenderer := TOSWSpriteFXRenderer(AddNewChild(TOSWSpriteFXRenderer));
  FAnimatedSpriteRenderer := TOSWAnimatedSpriteFXRenderer(AddNewChild(TOSWAnimatedSpriteFXRenderer));
  FAnimatedSpriteRenderer.FLightShader := FShadowMap.LightShader;
  FFogOfWar := TOSWFOWRender(FOverlayRoot.AddNewChild(TOSWFOWRender));
  FMiniMap := TXMiniMap(AddNewChild(TXMiniMap));
  FPerfView := TXPerfView(FOverlayRoot.AddNewChild(TXPerfView));
  PerfView.SetLogicWidth(400);
  PerfView.FPositionX := 10;
  PerfView.FPositionY := 10;
  PerfView.SetCaption('Engine ');
  PerfView.SetVisible(False);
  FPerfViewRender := TXPerfView(FOverlayRoot.AddNewChild(TXPerfView));
  PerfViewRender.SetLogicWidth(400);
  PerfViewRender.PerfStyle := psUser;
  PerfViewRender.FPositionX := 10;
  PerfViewRender.FPositionY := PerfView.FPositionY + PerfView.FLogicHeight + 10;
  PerfViewRender.FGraph.LineColor.SetColor(1, 0, 0, 0.6);
  PerfViewRender.SetCaption('Renderer ');
  PerfViewRender.SetVisible(False);
  FPerfViewProgress := TXPerfView(FOverlayRoot.AddNewChild(TXPerfView));
  PerfViewProgress.SetLogicWidth(400);
  PerfViewProgress.PerfStyle := psUser;
  PerfViewProgress.FPositionX := 10;
  PerfViewProgress.FPositionY := PerfViewRender.FPositionY + PerfViewRender.FLogicHeight + 10;
  PerfViewProgress.FGraph.LineColor.SetColor(0, 1, 0, 0.6);
  PerfViewProgress.SetCaption('Progress ');
  PerfViewProgress.FVerticalScale := 50;
  PerfViewProgress.SetVisible(False);
  FPerfViewLanSend := nil;
  FPerfViewLanRecv := nil;
  Camera := TOSWCamera(AddNewChild(TOSWCamera));
  FCursorLayer := TXCursorLayer(AddNewChild(TXCursorLayer));
  FMiniMap.SetCamera(Camera);
  FMiniMap.SetTargetObject(FShadowMap);
  FMiniMap.SetRenderTree(Self);
  FGui.SetMiniMap(FMiniMap);
end;
{ @end $5DAB28 }

{ @routine $5DB24C TXRenderTree_DestroyRenderTree }
procedure TXRenderTree.DestroyRenderTree;
begin
  {$IFDEF FPC}
  InvalidateQuadCache(Self);
  {$ENDIF}
  if FCameras <> nil then
  begin
    FCameras.Destroy;
    FCameras := nil;
  end;
  if FMiniMap <> nil then
    FMiniMap.SetCameraToBuffer(nil);
  DeleteChildren;
end;
{ @end $5DB24C }

{ @routine $5DB274 TXRenderTree_SetHDRType }
procedure TXRenderTree.SetHDRType(Value: TXHDRType);
begin
  if Value <> FHDRType then
  begin
    if FHDRType = htNone then
      FHDRTypeChanged := False
    else
      FHDRTypeChanged := True;
    FHDRType := Value;
  end;
end;
{ @end $5DB274 }

{ @routine $5DB29C TXRenderTree_GetFOWEnable }
function TXRenderTree.GetFOWEnable: Boolean;
begin
  Result := (FOWRender <> nil) and FOWRender.Visible;
end;
{ @end $5DB29C }

{ @routine $5DB2A8 TXRenderTree_SetFOWEnable }
procedure TXRenderTree.SetFOWEnable(Val: Boolean);
begin
  if (FOWRender <> nil) and (FOWRender.Visible <> Val) then
  begin
    FOWRender.Visible := Val;
    if Terrain <> nil then
      FOWRender.Size(Terrain.Width, Terrain.Height);
  end;
end;
{ @end $5DB2A8 }

{ @routine $5DB2DC TXRenderTree_Create }
constructor TXRenderTree.Create(AOwner: TComponent; Render: TXRender);
begin
  inherited Create(AOwner);
  FViewFrustum := TXViewFrustum.Create;
  FRender := Render;
  CreateRenderTree;
  FRenderEnabled := True;
  FProgressEnabled := True;
  FProgressPaused := False;
  FShadowEnabled := True;
  FPHDR := TXPHDR.Create;
  FRenderGUI := True;
  FHDRType := htPseudoHDR;
  FDOFEnable := True;
  FSSAOEnable := False;
  FFXAAEnable := False;
  FHDRInitialized := False;
  FHDRTypeChanged := False;
end;
{ @end $5DB2DC }

{ @routine $5DB398 TXRenderTree_Destroy }
destructor TXRenderTree.Destroy;
begin
  if FPHDR <> nil then
  begin
    FPHDR.Destroy;
    FPHDR := nil;
  end;
  if (FRender <> nil) and (FRender.Scene <> nil) then
    FRender.Scene.BeginLock;
  DestroyRenderTree;
  if FViewFrustum <> nil then
  begin
    FViewFrustum.Destroy;
    FViewFrustum := nil;
  end;
  if (FRender <> nil) and (FRender.Scene <> nil) then
    FRender.Scene.EndLock;
  inherited Destroy;
end;
{ @end $5DB398 }

{ @routine $5DB3FC TXRenderTree_DoRenderQuadSSAO }
procedure TXRenderTree.DoRenderQuadSSAO(var RCI: TRenderContextInfo);
var
  Left, Top, Right, Bottom: Single;
  ScreenScale: Single;
  DepthTest, DepthWrite: Boolean;
begin
  if RCI.IgnoreMaterials or (RCI.ViewportSize.cx <= 0) or (RCI.ViewportSize.cy <= 0) or
     (Scene = nil) or (Scene.CurrentBuffer = nil) then Exit;
  DepthTest := stDepthTest in RCI.States.EnabledStates;
  DepthWrite := RCI.States.DepthWriteMask;
  RCI.States.Enable(stDepthTest);
  RCI.States.SetDepthWriteMask(True);
  glColorMask(False, False, False, False);
  glMatrixMode(GLModelView);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
  if RCI.PixelsPerInch = 96 then
    ScreenScale := 1
  else
    ScreenScale := RCI.PixelsPerInch / 96;
  glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
  glTranslatef(ScreenScale * 0.0 - RCI.ViewportSize.cx * 0.5,
    RCI.ViewportSize.cy * 0.5 - (Scene.CurrentBuffer.Height - 1) * ScreenScale, 0);
  glMatrixMode(GLProjection);
  glPushMatrix;
  glLoadIdentity;
  Left := -0.5125 * ScreenScale;
  Right := 1.025 * ScreenScale + Left;
  Top := 0.5125 * ScreenScale;
  Bottom := Top - 1.025 * ScreenScale;
  glBegin(GLQuads);
  glVertex2f(Left, Bottom);
  glVertex2f(Right, Bottom);
  glVertex2f(Right, Top);
  glVertex2f(Left, Top);
  glEnd;
  glPopMatrix;
  glMatrixMode(GLModelView);
  glPopMatrix;
  RCI.States.SetDepthWriteMask(DepthWrite);
  RCI.States.SetGLState(stDepthTest, DepthTest);
  glColorMask(True, True, True, True);
end;
{ @end $5DB3FC }

{ @routine $5DB610 TXRenderTree_DoRender }
procedure TXRenderTree.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
{$IFDEF FPC}
var
  ShadowLight, MainLight: TOSWLightSource;
  LightPos, TargetPos: TVector;
  {$IFNDEF LINUX}
  FastGfxMode, UiStartIdx, ChildIdx: Integer;
  WorldLodBias: Single;
  SkipPostFX, SkipDecorFX: Boolean;
  {$ENDIF}
  {$IFDEF CPUX86_64}{$IFNDEF LINUX}
  TrackPerf: Boolean;
  FrameT0, FrameT1, StageT0, StageT1: Int64;
  QuadCullTicks, PostTicks, FowTicks, UiTicks, HudTicks, GuiTicks, CullTicks, MainTicks: Int64;
  CullMs, ShadowMs, MainMs, TerrainMs, PostMs, FowMs, UiMs, HudMs, GuiMs, TotalMs: Single;
  {$ENDIF}{$ENDIF}
{$ENDIF}
begin
  PerfViewRender.BeginPerformance;
  {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
  TrackPerf := (RCI.States.DrawState = 0) and (RCI.DrawState <> dsPrinting) and (not RCI.IgnoreMaterials);
  QuadCullTicks := 0;
  PostTicks := 0;
  FowTicks := 0;
  UiTicks := 0;
  HudTicks := 0;
  GuiTicks := 0;
  if TrackPerf then
  begin
    EnsureQpcFreq;
    QueryPerformanceCounter(FrameT0);
    gPerfShadowTicks := 0;
    gPerfTerrainTicks := 0;
    gPerfMainTicks := 0;
    gPerfCullTicks := 0;
    gPerfWaterTicks := 0;
  end;
  {$ENDIF}{$ENDIF}{$ENDIF}
  vMeshesRenderCount := 0;
  vMeshesTriangleCount := 0;
  vBindTextureCount := 0;
  vImposterRenderCount := 0;
  vImposterUniqCount := 0;
  vMeshPoolCount := 0;
  vMeshPoolTotalCount := 0;
  vMeshPoolRenderCount := 0;
  vMatPoolCount := 0;
  vMatPoolTotalCount := 0;
  vMatPoolRenderCount := 0;
  vSkinnedMeshesCount := 0;
  vSkinnedMeshesLerpCount := 0;
  vBonesCount := 0;
  vGPUSkinnedMeshesCount := 0;
  vGPUSkinnedMeshesLerpCount := 0;
  vGPUBonesCount := 0;
  vBordersTriangleCount := 0;
  vBordersMeshCount := 0;
  vWaterQuadsRenderCount := 0;
  vSkinnedMeshesBlendCount := 0;
  vSkinnedMeshesLerpBlendCount := 0;
  vTransformMeshesBlendCount := 0;
  vTransformMeshesLerpBlendCount := 0;
  if FRenderEnabled then
  begin
    {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
    if TrackPerf then QueryPerformanceCounter(StageT0);
    {$ENDIF}{$ENDIF}{$ENDIF}
    CalculateQuadrangle(RCI);
    {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
    if TrackPerf then
    begin
      QueryPerformanceCounter(StageT1);
      QuadCullTicks := StageT1 - StageT0;
    end;
    {$ENDIF}{$ENDIF}{$ENDIF}
    if RCI.ViewportSize.cx <> FProgressBar.FWidth then
      FProgressBar.FWidth := RCI.ViewportSize.cx;
    if RCI.ViewportSize.cy <> FProgressBar.FHeight then
      FProgressBar.FHeight := RCI.ViewportSize.cy;
    if FProgressBar.FVisible and
      FProgressBar.FFullScreen then
      FProgressBar.DoRender(RCI, RenderSelf, RenderChildren)
    else
    begin
      FOverlayRoot.SetVisible(False);
      FTerrain.FHeightField.CoverManager.TwoSideLightBlend := FEnvironment.FProgressTime;
      if FShadowEnabled then
      begin
        {$IFDEF FPC}
        ShadowLight := FEnvironment.LightSourceManager.GetShadowLight;
        MainLight := FEnvironment.LightSourceManager.GetMainLight;
        if (ShadowLight <> nil) and
           (MainLight <> nil) and
           (FCameras <> nil) and (FCameras.FCamera <> nil) and
           (FCameras.FCamera.TargetObject <> nil) then
        begin
          FShadowMap.FLightDiffuse.SetColorVector(FEnvironment.ColorTableInterface.GetShadowBlendingDiffuse);
          LightPos := ShadowLight.GetAbsolutePosition;
          TargetPos := FCameras.FCamera.TargetObject.GetAbsolutePosition;
          FShadowMap.FLightPosition.FCoords[0] := LightPos[0] + TargetPos[0];
          FShadowMap.FLightPosition.FCoords[1] := LightPos[1] + TargetPos[1];
          FShadowMap.FLightPosition.FCoords[2] := LightPos[2] + TargetPos[2];
          FShadowMap.FLightTarget.AsVector := TargetPos;
          FShadowMap.FLightUp.AsVector := ShadowLight.GetAbsoluteUp;
          FShadowMap.SetFrustumMaxWidth(FCameras.FMapWidth);
          FShadowMap.SetFrustumMaxHeight(FCameras.FMapHeight);
          FShadowMap.SetFrustumZOffset(0);
          FShadowMap.FEnabled := MainLight.Shining;
          FShadowMap.FHeightFactor := FEnvironment.ColorTableInterface.GetSpaceHeightScale;
        end
        else
          FShadowMap.FEnabled := False;
        {$ELSE}
        if (FEnvironment.LightSourceManager.GetShadowLight <> nil) and
           (FEnvironment.LightSourceManager.GetMainLight <> nil) and
           (FCameras <> nil) and (FCameras.FCamera <> nil) and
           (FCameras.FCamera.TargetObject <> nil) then
        begin
          FShadowMap.FLightDiffuse.SetColorVector(FEnvironment.ColorTableInterface.GetShadowBlendingDiffuse);
          FShadowMap.FLightPosition.FCoords[0] :=
            FEnvironment.LightSourceManager.GetShadowLight.GetAbsolutePosition[0] +
            FCameras.FCamera.TargetObject.GetAbsolutePosition[0];
          FShadowMap.FLightPosition.FCoords[1] :=
            FEnvironment.LightSourceManager.GetShadowLight.GetAbsolutePosition[1] +
            FCameras.FCamera.TargetObject.GetAbsolutePosition[1];
          FShadowMap.FLightPosition.FCoords[2] :=
            FEnvironment.LightSourceManager.GetShadowLight.GetAbsolutePosition[2] +
            FCameras.FCamera.TargetObject.GetAbsolutePosition[2];
          FShadowMap.FLightTarget.AsVector := FCameras.FCamera.TargetObject.GetAbsolutePosition;
          FShadowMap.FLightUp.AsVector := FEnvironment.LightSourceManager.GetShadowLight.GetAbsoluteUp;
          FShadowMap.SetFrustumMaxWidth(FCameras.FMapWidth);
          FShadowMap.SetFrustumMaxHeight(FCameras.FMapHeight);
          FShadowMap.SetFrustumZOffset(0);
          FShadowMap.FEnabled := FEnvironment.LightSourceManager.GetMainLight.Shining;
          FShadowMap.FHeightFactor := FEnvironment.ColorTableInterface.GetSpaceHeightScale;
        end
        else
          FShadowMap.FEnabled := False;
        {$ENDIF}
      end
      else
        FShadowMap.FEnabled := False;
      FGui.FRenderDisabled := True;
      {$IFDEF FPC}{$IFNDEF LINUX}
      FastGfxMode := 0;
      WorldLodBias := 0.0;
      SkipPostFX := False;
      SkipDecorFX := False;
      if (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0) then
      begin
        FastGfxMode := GetPortSettings^.FastGraphicsMode;
        { Preserve PHDR tone-mapping/gamma/contrast on ALL modes so lighting stays accurate,
          and leave texture resolution to the vanilla Texture Quality option (WorldLodBias = 0).
          Mode 1 (Medium): faster shadows & skip water reflections;
          Mode 2 (Low): also skip heavy SSAO/DOF and decorative secondary effects/particles. }
        if FastGfxMode >= 2 then
          SkipDecorFX := True;
      end;
      {$ENDIF}{$ENDIF}
      if {$IFDEF FPC}{$IFNDEF LINUX}(not SkipPostFX) and {$ENDIF}{$ENDIF}FHDRInitialized and (PHDR <> nil) then
        case FHDRType of
          htPseudoHDR:
            begin
              {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
              if TrackPerf then QueryPerformanceCounter(StageT0);
              {$ENDIF}{$ENDIF}{$ENDIF}
              {$IFDEF FPC}{$IFNDEF LINUX}
              if PHDR.GetDOFEnabled <> (FDOFEnable and (FastGfxMode < 2)) then
                PHDR.SetDOFEnabled(FDOFEnable and (FastGfxMode < 2));
              if PHDR.GetSSAOEnabled <> (FSSAOEnable and (FastGfxMode < 2)) then
                PHDR.SetSSAOEnabled(FSSAOEnable and (FastGfxMode < 2));
              {$ELSE}
              if PHDR.GetDOFEnabled <> FDOFEnable then
                PHDR.SetDOFEnabled(FDOFEnable);
              if PHDR.GetSSAOEnabled <> FSSAOEnable then
                PHDR.SetSSAOEnabled(FSSAOEnable);
              {$ENDIF}{$ELSE}
              if PHDR.GetDOFEnabled <> FDOFEnable then
                PHDR.SetDOFEnabled(FDOFEnable);
              if PHDR.GetSSAOEnabled <> FSSAOEnable then
                PHDR.SetSSAOEnabled(FSSAOEnable);
              {$ENDIF}
              if PHDR.GetFXAAEnabled <> FFXAAEnable then
                PHDR.SetFXAAEnabled(FFXAAEnable);
              if FDOFEnable and (FCameras <> nil) and (FCameras.FCamera <> nil) and
                 FCameras.FCamera.FDynamicDOF and (PHDR.Presets <> nil) then
                PHDR.Presets.UpdateDepthOfField(FCameras.FCamera.FLengthDOF, FCameras.FCamera.FNearDOF,
                  FCameras.FCamera.FFarDOF);
              if FHDRTypeChanged then
                FHDRTypeChanged := False;
              PHDR.DoApply(RCI, Self);
              {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
              if TrackPerf then
              begin
                QueryPerformanceCounter(StageT1);
                PostTicks := PostTicks + (StageT1 - StageT0);
              end;
              {$ENDIF}{$ENDIF}{$ENDIF}
            end;
          htNone:
            if FHDRTypeChanged then
            begin
              PHDR.DestroyHandles;
              FHDRTypeChanged := False;
            end;
        end;
      if (FShadowMap <> nil) and (FShadowMap.LightShader <> nil) then
      begin
        if {$IFDEF FPC}{$IFNDEF LINUX}(not SkipPostFX) and {$ENDIF}{$ENDIF}(PHDR <> nil) then
          FShadowMap.LightShader.SetPostProcess((FHDRType = htPseudoHDR) and PHDR.GetEnabled,
            PHDR.GetDOFEnabled, PHDR.ContrastEnabled, PHDR.GammaEnabled,
            PHDR.GetSSAOEnabled, PHDR.GetFXAAEnabled)
        else
          FShadowMap.LightShader.SetPostProcess(False, False, False, False, False, False);
      end;
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      if WorldLodBias > 0.0 then
      begin
        UiStartIdx := GetCount;
        if FMiniMap <> nil then
        begin
          ChildIdx := IndexOfChild(FMiniMap);
          if (ChildIdx >= 0) and (ChildIdx < UiStartIdx) then
            UiStartIdx := ChildIdx;
        end;
        if FCursorLayer <> nil then
        begin
          ChildIdx := IndexOfChild(FCursorLayer);
          if (ChildIdx >= 0) and (ChildIdx < UiStartIdx) then
            UiStartIdx := ChildIdx;
        end;
        SetWorldTextureLodBias(WorldLodBias);
        try
          if UiStartIdx > 0 then
            Self.RenderChildren(0, UiStartIdx - 1, RCI);
          {$IFDEF CPUX86_64}
          if (vWaterQuadsRenderCount = 0) and (FTerrain <> nil) and
             (FTerrain.WaterManager <> nil) and (FTerrain.WaterManager.Shader <> nil) then
            FTerrain.WaterManager.Shader.ReflectionActive := False;
          {$ENDIF}
          if (not SkipDecorFX) and (FEnvironment.ParticleCubeManager <> nil) then
            FEnvironment.ParticleCubeManager.DoRender(RCI, RenderSelf, False);
          if not SkipDecorFX then
            FEnvironment.DoRenderSec(RCI);
        finally
          { Strictly restore GL_TEXTURE_LOD_BIAS = 0.0 before minimap/cursor/GUI/HUD }
          SetWorldTextureLodBias(0.0);
        end;
        if UiStartIdx < GetCount then
          Self.RenderChildren(UiStartIdx, GetCount - 1, RCI);
      end
      else
      begin
        Self.RenderChildren(0, GetCount - 1, RCI);
        {$IFDEF CPUX86_64}
        if (vWaterQuadsRenderCount = 0) and (FTerrain <> nil) and
           (FTerrain.WaterManager <> nil) and (FTerrain.WaterManager.Shader <> nil) then
          FTerrain.WaterManager.Shader.ReflectionActive := False;
        if TrackPerf then QueryPerformanceCounter(StageT0);
        {$ENDIF}
        if (not SkipPostFX) and (GLVendor = dglNVIDIA) and (FHDRType = htPseudoHDR) and (PHDR <> nil) and
           PHDR.GetEnabled and PHDR.GetSSAOEnabled then
          DoRenderQuadSSAO(RCI);
        {$IFDEF CPUX86_64}
        if TrackPerf then
        begin
          QueryPerformanceCounter(StageT1);
          PostTicks := PostTicks + (StageT1 - StageT0);
        end;
        {$ENDIF}
        if (not SkipDecorFX) and (FEnvironment.ParticleCubeManager <> nil) then
          FEnvironment.ParticleCubeManager.DoRender(RCI, RenderSelf, False);
        if not SkipDecorFX then
          FEnvironment.DoRenderSec(RCI);
      end;
      {$ELSE}
      Self.RenderChildren(0, GetCount - 1, RCI);
      if (GLVendor = dglNVIDIA) and (FHDRType = htPseudoHDR) and (PHDR <> nil) and
         PHDR.GetEnabled and PHDR.GetSSAOEnabled then
        DoRenderQuadSSAO(RCI);
      if FEnvironment.ParticleCubeManager <> nil then
        FEnvironment.ParticleCubeManager.DoRender(RCI, RenderSelf, False);
      FEnvironment.DoRenderSec(RCI);
      {$ENDIF}
      {$ELSE}
      Self.RenderChildren(0, GetCount - 1, RCI);
      if (GLVendor = dglNVIDIA) and (FHDRType = htPseudoHDR) and (PHDR <> nil) and
         PHDR.GetEnabled and PHDR.GetSSAOEnabled then
        DoRenderQuadSSAO(RCI);
      if FEnvironment.ParticleCubeManager <> nil then
        FEnvironment.ParticleCubeManager.DoRender(RCI, RenderSelf, False);
      FEnvironment.DoRenderSec(RCI);
      {$ENDIF}
      if FHDRInitialized then
      begin
        if {$IFDEF FPC}{$IFNDEF LINUX}(not SkipPostFX) and {$ENDIF}{$ENDIF}(PHDR <> nil) then
          case FHDRType of
            htPseudoHDR:
              begin
                {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
                if TrackPerf then QueryPerformanceCounter(StageT0);
                {$ENDIF}{$ENDIF}{$ENDIF}
                if (PHDR.Presets <> nil) and (FCameras <> nil) and (FCameras.FCamera <> nil) then
                  PHDR.Presets.UpdateShaders(FEnvironment.FProgressTime, not FCameras.FCamera.FDynamicDOF);
                PHDR.DoUnApply(RCI);
                PHDR.DoHDRImage(RCI);
                PHDR.DoRenderFinalImageAdditive(RCI);
                {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
                if TrackPerf then
                begin
                  QueryPerformanceCounter(StageT1);
                  PostTicks := PostTicks + (StageT1 - StageT0);
                end;
                {$ENDIF}{$ENDIF}{$ENDIF}
              end;
          end;
      end
      else
        FHDRInitialized := True;
      {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
      if TrackPerf then QueryPerformanceCounter(StageT0);
      {$ENDIF}{$ENDIF}{$ENDIF}
      FOverlayRoot.SetVisible(True);
      FOverlayRoot.DoRender(RCI, False, True);
      {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
      if TrackPerf then
      begin
        QueryPerformanceCounter(StageT1);
        FowTicks := StageT1 - StageT0;
        StageT0 := StageT1;
      end;
      {$ENDIF}{$ENDIF}{$ENDIF}
      FGui.FRenderDisabled := False;
      if FRenderGUI and FGui.FVisible then
      begin
        FGui.DoRender(RCI, True, True);
        if FSelectionBrush.FVisible then
          FSelectionBrush.DoRenderBrush(RCI);
      end;
      {$IFDEF FPC}{$IFNDEF LINUX}
      {$IFDEF CPUX86_64}
      if TrackPerf then
      begin
        QueryPerformanceCounter(StageT1);
        UiTicks := StageT1 - StageT0;
        StageT0 := StageT1;
      end;
      {$ENDIF}
      if (not RCI.IgnoreMaterials) and (RCI.ViewportSize.cx > 64) and (RCI.ViewportSize.cy > 64) then
      begin
        GetReplayLiveOverlay.Render(RCI.ViewportSize.cx, RCI.ViewportSize.cy);
        RenderNativeSettingsPanel(RCI.ViewportSize.cx, RCI.ViewportSize.cy);
      end;
      {$IFDEF CPUX86_64}
      if TrackPerf then
      begin
        QueryPerformanceCounter(StageT1);
        HudTicks := StageT1 - StageT0;
        GuiTicks := FowTicks + UiTicks + HudTicks;
      end;
      {$ENDIF}
      {$ENDIF}{$ENDIF}
    end;
  end;
  {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
  if TrackPerf then
  begin
    QueryPerformanceCounter(FrameT1);
    TotalMs := (FrameT1 - FrameT0) * gQpcInvFreqMs;
    CullTicks := gPerfCullTicks + QuadCullTicks;
    MainTicks := gPerfMainTicks - gPerfCullTicks - gPerfWaterTicks;
    if MainTicks < 0 then MainTicks := 0;
    CullMs := CullTicks * gQpcInvFreqMs;
    ShadowMs := gPerfShadowTicks * gQpcInvFreqMs;
    MainMs := MainTicks * gQpcInvFreqMs;
    TerrainMs := gPerfTerrainTicks * gQpcInvFreqMs;
    PostMs := (PostTicks + gPerfWaterTicks) * gQpcInvFreqMs;
    FowMs := FowTicks * gQpcInvFreqMs;
    UiMs := UiTicks * gQpcInvFreqMs;
    HudMs := HudTicks * gQpcInvFreqMs;
    GuiMs := GuiTicks * gQpcInvFreqMs;
    gFrameStageTimings.DrawCalls := vMeshesRenderCount;
    gFrameStageTimings.Triangles := vMeshesTriangleCount;
    gFrameStageTimings.TexBinds := vBindTextureCount;
    if gFrameStageTimings.TotalMs <= 0.0 then
    begin
      gFrameStageTimings.CullMs := CullMs;
      gFrameStageTimings.ShadowMs := ShadowMs;
      gFrameStageTimings.MainMs := MainMs;
      gFrameStageTimings.TerrainMs := TerrainMs;
      gFrameStageTimings.PostMs := PostMs;
      gFrameStageTimings.FowMs := FowMs;
      gFrameStageTimings.UiMs := UiMs;
      gFrameStageTimings.HudMs := HudMs;
      gFrameStageTimings.GuiMs := GuiMs;
      gFrameStageTimings.TotalMs := TotalMs;
    end
    else
    begin
      gFrameStageTimings.CullMs := gFrameStageTimings.CullMs * 0.85 + CullMs * 0.15;
      gFrameStageTimings.ShadowMs := gFrameStageTimings.ShadowMs * 0.85 + ShadowMs * 0.15;
      gFrameStageTimings.MainMs := gFrameStageTimings.MainMs * 0.85 + MainMs * 0.15;
      gFrameStageTimings.TerrainMs := gFrameStageTimings.TerrainMs * 0.85 + TerrainMs * 0.15;
      gFrameStageTimings.PostMs := gFrameStageTimings.PostMs * 0.85 + PostMs * 0.15;
      gFrameStageTimings.FowMs := gFrameStageTimings.FowMs * 0.85 + FowMs * 0.15;
      gFrameStageTimings.UiMs := gFrameStageTimings.UiMs * 0.85 + UiMs * 0.15;
      gFrameStageTimings.HudMs := gFrameStageTimings.HudMs * 0.85 + HudMs * 0.15;
      gFrameStageTimings.GuiMs := gFrameStageTimings.GuiMs * 0.85 + GuiMs * 0.15;
      gFrameStageTimings.TotalMs := gFrameStageTimings.TotalMs * 0.85 + TotalMs * 0.15;
    end;
  end;
  {$ENDIF}{$ENDIF}{$ENDIF}
  PerfViewRender.EndPerformance;
end;
{ @end $5DB610 }

{ @routine $5DBCB4 TXRenderTree_DoProgress }
procedure TXRenderTree.DoProgress(const Times: TProgressTimes);
begin
  Scene.BeginUpdate;
  PerfViewProgress.BeginPerformance;
  if FProgressEnabled then
  begin
    if FProgressPaused then
    begin
      FCameraRoot.DoProgress(Times);
      FSelectionBrush.DoProgress(Times);
      FGui.DoProgress(Times);
      FProgressBar.DoProgress(Times);
      FArrowBrush.DoProgress(Times);
      FStretchBrush.DoProgress(Times);
      PerfView.DoProgress(Times);
      PerfViewRender.DoProgress(Times);
      PerfViewProgress.DoProgress(Times);
      FFogOfWar.DoProgress(Times);
      FMiniMap.FCamera.DoProgress(Times);
      FCursorLayer.DoProgress(Times);
    end
    else
    begin
      inherited DoProgress(Times);
      FEnvironment.ParticleCubeManager.DoProgress(Times);
    end;
  end;
  PerfViewProgress.EndPerformance;
  Scene.EndUpdate;
end;
{ @end $5DBCB4 }

procedure TXRenderTree.RecreateRenderTree;
begin
  DestroyRenderTree;
  CreateRenderTree;
end;

{ @routine $5DBDC0 TXRenderTree_ResetRenderTree }
procedure TXRenderTree.ResetRenderTree;
begin
  {$IFDEF FPC}
  InvalidateQuadCache(Self);
  {$ENDIF}
  FTerrain.ResetTerrain;
  FSpacePartition.ResetSpacePartition;
  FCameras.ResetCameraList;
  FSelectionBrush.SetVisible(False);
  FGui.DeleteChildren;
  FProgressBar.DeleteChildren;
  FSoundVolumes.ClearSoundVolume;
end;
{ @end $5DBDC0 }

{ @routine $5DC27C TXRenderTree_CalculateQuadrangle }
procedure TXRenderTree.CalculateQuadrangle(var RCI: TRenderContextInfo);
var
  LowerHeight, UpperHeight: Single;
  GroundQuad, VisibleQuad: TQuad;
  MinimumHeight, MaximumHeight, Height, CornerMinimum, CornerMaximum: Single;
  Projection, ModelView: TMatrix;
  {$IFDEF FPC}
  CurProj: TMatrix;
  FarQuad: TQuad;
  CacheKey: TQuadCacheKey;
  CanCache: Boolean;
  {$ENDIF}

  // @nested $5DBE14 CalcFrustum
  procedure CalcFrustum; // @addr $5DBE14
  var
    I: Integer;
  begin
    FViewFrustum.CalculateFrustum(Projection, ModelView);
    CornerMinimum := 3.4e38;
    CornerMaximum := -3.4e38;
    for I := 0 to 1 do
    begin
      if CornerMinimum > FViewFrustum.Corners[I + 4][1] then
        CornerMinimum := FViewFrustum.Corners[I + 4][1];
      if CornerMinimum > FViewFrustum.Corners[I][1] then
        CornerMinimum := FViewFrustum.Corners[I][1];
      if CornerMaximum < FViewFrustum.Corners[I + 4][1] then
        CornerMaximum := FViewFrustum.Corners[I + 4][1];
      if CornerMaximum < FViewFrustum.Corners[I][1] then
        CornerMaximum := FViewFrustum.Corners[I][1];
    end;
    LowerHeight := FViewFrustum.GetTopHeight;
    UpperHeight := LowerHeight;
    MinimumHeight := 0;
    MaximumHeight := 0;
    for I := 0 to 1 do
    begin
      Height := FViewFrustum.Corners[I + 4][1];
      if (Height <> LowerHeight) and (Height <> CornerMinimum) and (Height <> CornerMaximum) then
        UpperHeight := Height;
      Height := FViewFrustum.Corners[I][1];
      if (Height <> LowerHeight) and (Height <> CornerMinimum) and (Height <> CornerMaximum) then
        UpperHeight := Height;
    end;
    FViewFrustum.BuildSpaceViewQuadrangle(GroundQuad, UpperHeight - 0.01, LowerHeight - 0.01);
    FTerrain.GetMinMaxHeightInQuad(MinimumHeight, MaximumHeight, GroundQuad);
    MaximumHeight := MaximumHeight + FSpacePartition.FVisibilityHeightMargin;
    if MinimumHeight < CornerMinimum then
      MinimumHeight := 0.01 + CornerMinimum;
    if IsInRangeF(LowerHeight, MinimumHeight, MaximumHeight) and
      IsInRange(UpperHeight, MinimumHeight, MaximumHeight) then
      FViewFrustum.BuildSpaceViewQuadrangle(VisibleQuad, MinimumHeight, LowerHeight - 0.01,
        0.01 + UpperHeight, MaximumHeight)
    else if IsInRangeF(LowerHeight, MinimumHeight, MaximumHeight) and
      not IsInRange(UpperHeight, MinimumHeight, MaximumHeight) then
      FViewFrustum.BuildSpaceViewQuadrangle(VisibleQuad, MinimumHeight, LowerHeight - 0.01,
        MaximumHeight)
    else if not IsInRangeF(LowerHeight, MinimumHeight, MaximumHeight) and
      IsInRange(UpperHeight, MinimumHeight, MaximumHeight) then
      FViewFrustum.BuildSpaceViewQuadrangle(VisibleQuad, MinimumHeight, UpperHeight - 0.01,
        MaximumHeight)
    else
      FViewFrustum.BuildSpaceViewQuadrangle(VisibleQuad, MinimumHeight, MaximumHeight);
  end;

begin
  if (FHorizon = nil) or (FTerrain = nil) or (FTerrain.FHeightField = nil) or
     (FSpacePartition = nil) or (FViewFrustum = nil) then Exit;
  MinimumHeight := 0;
  MaximumHeight := 0;
  FillChar(VisibleQuad, SizeOf(VisibleQuad), 0);
  {$IFDEF FPC}
  glGetFloatv(GLProjectionMatrix, @CurProj);
  glGetFloatv(GLModelViewMatrix, @ModelView);
  {$IFDEF CPUX86_64}
  gShadowCamProj := CurProj;
  gShadowCamModelView := ModelView;
  gShadowCamProjValid := (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0);
  {$ENDIF}
  CanCache := (not FTerrain.FHeightField.ChangedFlag) and
    (FSpacePartition.FVisibilityCulling = sprmVisibilityCulling);
  if CanCache then
  begin
    FillChar(CacheKey, SizeOf(CacheKey), 0);
    CacheKey.Tree := Self;
    CacheKey.TerrainData := Pointer(FTerrain.TerrainData);
    CacheKey.Projection := CurProj;
    CacheKey.ModelView := ModelView;
    CacheKey.ViewportW := RCI.ViewportSize.cx;
    CacheKey.ViewportH := RCI.ViewportSize.cy;
    CacheKey.HDepthOfView := FHorizon.GetHDepthOfView;
    CacheKey.VisibilityHeightMargin := FSpacePartition.FVisibilityHeightMargin;
    CacheKey.VisibilityCulling := FSpacePartition.FVisibilityCulling;
    if gQuadCacheValid and (CompareByte(CacheKey, gQuadCacheKey, SizeOf(CacheKey)) = 0) then
    begin
      FTerrain.FHeightField.ClipQuad := gQuadCacheFarQuad;
      FSpacePartition.FFarQuad := gQuadCacheFarQuad;
      FHorizon.FFarQuad := gQuadCacheFarQuad;
      FHorizon.FVisibleQuad := gQuadCacheVisQuad;
      FMiniMap.FVisibleQuad := gQuadCacheVisQuad;
      FSpacePartition.FVisibleQuad := gQuadCacheVisQuad;
      FTerrain.FHeightField.VisibleQuad := gQuadCacheVisQuad;
      FShadowMap.FMinHeight := gQuadCacheMinHeight;
      FShadowMap.FMaxHeight := gQuadCacheMaxHeight;
      FFogOfWar.FVisibleQuad := gQuadCacheVisQuad;
      Exit;
    end;
  end;
  if FSpacePartition.FVisibilityCulling = sprmVisibilityCulling then
  begin
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadIdentity;
    FHorizon.ApplyProjectionMatrix(RCI);
    glGetFloatv(GLProjectionMatrix, @Projection);
    CalcFrustum;
    FarQuad := VisibleQuad;
    FTerrain.FHeightField.ClipQuad := FarQuad;
    FSpacePartition.FFarQuad := FarQuad;
    FHorizon.FFarQuad := FarQuad;
    glPopMatrix;
    glMatrixMode(GLModelView);
    Projection := CurProj;
    CalcFrustum;
    FHorizon.FVisibleQuad := VisibleQuad;
    FMiniMap.FVisibleQuad := VisibleQuad;
    FSpacePartition.FVisibleQuad := VisibleQuad;
    FTerrain.FHeightField.VisibleQuad := VisibleQuad;
    FShadowMap.FMinHeight := MinimumHeight;
    FShadowMap.FMaxHeight := MaximumHeight;
    FFogOfWar.FVisibleQuad := VisibleQuad;
    if CanCache then
    begin
      gQuadCacheKey := CacheKey;
      gQuadCacheFarQuad := FarQuad;
      gQuadCacheVisQuad := VisibleQuad;
      gQuadCacheMinHeight := MinimumHeight;
      gQuadCacheMaxHeight := MaximumHeight;
      gQuadCacheValid := True;
    end;
  end
  else
  begin
    Projection := CurProj;
    CalcFrustum;
    FShadowMap.FMinHeight := MinimumHeight;
    FShadowMap.FMaxHeight := MaximumHeight;
    FFogOfWar.FVisibleQuad := VisibleQuad;
    VisibleQuad[0][0] := -(FHorizon.GetHWidth * 0.5);
    VisibleQuad[0][1] := 0;
    VisibleQuad[0][2] := -(FHorizon.GetHHeight * 0.5);
    VisibleQuad[1][0] := FHorizon.GetHWidth * 0.5;
    VisibleQuad[1][1] := 0;
    VisibleQuad[1][2] := -(FHorizon.GetHHeight * 0.5);
    VisibleQuad[2][0] := FHorizon.GetHWidth * 0.5;
    VisibleQuad[2][1] := 0;
    VisibleQuad[2][2] := FHorizon.GetHHeight * 0.5;
    VisibleQuad[3][0] := -(FHorizon.GetHWidth * 0.5);
    VisibleQuad[3][1] := 0;
    VisibleQuad[3][2] := FHorizon.GetHHeight * 0.5;
    FTerrain.FHeightField.ClipQuad := VisibleQuad;
    FSpacePartition.FFarQuad := VisibleQuad;
    FHorizon.FFarQuad := VisibleQuad;
    FHorizon.FVisibleQuad := VisibleQuad;
    FMiniMap.FVisibleQuad := VisibleQuad;
    FSpacePartition.FVisibleQuad := VisibleQuad;
    FTerrain.FHeightField.VisibleQuad := VisibleQuad;
  end;
  {$ELSE}
  glMatrixMode(GLProjection);
  glPushMatrix;
  glLoadIdentity;
  FHorizon.ApplyProjectionMatrix(RCI);
  glGetFloatv(GLProjectionMatrix, @Projection);
  glGetFloatv(GLModelViewMatrix, @ModelView);
  CalcFrustum;
  FTerrain.FHeightField.ClipQuad := VisibleQuad;
  FSpacePartition.FFarQuad := VisibleQuad;
  FHorizon.FFarQuad := VisibleQuad;
  glPopMatrix;
  glMatrixMode(GLModelView);
  glGetFloatv(GLProjectionMatrix, @Projection);
  CalcFrustum;
  FHorizon.FVisibleQuad := VisibleQuad;
  FMiniMap.FVisibleQuad := VisibleQuad;
  FSpacePartition.FVisibleQuad := VisibleQuad;
  FTerrain.FHeightField.VisibleQuad := VisibleQuad;
  FShadowMap.FMinHeight := MinimumHeight;
  FShadowMap.FMaxHeight := MaximumHeight;
  FFogOfWar.FVisibleQuad := VisibleQuad;
  if FSpacePartition.FVisibilityCulling <> sprmVisibilityCulling then
  begin
    VisibleQuad[0][0] := -(FHorizon.GetHWidth * 0.5);
    VisibleQuad[0][1] := 0;
    VisibleQuad[0][2] := -(FHorizon.GetHHeight * 0.5);
    VisibleQuad[1][0] := FHorizon.GetHWidth * 0.5;
    VisibleQuad[1][1] := 0;
    VisibleQuad[1][2] := -(FHorizon.GetHHeight * 0.5);
    VisibleQuad[2][0] := FHorizon.GetHWidth * 0.5;
    VisibleQuad[2][1] := 0;
    VisibleQuad[2][2] := FHorizon.GetHHeight * 0.5;
    VisibleQuad[3][0] := -(FHorizon.GetHWidth * 0.5);
    VisibleQuad[3][1] := 0;
    VisibleQuad[3][2] := FHorizon.GetHHeight * 0.5;
    FTerrain.FHeightField.ClipQuad := VisibleQuad;
    FSpacePartition.FFarQuad := VisibleQuad;
    FHorizon.FFarQuad := VisibleQuad;
    FHorizon.FVisibleQuad := VisibleQuad;
    FMiniMap.FVisibleQuad := VisibleQuad;
    FSpacePartition.FVisibleQuad := VisibleQuad;
    FTerrain.FHeightField.VisibleQuad := VisibleQuad;
  end;
  {$ENDIF}
end;
{ @end $5DC27C }

procedure TXRenderTree.ClearCliffCollection;
begin
  FSceneCliffCollection.DeleteChildren;
end;

procedure TXRenderTree.ClearObjectCollection;
begin
  FSceneObjectCollection.DeleteChildren;
end;

{ @routine $5DC58C TXRenderTree_SetShadowEnable }
procedure TXRenderTree.SetShadowEnable(Enabled: Boolean);
begin
  FShadowEnabled := Enabled;
  if (not Enabled) and (FShadowMap <> nil) then
    FShadowMap.FEnabled := False;
end;
{ @end $5DC58C }

{ @routine $5DC5A4 TXRenderTree_CreatePerfViewLan }
procedure TXRenderTree.CreatePerfViewLan;
begin
  if PerfViewLanSend = nil then
  begin
    FPerfViewLanSend := TXPerfView(FOverlayRoot.AddNewChild(TXPerfView));
    PerfViewLanSend.PerfStyle := psUser;
    PerfViewLanSend.FVerticalScale := 1 / 15;
    PerfViewLanSend.LogicWidth := 400;
    PerfViewLanSend.FPositionX := -10;
    PerfViewLanSend.FPositionY := 10;
    PerfViewLanSend.SetCaption('Lan Send');
    PerfViewLanSend.FGraph.LineColor.SetColor(1, 1, 1, 0.6);
    PerfViewLanSend.FHorizontalAlignment := halRightWidth;
    PerfViewLanSend.FVerticalAlignment := valTop;
  end;
  if PerfViewLanRecv = nil then
  begin
    FPerfViewLanRecv := TXPerfView(FOverlayRoot.AddNewChild(TXPerfView));
    PerfViewLanRecv.PerfStyle := psUser;
    PerfViewLanRecv.FVerticalScale := 1 / 15;
    PerfViewLanRecv.LogicWidth := 400;
    PerfViewLanRecv.FPositionX := -10;
    PerfViewLanRecv.FPositionY := PerfViewLanSend.FPositionY + 10 + PerfViewLanSend.FLogicHeight;
    PerfViewLanRecv.SetCaption('Lan Receive');
    PerfViewLanRecv.FGraph.LineColor.SetColor(1, 1, 1, 0.6);
    PerfViewLanRecv.FHorizontalAlignment := halRightWidth;
    PerfViewLanRecv.FVerticalAlignment := valTop;
  end;
end;
{ @end $5DC5A4 }

{ @routine $5DC74C TXRenderTree_DoResize }
procedure TXRenderTree.DoResize;
begin
  {$IFDEF FPC}
  InvalidateQuadCache(Self);
  {$ENDIF}
  if PHDR <> nil then
  begin
    PHDR.DestroyHandles;
    PHDR.DestroyShaderLib;
  end;
  if FTerrain <> nil then
  begin
    if FTerrain.TerrainData <> nil then
      FTerrain.TerrainData.TextureDirty := True;
    if FTerrain.FHeightField <> nil then
      FTerrain.FHeightField.ChangedFlag := True;
    if (FTerrain.WaterManager <> nil) and (FTerrain.WaterManager.Shader <> nil) then
      FTerrain.WaterManager.Shader.DoDestroyHandles;
  end;
end;
{ @end $5DC74C }

// @unit-initialization $5DC7CC
// @unit-finalization $5DC79C
initialization
end.
