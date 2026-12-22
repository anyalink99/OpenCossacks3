unit XRenderer;
{$I oc3.inc}
{ Render owner and render tree of the native unit XRenderer: TXRender (VMT 0x5D9F70, parent TComponent, size 0x38)
  and TXRenderTree (VMT 0x5DA064, parent OSWScene.TOSWBaseSceneObject, size 0x164). Layout and names from the
  published RTTI of the game binary; bodies from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. Field comments give native 32-bit offsets. Fields whose class has no Pascal
  declaration yet are typed by their base class (the RTTI class name is in the comment).
  Fields are public: other units read them directly (FTerrain, FScene, FProgressPauseMode, ...). }

interface

uses
  Classes, SysUtils, OSWMisc, OSWTexture, OSWScene, XViewFrustum, XPHDR, XShadowMap, XFOWRender, XCamera, XSound,
  XTerrain, XSpacePartition, XStretchBrush, XTerrainBorders, XHorizonRender,
  { the classes of the published scene objects of TXRenderTree }
  OSWObjects, XMiniMap, XPerformanceView, XEnvironment, XGroupDataViewer, XHighlight, XSelectionBrush, XGui,
  XProgressBar, XLODActorLibrary, XWorldViewer, XPatternMask, XArmiesViewer, XAIRegionViewer, XArrowBrush, XTracerFX,
  OSWThorFX, OSWFountainFX, OSWFireFX, OSWTrail, OSWAtmosphere, OSWParticleFX, OSWSpriteFX, OSWAnimatedSprite, XCursor,
  XGraphDebugger;

type
  TXHDRType = (htNone, htPseudoHDR);

  TXRenderTree = class;

  TXRender = class(TComponent)
  public
    FScene: TOSWScene;                           { 30 }
    FRenderTree: TXRenderTree;                   { 34 }
    constructor Create(AOwner: TComponent); override;                          { 0x5DAA54 }
    destructor Destroy; override;                                              { 0x5DAAD0 }
    procedure Sub_005DAB0C;                                                    { scene sorting / culling }
  published
    property Scene: TOSWScene read FScene;
    property RenderTree: TXRenderTree read FRenderTree;
  end;

  TXRenderTree = class(TOSWBaseSceneObject)
  public
    FRender: TXRender;                           { A0 }
    FSceneCliffCollection: TXDummyCollection;    { A4 }
    FSceneObjectCollection: TXDummyCollection;   { A8 }
    FSceneCamerasCollection: TOSWDummyCube;      { AC }
    FSpacePartition: TXSpacePartition;           { B0 }
    FTerrain: TXTerrain;                         { B4 }
    FEnvironment: TXEnvironment;                 { B8 }
    FCameraList: TXCameraList;                   { BC }
    FListener: TOSWDummyCube;                    { C0 }
    FShadowMap: TXShadowMap;                     { C4 }
    FSelectionBrush: TXSelectionBrush;           { C8 }
    FGuiBaseControl: TXBaseControl;              { CC }
    FRenderEnable: Boolean;                      { D0 }
    FProgressEnable: Boolean;                    { D1 }
    FProgressPauseMode: Boolean;                 { D2 }
    FShadowEnable: Boolean;                      { D3 }
    FSoundVolumes: TXSoundVolumes;               { D4 }
    FWorldViewer: TXWorldViewer;                 { D8 }
    FPatternMask: TXPatternMask;                 { DC }
    FArmiesViewer: TXArmiesViewer;               { E0 }
    FAIRegionViewer: TXAIRegionViewer;           { E4 }
    FGroupDataViewer: TXGroupDataViewer;         { E8 }
    FHighlightRender: TXHighlightRender;         { EC }
    FArrowBrush: TXArrowBrush;                   { F0 }
    FPerlinFXRenderer: TOSWParticleFXRenderer;   { F4 }
    FFireFXRenderer: TOSWFireFXRenderer;         { F8 }
    FTracerFXRenderer: TXTracerFXRenderer;       { FC }
    FThorFXRenderer: TOSWThorFXRenderer;         { 100 }
    FFountainFXRenderer: TOSWFountainFXRenderer; { 104 }
    FTrailFXRenderer: TOSWTrailFXRenderer;       { 108 }
    FAtmosphereFXRenderer: TOSWAtmosphereFXRenderer;{ 10C }
    FSpriteFXRenderer: TOSWSpriteFXRenderer;     { 110 }
    FAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer;{ 114 }
    FFOWRender: TOSWFOWRender;                   { 118 }
    FMiniMap: TXMiniMap;                         { 11C }
    FCursorLayer: TXCursorLayer;                 { 120 }
    FPerfView: TXPerfView;                       { 124 }
    FPerfViewRender: TXPerfView;                 { 128 }
    FPerfViewProgress: TXPerfView;               { 12C }
    FPerfViewLanSend: TXPerfView;                { 130 }
    FPerfViewLanRecv: TXPerfView;                { 134 }
    FStretchBrush: TXStretchBrush;               { 138 }
    FProgressBar: TXProgressBar;                 { 13C }
    FViewFrustum: TXViewFrustum;                 { 140 }
    FHorizonRender: TXHorizonRender;             { 144 }
    FPHDR: TXPHDR;                               { 148 }
    FRenderGUI: Boolean;                         { 14C }
    FHDRType: TXHDRType;                         { 14D }
    FTerrainBorders: TXTerrainBorders;           { 150 }
    FFlag154: Boolean;                           { 154 }
    FHDRChanged: Boolean;                        { 155 set by SetHDRType when the old type was not 0 }
    FOutShaderRender: TOSWDummyCube;             { 158 }
    FGraphDebugger: TXGraphDebugger;             { 15C }
    FDOFEnable: Boolean;                         { 160 }
    FSSAOEnable: Boolean;                        { 161 }
    FFXAAEnable: Boolean;                        { 162 }
    constructor Create(AOwner: TComponent; ARender: TXRender); reintroduce;    { 0x5DB2DC }
    destructor Destroy; override;                                              { 0x5DB398 }
    procedure SetHDRType(Value: TXHDRType);                                    { 0x5DB274 }
    function GetFOWEnable: Boolean;                                            { 0x5DB29C }
    procedure SetFOWEnable(Value: Boolean);                                    { 0x5DB2A8 }
    procedure SetShadowEnable(Value: Boolean);                                 { 0x5DC58C }
    procedure Sub_005DAB28;                                                    { build the tree }
    procedure Sub_005DB24C;                                                    { free the tree }
    procedure Sub_005DB3FC(var rci: TRenderContextInfo);                       { SSAO depth pixel (NVidia) }
    procedure Sub_005DB610(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); { render }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x5DB610 DoRender }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;      { 0x5DBCB4 DoProgress }
    procedure Sub_005DBDC0;                                                    { reset }
    procedure Sub_005DC27C(var rci: TRenderContextInfo);                       { view quads on the ground }
    procedure Sub_005DC5A4;                                                    { create the LAN perf views }
    procedure Sub_005DC74C;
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
    property GuiBaseControl: TXBaseControl read FGuiBaseControl;
    property ProgressBar: TXProgressBar read FProgressBar;
    property CameraList: TXCameraList read FCameraList;
    property Listener: TOSWDummyCube read FListener;
    property SceneCamerasCollection: TOSWDummyCube read FSceneCamerasCollection;
    property ViewFrustum: TXViewFrustum read FViewFrustum;
    property RenderEnable: Boolean read FRenderEnable write FRenderEnable;
    property ProgressEnable: Boolean read FProgressEnable write FProgressEnable;
    property ProgressPauseMode: Boolean read FProgressPauseMode write FProgressPauseMode;
    property ShadowEnable: Boolean read FShadowEnable write SetShadowEnable;
    property SoundVolumes: TXSoundVolumes read FSoundVolumes;
    property WorldViewer: TXWorldViewer read FWorldViewer;
    property PatternMask: TXPatternMask read FPatternMask;
    property ArmiesViewer: TXArmiesViewer read FArmiesViewer;
    property AIRegionViewer: TXAIRegionViewer read FAIRegionViewer;
    property ArrowBrush: TXArrowBrush read FArrowBrush;
    property GroupDataViewer: TXGroupDataViewer read FGroupDataViewer;
    property HighlightRender: TXHighlightRender read FHighlightRender;
    property StretchBrush: TXStretchBrush read FStretchBrush;
    property PerlinFXRenderer: TOSWParticleFXRenderer read FPerlinFXRenderer;
    property FireFXRenderer: TOSWFireFXRenderer read FFireFXRenderer;
    property TracerFXRenderer: TXTracerFXRenderer read FTracerFXRenderer;
    property ThorFXRenderer: TOSWThorFXRenderer read FThorFXRenderer;
    property FountainFXRenderer: TOSWFountainFXRenderer read FFountainFXRenderer;
    property TrailFXRenderer: TOSWTrailFXRenderer read FTrailFXRenderer;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read FAtmosphereFXRenderer;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read FSpriteFXRenderer;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read FAnimatedSpriteFXRenderer;
    property FOWRender: TOSWFOWRender read FFOWRender;
    property MiniMap: TXMiniMap read FMiniMap;
    property PHDR: TXPHDR read FPHDR;
    property HDRType: TXHDRType read FHDRType write SetHDRType;
    property HorizonRender: TXHorizonRender read FHorizonRender;
    property RenderGUI: Boolean read FRenderGUI write FRenderGUI;
    property TerrainBorders: TXTerrainBorders read FTerrainBorders;
    property OutShaderRender: TOSWDummyCube read FOutShaderRender;
    property DOFEnable: Boolean read FDOFEnable write FDOFEnable;
    property SSAOEnable: Boolean read FSSAOEnable write FSSAOEnable;
    property FXAAEnable: Boolean read FFXAAEnable write FFXAAEnable;
    property FOWEnable: Boolean read GetFOWEnable write SetFOWEnable;
    property GraphDebugger: TXGraphDebugger read FGraphDebugger;
  end;

function Sub_005DA9DC(Index: Byte): AnsiString;
function Sub_005DA9FC(S: AnsiString): Integer;
procedure Sub_005DBDC0(RenderTree: TObject);

implementation

uses
  OSWSerializer, OSWGui, XSedimentInterface, XWaterShader, XWater, OSWOpenGL, OSWState, OSWGeometry, XMath,
  XBaseActor, XGameObject, OSWVectorFileObjects, XHeightField, XCover, XLightSourceManager, XColorTable, XLightShader,
  OSWVectorTypes;

{ HDR type names (native constant table at 0x8F5E88, reached through slot 0x8FBE30). }
const
  cTXHDRTypeNames: array[0..1] of AnsiString = ('htNone', 'htPseudoHDR');

{ 0x5DA9DC }
function Sub_005DA9DC(Index: Byte): AnsiString;
begin
  Result := cTXHDRTypeNames[Index];
end;

{ 0x5DA9FC }
function Sub_005DA9FC(S: AnsiString): Integer;
begin
  Result := Sub_00895358(cTXHDRTypeNames, S, 0);
end;

{ TXRender }

{ 0x5DAA54 }
constructor TXRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FScene := TOSWScene.Create(Self);
  Sub_005DAB0C;
  FRenderTree := TXRenderTree.Create(FScene.Objects, Self);
  FScene.Objects.Sub_004C9E8C(FRenderTree);
end;

{ 0x5DAAD0 }
destructor TXRender.Destroy;
begin
  FRenderTree.Destroy;
  FScene.Destroy;
  inherited Destroy;
end;

{ 0x5DAB0C }
procedure TXRender.Sub_005DAB0C;
begin
  FScene.ObjectsSorting := TOSWObjectsSorting(3);
  FScene.VisibilityCulling := TOSWVisibilityCulling(2);
end;

{ TXRenderTree }

{ 0x5DB2DC }
constructor TXRenderTree.Create(AOwner: TComponent; ARender: TXRender);
begin
  inherited Create(AOwner);
  FViewFrustum := TXViewFrustum.Create;
  FRender := ARender;
  Sub_005DAB28;
  FRenderEnable := True;
  FProgressEnable := True;
  FProgressPauseMode := False;
  FShadowEnable := True;
  FPHDR := TXPHDR.Create;
  FRenderGUI := True;
  FHDRType := htPseudoHDR;
  FDOFEnable := True;
  FSSAOEnable := False;
  FFXAAEnable := False;
  FFlag154 := False;
  FHDRChanged := False;
end;

{ 0x5DB398 }
destructor TXRenderTree.Destroy;
begin
  FPHDR.Destroy;
  FRender.FScene.Sub_004CFEDC;
  Sub_005DB24C;
  FViewFrustum.Destroy;
  FRender.FScene.Sub_004CFEE0;
  inherited Destroy;
end;

{ 0x5DB274 }
procedure TXRenderTree.SetHDRType(Value: TXHDRType);
begin
  if Value <> FHDRType then
  begin
    if FHDRType = htNone then
      FHDRChanged := False
    else
      FHDRChanged := True;
    FHDRType := Value;
  end;
end;

{ 0x5DB29C }
function TXRenderTree.GetFOWEnable: Boolean;
begin
  Result := FFOWRender.Visible;
end;

{ 0x5DB2A8 }
procedure TXRenderTree.SetFOWEnable(Value: Boolean);
begin
  if Value <> FFOWRender.Visible then
  begin
    FFOWRender.Visible := Value;
    FFOWRender.Sub_00764498(FTerrain.FD4, FTerrain.FD8);
  end;
end;

{ 0x5DC58C }
procedure TXRenderTree.SetShadowEnable(Value: Boolean);
begin
  FShadowEnable := Value;
  if not Value then
    FShadowMap.Shadowed := False;                 { +A0 FEnabled (the property writes the field) }
end;

{ 0x5DAB28 (1771 bytes) }
procedure TXRenderTree.Sub_005DAB28;
var
  Env: TXEnvironment;
  SM: TXShadowMap;
  L: TOSWBaseSceneObject;
  PV: TXPerfView;
begin
  FEnvironment := TXEnvironment(Sub_004C9F04(TXEnvironment));
  Env := TXEnvironment(FEnvironment);
  Env.FParticleCubeManager.FAir := Env.FAir;
  FShadowMap := TXShadowMap(Sub_004C9EE4(TXShadowMap));
  SM := FShadowMap;
  SM.FField0773 := True;
  FHorizonRender := TXHorizonRender(SM.Sub_004C9EE4(TXHorizonRender));
  Env.FHorizonRender := FHorizonRender;
  FTerrainBorders := FHorizonRender.FTerrainBorders;
  FTerrain := TXTerrain(SM.Sub_004C9EE4(TXTerrain));
  FTerrain.SetTerrainSet(nil);
  FTerrain.FCC.FShadowMap := SM;
  FTerrain.FE8 := FTerrainBorders;
  FTerrainBorders.FTerrain := FTerrain;
  FTerrainBorders.Sub_0077A8E0;
  FOutShaderRender := TOSWDummyCube(Sub_004C9EE4(TOSWDummyCube));
  FOutShaderRender.SetVisible(False);
  FOutShaderRender.VisibilityCulling := TOSWVisibilityCulling(1);
  FGroupDataViewer := TXGroupDataViewer(SM.Sub_004C9EE4(TXGroupDataViewer));
  FGroupDataViewer.SetVisible(True);
  FHighlightRender := TXHighlightRender(SM.Sub_004C9EE4(TXHighlightRender));
  FHighlightRender.SetVisible(True);
  FSpacePartition := TXSpacePartition(SM.Sub_004C9EE4(TXSpacePartition));
  FTerrain.FDC := FSpacePartition;
  SM.FHorizonRender := FHorizonRender;
  SM.FTerrain := FTerrain;
  SM.FGroupDataViewer := FGroupDataViewer;
  SM.FHighlightRender := FHighlightRender;
  SM.FSpacePartition := FSpacePartition;
  FSceneCamerasCollection := TOSWDummyCube(Sub_004C9EE4(TOSWDummyCube));
  FCameraList := TXCameraList.Create(FSceneCamerasCollection);
  FListener := TOSWDummyCube(FCameraList.FMainCamera.Sub_004C9EE4(TOSWDummyCube));
  FSelectionBrush := TXSelectionBrush(FOutShaderRender.Sub_004C9EE4(TXSelectionBrush));
  FGuiBaseControl := TXBaseControl(FOutShaderRender.Sub_004C9EE4(TXBaseControl));
  FGuiBaseControl.VisibilityCulling := TOSWVisibilityCulling(1);
  FGuiBaseControl.ObjectsSorting := TOSWObjectsSorting(1);
  FGuiBaseControl.SetVisible(False);
  Sub_00867D9C(TOSWBaseGuiControl(FGuiBaseControl));
  FProgressBar := TXProgressBar(FOutShaderRender.Sub_004C9EE4(TXProgressBar));
  FProgressBar.VisibilityCulling := TOSWVisibilityCulling(1);
  FProgressBar.ObjectsSorting := TOSWObjectsSorting(1);
  FProgressBar.SetVisible(False);
  FSceneCliffCollection := TXDummyCollection(Sub_004C9EE4(TXDummyCollection));
  FSceneObjectCollection := TXDummyCollection(Sub_004C9EE4(TXDummyCollection));
  FSoundVolumes := TXSoundVolumes(FOutShaderRender.Sub_004C9EE4(TXSoundVolumes));
  FWorldViewer := TXWorldViewer(FOutShaderRender.Sub_004C9EE4(TXWorldViewer));
  FWorldViewer.SetVisible(False);
  TXWorldViewer(FWorldViewer).SetTerrain(FTerrain);
  FPatternMask := TXPatternMask(FOutShaderRender.Sub_004C9EE4(TXPatternMask));
  FPatternMask.SetVisible(False);
  TXPatternMask(FPatternMask).FTerrain := FTerrain;
  FArmiesViewer := TXArmiesViewer(FOutShaderRender.Sub_004C9EE4(TXArmiesViewer));
  FArmiesViewer.SetVisible(False);
  TXArmiesViewer(FArmiesViewer).FTerrain := FTerrain;
  FAIRegionViewer := TXAIRegionViewer(FOutShaderRender.Sub_004C9EE4(TXAIRegionViewer));
  FAIRegionViewer.SetVisible(False);
  TXAIRegionViewer(FAIRegionViewer).FTerrain := FTerrain;
  FArrowBrush := TXArrowBrush(FOutShaderRender.Sub_004C9EE4(TXArrowBrush));
  FArrowBrush.SetVisible(False);
  FStretchBrush := TXStretchBrush(FOutShaderRender.Sub_004C9EE4(TXStretchBrush));
  FStretchBrush.SetVisible(False);
  FHorizonRender.SetRenderTree(Self);
  FTracerFXRenderer := TXTracerFXRenderer(Sub_004C9EE4(TXTracerFXRenderer));
  FThorFXRenderer := TOSWThorFXRenderer(Sub_004C9EE4(TOSWThorFXRenderer));
  FFountainFXRenderer := TOSWFountainFXRenderer(Sub_004C9EE4(TOSWFountainFXRenderer));
  FFireFXRenderer := TOSWFireFXRenderer(Sub_004C9EE4(TOSWFireFXRenderer));
  FTrailFXRenderer := TOSWTrailFXRenderer(Sub_004C9EE4(TOSWTrailFXRenderer));
  FAtmosphereFXRenderer := TOSWAtmosphereFXRenderer(Sub_004C9EE4(TOSWAtmosphereFXRenderer));
  FPerlinFXRenderer := TOSWParticleFXRenderer(Sub_004C9EE4(TOSWParticleFXRenderer));
  FSpriteFXRenderer := TOSWSpriteFXRenderer(Sub_004C9EE4(TOSWSpriteFXRenderer));
  FAnimatedSpriteFXRenderer := TOSWAnimatedSpriteFXRenderer(Sub_004C9EE4(TOSWAnimatedSpriteFXRenderer));
  TOSWAnimatedSpriteFXRenderer(FAnimatedSpriteFXRenderer).LightShader := TOSWShader(SM.LightShader);
  FFOWRender := TOSWFOWRender(FOutShaderRender.Sub_004C9EE4(TOSWFOWRender));
  FMiniMap := TXMiniMap(Sub_004C9EE4(TXMiniMap));
  FPerfView := TXPerfView(FOutShaderRender.Sub_004C9EE4(TXPerfView));
  PV := TXPerfView(FPerfView);
  PV.Sub_008687C0(400);
  PV.FPositionX := 10;
  PV.FPositionY := 10;
  PV.Sub_0086BF48('Engine ');
  PV.SetVisible(False);
  FPerfViewRender := TXPerfView(FOutShaderRender.Sub_004C9EE4(TXPerfView));
  PV := TXPerfView(FPerfViewRender);
  PV.Sub_008687C0(400);
  PV.Sub_005BB784(True);
  PV.FPositionX := 10;
  PV.FPositionY := TXPerfView(FPerfView).FPositionY + TXPerfView(FPerfView).FLogicHeight + 10;
  TOSWLineBase(PV.FLine).LineColor.Sub_004E9BF0(1, 0, 0, 0.6);
  PV.Sub_0086BF48('Renderer ');
  PV.SetVisible(False);
  FPerfViewProgress := TXPerfView(FOutShaderRender.Sub_004C9EE4(TXPerfView));
  PV := TXPerfView(FPerfViewProgress);
  PV.Sub_008687C0(400);
  PV.Sub_005BB784(True);
  PV.FPositionX := 10;
  PV.FPositionY := TXPerfView(FPerfViewRender).FPositionY + TXPerfView(FPerfViewRender).FLogicHeight + 10;
  TOSWLineBase(PV.FLine).LineColor.Sub_004E9BF0(0, 1, 0, 0.6);
  PV.Sub_0086BF48('Progress ');
  PV.FScale := 50;
  PV.SetVisible(False);
  FPerfViewLanSend := nil;
  FPerfViewLanRecv := nil;
  L := Sub_004C9EE4(TOSWCamera);
  FCursorLayer := TXCursorLayer(Sub_004C9EE4(TXCursorLayer));
  TXMiniMap(FMiniMap).SetCamera(TOSWCamera(L));
  TXMiniMap(FMiniMap).SetTargetObject(SM);
  TXMiniMap(FMiniMap).SetRenderTree(Self);
  TXBaseControl(FGuiBaseControl).Sub_0076B7B4(TXMiniMap(FMiniMap));
end;

{ 0x5DB24C }
procedure TXRenderTree.Sub_005DB24C;
begin
  FCameraList.Destroy;
  TXMiniMap(FMiniMap).Sub_00773FB0(nil);
  Sub_004C9A64;
end;

{ 0x5DB3FC: draws a one pixel quad into the depth buffer only (colour writes off) }
procedure TXRenderTree.Sub_005DB3FC(var rci: TRenderContextInfo);
const
  c05125: Extended = 0.5125;
  c1025: Extended = 1.025;
var
  St: TOSWStateCache;
  DepthTest, DepthMask: Boolean;
  S, X0, X1, Y0, Y1: Single;
begin
  if rci.ignoreMaterials then Exit;
  St := rci.GLStates;
  DepthTest := stDepthTest in St.States;
  DepthMask := St.DepthWriteMask;
  St.Sub_0088EF90(stDepthTest);
  St.DepthWriteMask := True;
  glColorMask(False, False, False, False);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glLoadMatrixf(@FScene.FCurrentBuffer.FBaseProjectionMatrix);
  if rci.renderDPI = 96 then
    S := 1
  else
    S := rci.renderDPI / 96;
  glScalef(2 / rci.viewPortSize.cx, 2 / rci.viewPortSize.cy, 1);
  glTranslatef(0 * S - rci.viewPortSize.cx * 0.5, rci.viewPortSize.cy * 0.5 - (FScene.FCurrentBuffer.Sub_004D1868 - 1) * S, 0);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glLoadIdentity;
  X0 := -c05125 * S;
  X1 := c1025 * S + X0;
  Y1 := c05125 * S;
  Y0 := Y1 - c1025 * S;
  glBegin(GL_QUADS);
  glVertex2f(X0, Y0);
  glVertex2f(X1, Y0);
  glVertex2f(X1, Y1);
  glVertex2f(X0, Y1);
  glEnd;
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  St.DepthWriteMask := DepthMask;
  St.Sub_0088F0E0(stDepthTest, DepthTest);
  glColorMask(True, True, True, True);
end;

{ 0x5DB610 }
procedure TXRenderTree.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  Sub_005DB610(rci, ARenderSelf, ARenderChildren);
end;

procedure TXRenderTree.Sub_005DB610(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Env: TXEnvironment;
  Cam: TXCamera;
  LP, TP: TVector;
  PHDR: TXPHDR;
begin
  TXPerfView(FPerfViewRender).Sub_005BB6A8;
  G008F6200 := 0;
  G008F61FC := 0;
  vBindTextureCount := 0;
  vXSPImposterObjects := 0;
  vXSPImposterBatches := 0;
  vXSPPoolBatches := 0;
  vXSPPoolCount := 0;
  vXSPCounter704 := 0;                          { 0x8FA704 (also stands as XGameObject.G_008FA704) }
  G_008FA704 := 0;
  vXSPShaderBatches := 0;
  vXSPShaderItems := 0;
  vXSPObjects := 0;
  G008F5C6C := 0;
  G008F5C70 := 0;
  G008F5C7C := 0;
  G008F5C80 := 0;
  G008F5C84 := 0;
  G008F5C88 := 0;
  BorderTrianglesRendered := 0;
  BorderTilesRendered := 0;
  vXSPWaterReflectionCount := 0;
  G008F5C74 := 0;
  G008F5C78 := 0;
  G008F6204 := 0;
  G008F6208 := 0;
  if FRenderEnable then
  begin
    Sub_005DC27C(rci);
    if rci.viewPortSize.cx <> TOSWBaseGuiControl(FProgressBar).FWidth then
      TOSWBaseGuiControl(FProgressBar).FWidth := rci.viewPortSize.cx;
    if rci.viewPortSize.cy <> TOSWBaseGuiControl(FProgressBar).FHeight then
      TOSWBaseGuiControl(FProgressBar).FHeight := rci.viewPortSize.cy;
    if FProgressBar.FVisible and TXProgressBar(FProgressBar).FFullScreen then
      FProgressBar.Sub_004CBF58(rci, ARenderSelf, ARenderChildren)
    else
    begin
      Env := TXEnvironment(FEnvironment);
      PHDR := FPHDR;
      FOutShaderRender.SetVisible(False);
      FTerrain.FCC.FCoverManager.Member1231 := Env.FBackLightLerpFactor;
      if FShadowEnable then
      begin
        if Env.FLightSourceManager.Sub_00592AA4 <> nil then
        begin
          FShadowMap.FBlendingDiffuse.Sub_004E9A90(Env.FColorTableInterface.Sub_00589840);
          Cam := FCameraList.FMainCamera;
          LP := Env.FLightSourceManager.Sub_00592AA4.Sub_004CA428;
          TP := Cam.FTargetObject.Sub_004CA428;
          FShadowMap.FLightPosition.FCoords[0] := TP[0] + LP[0];
          LP := Env.FLightSourceManager.Sub_00592AA4.Sub_004CA428;
          TP := Cam.FTargetObject.Sub_004CA428;
          FShadowMap.FLightPosition.FCoords[1] := TP[1] + LP[1];
          LP := Env.FLightSourceManager.Sub_00592AA4.Sub_004CA428;
          TP := Cam.FTargetObject.Sub_004CA428;
          FShadowMap.FLightPosition.FCoords[2] := TP[2] + LP[2];
          FShadowMap.FLightTarget.Sub_00890CD0(Cam.FTargetObject.Sub_004CA428);
          FShadowMap.FLightUp.Sub_00890CD0(Env.FLightSourceManager.Sub_00592AA4.Sub_004CA3B8);
          FShadowMap.SetFrustumMaxWidth(FCameraList.FMapW);
          FShadowMap.SetFrustumMaxHeight(FCameraList.FMapH);
          FShadowMap.SetFrustumZOffset(0);
          FShadowMap.FEnabled := Env.FLightSourceManager.Sub_00592A6C.Shining;
          FShadowMap.FSpaceHeightScale := Env.FColorTableInterface.Sub_0058A6F0;
        end
        else
          FShadowMap.FEnabled := False;
      end
      else
        FShadowMap.FEnabled := False;
      TOSWBaseGuiControl(FGuiBaseControl).FNoScreenRect := True;
      if FFlag154 then
        case Ord(FHDRType) of
          1:
            begin
              if PHDR.DOFEnabled <> FDOFEnable then PHDR.DOFEnabled := FDOFEnable;
              if PHDR.SSAOEnabled <> FSSAOEnable then PHDR.SSAOEnabled := FSSAOEnable;
              if PHDR.FXAAEnabled <> FFXAAEnable then PHDR.FXAAEnabled := FFXAAEnable;
              if FDOFEnable and FCameraList.FMainCamera.FDynamicDOF then
                PHDR.Presets.Sub_005D60D4(FCameraList.FMainCamera.FField0423, FCameraList.FMainCamera.FField0524,
                  FCameraList.FMainCamera.FField0279);
              if FHDRChanged then FHDRChanged := False;
              PHDR.Sub_005D1C60(rci);
            end;
          0:
            if FHDRChanged then
            begin
              PHDR.Sub_005D1B2C;
              FHDRChanged := False;
            end;
        end;
      FShadowMap.LightShader.Sub_0085B8CC(Ord((FHDRType = htPseudoHDR) and PHDR.Enabled), Ord(PHDR.DOFEnabled),
        Ord(PHDR.ContrastEnabled), Ord(PHDR.GammaEnabled), Ord(PHDR.SSAOEnabled), Ord(PHDR.FXAAEnabled));
      Sub_004CBFB4(0, Count - 1, rci);
      if (Sub_004B004C = gvNVidia) and (FHDRType = htPseudoHDR) and PHDR.Enabled and PHDR.SSAOEnabled then
        Sub_005DB3FC(rci);
      if Env.FParticleCubeManager <> nil then
        Env.FParticleCubeManager.Sub_00596CCC(rci, ARenderSelf, False);
      Env.Sub_0059DD34(rci);
      if FFlag154 then
      begin
        if FHDRType = htPseudoHDR then
        begin
          PHDR.Presets.Sub_005D6050(not FCameraList.FMainCamera.FDynamicDOF, Env.FBackLightLerpFactor);
          PHDR.Sub_005D1DF0(rci);
          PHDR.Sub_005D1FA4(rci);
          PHDR.Sub_005D2234(rci);
        end;
      end
      else
        FFlag154 := True;
      FOutShaderRender.SetVisible(True);
      FOutShaderRender.Sub_004CBF58(rci, False, True);
      TOSWBaseGuiControl(FGuiBaseControl).FNoScreenRect := False;
      if FRenderGUI and FGuiBaseControl.FVisible then
      begin
        FGuiBaseControl.Sub_004CBF58(rci, True, True);
        if FSelectionBrush.FVisible then
          TXSelectionBrush(FSelectionBrush).Sub_0051111C(rci);
      end;
    end;
  end;
  TXPerfView(FPerfViewRender).Sub_005BB6D4;
end;

{ 0x5DBCB4 }
procedure TXRenderTree.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  { the progress of the children is timed by the progress view; in pause mode only the always running children
    progress, else the tree itself and the particle cubes of the environment }
  FScene.Sub_004CFEF4;
  TXPerfView(FPerfViewProgress).Sub_005BB6A8;
  if FProgressEnable then
    if FProgressPauseMode then
    begin
      FSceneCamerasCollection.Sub_00890850(ProgressTime);
      FSelectionBrush.Sub_00890850(ProgressTime);
      FGuiBaseControl.Sub_00890850(ProgressTime);
      FProgressBar.Sub_00890850(ProgressTime);
      FArrowBrush.Sub_00890850(ProgressTime);
      FStretchBrush.Sub_00890850(ProgressTime);
      FPerfView.Sub_00890850(ProgressTime);
      FPerfViewRender.Sub_00890850(ProgressTime);
      FPerfViewProgress.Sub_00890850(ProgressTime);
      FFOWRender.Sub_00890850(ProgressTime);
      TXMiniMap(FMiniMap).FCamera.Sub_00890850(ProgressTime);
      FCursorLayer.Sub_00890850(ProgressTime);
    end
    else
    begin
      inherited Sub_00890850(ProgressTime);
      TXEnvironment(FEnvironment).FParticleCubeManager.Sub_00596D24(ProgressTime);
    end;
  TXPerfView(FPerfViewProgress).Sub_005BB6D4;
  FScene.Sub_004CFEF8;
end;

{ 0x5DBDC0 }
procedure TXRenderTree.Sub_005DBDC0;
begin
  FTerrain.Sub_0080CED8;
  FSpacePartition.Reset;
  FCameraList.Sub_007A9F88;
  FSelectionBrush.SetVisible(False);
  FGuiBaseControl.Sub_004C9A64;
  FProgressBar.Sub_004C9A64;
  FSoundVolumes.Sub_004C9A64;                   { 0x834890 = virtual slot 30 (DeleteChildren) of Self }
end;

procedure Sub_005DBDC0(RenderTree: TObject);
begin
  TXRenderTree(RenderTree).Sub_005DBDC0;
end;

{ 0x5DC27C: the view quads on the ground of the horizon projection and of the camera projection }
procedure TXRenderTree.Sub_005DC27C(var rci: TRenderContextInfo);
var
  MatM, MatP: TMatrix;                          { -EC modelview, -AC projection }
  Q68: TXQuadrangle;                            { -68 }
  Q30: TXQuadrangle;                            { -30 }
  V34, V38: Single;                             { -34 min / -38 max height }
  FMin, FMax, FFar, FCur, FMid: Single;         { -F0, -F4, -F8, -FC, -100 }

  { 0x5DBE14 (nested): the ground quad of the current view frustum }
  procedure Sub_005DBE14;
  var
    I: Integer;
  begin
    FViewFrustum.Sub_0082AC38(MatP, MatM);
    FMin := 3.4E38;
    FMax := -3.4E38;
    for I := 0 to 1 do
    begin
      if FMin > FViewFrustum.FCorners[I + 4][1] then FMin := FViewFrustum.FCorners[I + 4][1];
      if FMin > FViewFrustum.FCorners[I][1] then FMin := FViewFrustum.FCorners[I][1];
      if FMax < FViewFrustum.FCorners[I + 4][1] then FMax := FViewFrustum.FCorners[I + 4][1];
      if FMax < FViewFrustum.FCorners[I][1] then FMax := FViewFrustum.FCorners[I][1];
    end;
    FFar := FViewFrustum.Sub_0082B75C;
    for I := 0 to 1 do
    begin
      FCur := FViewFrustum.FCorners[I + 4][1];
      if (FCur <> FFar) and (FCur <> FMin) and (FCur <> FMax) then FMid := FCur;
      FCur := FViewFrustum.FCorners[I][1];
      if (FCur <> FFar) and (FCur <> FMin) and (FCur <> FMax) then FMid := FCur;
    end;
    FViewFrustum.Sub_0082B518(Q30, FMid - 0.01, FFar - 0.01);
    FTerrain.Sub_0081096C(V34, V38, Q30);
    V38 := V38 + FSpacePartition.FMaxHeight;
    if V34 < FMin then V34 := 0.01 + FMin;
    if Sub_0050FBB4(FFar, V34, V38) and Sub_004A6B30(FMid, V34, V38) then
      FViewFrustum.Sub_0082B65C(Q68, V34, FFar - 0.01, 0.01 + FMid, V38)
    else if Sub_0050FBB4(FFar, V34, V38) and not Sub_004A6B30(FMid, V34, V38) then
      FViewFrustum.Sub_0082B594(Q68, V34, FFar - 0.01, V38)
    else if not Sub_0050FBB4(FFar, V34, V38) and Sub_004A6B30(FMid, V34, V38) then
      FViewFrustum.Sub_0082B594(Q68, V34, FMid - 0.01, V38)
    else
      FViewFrustum.Sub_0082B518(Q68, V34, V38);
  end;

begin
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glLoadIdentity;
  FHorizonRender.Sub_00777C80(rci);
  glGetFloatv(GL_PROJECTION_MATRIX, @MatP);
  glGetFloatv(GL_MODELVIEW_MATRIX, @MatM);
  Sub_005DBE14;
  Move(Q68, FTerrain.FCC.FViewQuad2, SizeOf(Q68));
  Move(Q68, FSpacePartition.FGroundQuad, SizeOf(Q68));
  Move(Q68, FHorizonRender.FHorizonQuad, SizeOf(Q68));
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  glGetFloatv(GL_PROJECTION_MATRIX, @MatP);
  glGetFloatv(GL_MODELVIEW_MATRIX, @MatM);
  Sub_005DBE14;
  Move(Q68, FHorizonRender.FViewQuad, SizeOf(Q68));
  Move(Q68, TXMiniMap(FMiniMap).FViewQuad, SizeOf(Q68));
  Move(Q68, FSpacePartition.FViewQuad, SizeOf(Q68));
  Move(Q68, FTerrain.FCC.FViewQuad, SizeOf(Q68));
  FShadowMap.FSpaceMinHeight := V34;
  FShadowMap.FSpaceMaxHeight := V38;
  Move(Q68, FFOWRender.FField1009, SizeOf(Q68));
  if FSpacePartition.FSectorCulling <> 1 then
  begin
    Q68[0][0] := -(FHorizonRender.Sub_00777D34 * 0.5);
    Q68[0][1] := 0;
    Q68[0][2] := -(FHorizonRender.Sub_00777D80 * 0.5);
    Q68[1][0] := FHorizonRender.Sub_00777D34 * 0.5;
    Q68[1][1] := 0;
    Q68[1][2] := -(FHorizonRender.Sub_00777D80 * 0.5);
    Q68[2][0] := FHorizonRender.Sub_00777D34 * 0.5;
    Q68[2][1] := 0;
    Q68[2][2] := FHorizonRender.Sub_00777D80 * 0.5;
    Q68[3][0] := -(FHorizonRender.Sub_00777D34 * 0.5);
    Q68[3][1] := 0;
    Q68[3][2] := FHorizonRender.Sub_00777D80 * 0.5;
    Move(Q68, FTerrain.FCC.FViewQuad2, SizeOf(Q68));
    Move(Q68, FSpacePartition.FGroundQuad, SizeOf(Q68));
    Move(Q68, FHorizonRender.FHorizonQuad, SizeOf(Q68));
    Move(Q68, FHorizonRender.FViewQuad, SizeOf(Q68));
    Move(Q68, TXMiniMap(FMiniMap).FViewQuad, SizeOf(Q68));
    Move(Q68, FSpacePartition.FViewQuad, SizeOf(Q68));
    Move(Q68, FTerrain.FCC.FViewQuad, SizeOf(Q68));
  end;
end;

{ 0x5DC5A4 (384 bytes) }
procedure TXRenderTree.Sub_005DC5A4;

var
  V: TXPerfView;
begin
  { the network views below the progress view, created once }
  if FPerfViewLanSend = nil then
  begin
    FPerfViewLanSend := TXPerfView(FOutShaderRender.Sub_004C9EE4(TXPerfView));
    V := TXPerfView(FPerfViewLanSend);
    V.Sub_005BB784(True);
    V.FScale := 1 / 15;
    V.Sub_008687C0(400);
    V.FPositionX := -10;
    V.FPositionY := 10;
    V.Sub_0086BF48('Lan Send');
    TOSWLineBase(V.FLine).LineColor.Sub_004E9BF0(1, 1, 1, 0.6);
    V.FHAlign := TOSWHAlign(3);
    V.FVAlign := TOSWVAlign(0);
  end;
  if FPerfViewLanRecv = nil then
  begin
    FPerfViewLanRecv := TXPerfView(FOutShaderRender.Sub_004C9EE4(TXPerfView));
    V := TXPerfView(FPerfViewLanRecv);
    V.Sub_005BB784(True);
    V.FScale := 1 / 15;
    V.Sub_008687C0(400);
    V.FPositionX := -10;
    V.FPositionY := TXPerfView(FPerfViewLanSend).FPositionY + 10 + TXPerfView(FPerfViewLanSend).FLogicHeight;
    V.Sub_0086BF48('Lan Receive');
    TOSWLineBase(V.FLine).LineColor.Sub_004E9BF0(1, 1, 1, 0.6);
    V.FHAlign := TOSWHAlign(3);
    V.FVAlign := TOSWVAlign(0);
  end;
end;

{ 0x5DC74C }
procedure TXRenderTree.Sub_005DC74C;
begin
  if FPHDR <> nil then
  begin
    FPHDR.Sub_005D1B2C;
    FPHDR.Sub_005D3D80;
  end;
  if FTerrain <> nil then
  begin
    FTerrain.FC8.FTextureChanged := True;
    FTerrain.FCC.FCacheDirty := True;
    TXWaterShader(TXWaterManager(FTerrain.FE0).Shader).Sub_00855F44;
  end;
end;

end.
