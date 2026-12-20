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
  XTerrain, XSpacePartition, XStretchBrush, XTerrainBorders, XHorizonRender;

type
  TXHDRType = type Byte;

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
    FSceneCliffCollection: TObject;              { A4 TXDummyCollection }
    FSceneObjectCollection: TObject;             { A8 TXDummyCollection }
    FSceneCamerasCollection: TOSWBaseSceneObject; { AC TOSWDummyCube }
    FSpacePartition: TXSpacePartition;           { B0 }
    FTerrain: TXTerrain;                         { B4 }
    FEnvironment: TOSWBaseSceneObject;           { B8 TXEnvironment }
    FCameraList: TXCameraList;                   { BC }
    FListener: TOSWBaseSceneObject;              { C0 TOSWDummyCube }
    FShadowMap: TXShadowMap;                     { C4 }
    FSelectionBrush: TOSWBaseSceneObject;        { C8 TXSelectionBrush }
    FGuiBaseControl: TOSWBaseSceneObject;        { CC TXBaseControl }
    FRenderEnable: Boolean;                      { D0 }
    FProgressEnable: Boolean;                    { D1 }
    FProgressPauseMode: Boolean;                 { D2 }
    FShadowEnable: Boolean;                      { D3 }
    FSoundVolumes: TXSoundVolumes;               { D4 }
    FWorldViewer: TOSWBaseSceneObject;           { D8 TXWorldViewer }
    FPatternMask: TOSWBaseSceneObject;           { DC TXPatternMask }
    FArmiesViewer: TOSWBaseSceneObject;          { E0 TXArmiesViewer }
    FAIRegionViewer: TOSWBaseSceneObject;        { E4 TXAIRegionViewer }
    FGroupDataViewer: TOSWBaseSceneObject;       { E8 TXGroupDataViewer }
    FHighlightRender: TOSWBaseSceneObject;       { EC TXHighlightRender }
    FArrowBrush: TOSWBaseSceneObject;            { F0 TXArrowBrush }
    FPerlinFXRenderer: TOSWBaseSceneObject;      { F4 TOSWParticleFXRenderer }
    FFireFXRenderer: TOSWBaseSceneObject;        { F8 TOSWFireFXRenderer }
    FTracerFXRenderer: TOSWBaseSceneObject;      { FC TXTracerFXRenderer }
    FThorFXRenderer: TOSWBaseSceneObject;        { 100 TOSWThorFXRenderer }
    FFountainFXRenderer: TOSWBaseSceneObject;    { 104 TOSWFountainFXRenderer }
    FTrailFXRenderer: TOSWBaseSceneObject;       { 108 TOSWTrailFXRenderer }
    FAtmosphereFXRenderer: TOSWBaseSceneObject;  { 10C TOSWAtmosphereFXRenderer }
    FSpriteFXRenderer: TOSWBaseSceneObject;      { 110 TOSWSpriteFXRenderer }
    FAnimatedSpriteFXRenderer: TOSWBaseSceneObject; { 114 TOSWAnimatedSpriteFXRenderer }
    FFOWRender: TOSWFOWRender;                   { 118 }
    FMiniMap: TOSWBaseSceneObject;               { 11C TXMiniMap }
    FCursorLayer: TOSWBaseSceneObject;           { 120 TXCursorLayer }
    FPerfView: TOSWBaseSceneObject;              { 124 TXPerfView }
    FPerfViewRender: TOSWBaseSceneObject;        { 128 TXPerfView }
    FPerfViewProgress: TOSWBaseSceneObject;      { 12C TXPerfView }
    FPerfViewLanSend: TOSWBaseSceneObject;       { 130 TXPerfView }
    FPerfViewLanRecv: TOSWBaseSceneObject;       { 134 TXPerfView }
    FStretchBrush: TXStretchBrush;               { 138 }
    FProgressBar: TOSWBaseSceneObject;           { 13C TXProgressBar }
    FViewFrustum: TXViewFrustum;                 { 140 }
    FHorizonRender: TXHorizonRender;             { 144 }
    FPHDR: TXPHDR;                               { 148 }
    FRenderGUI: Boolean;                         { 14C }
    FHDRType: TXHDRType;                         { 14D }
    FTerrainBorders: TXTerrainBorders;           { 150 }
    FFlag154: Boolean;                           { 154 }
    FHDRChanged: Boolean;                        { 155 set by SetHDRType when the old type was not 0 }
    FOutShaderRender: TOSWBaseSceneObject;       { 158 TOSWDummyCube }
    FGraphDebugger: TOSWBaseSceneObject;         { 15C TXGraphDebugger }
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
    procedure Sub_005DB3FC;
    procedure Sub_005DB610;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;      { 0x5DBCB4 DoProgress }
    procedure Sub_005DBDC0;                                                    { reset }
    procedure Sub_005DBE14;
    procedure Sub_005DC27C;
    procedure Sub_005DC5A4;                                                    { create the LAN perf views }
    procedure Sub_005DC74C;
  published
    property Render: TXRender read FRender;
    property SceneCliffCollection: TObject read FSceneCliffCollection;
    property SceneObjectCollection: TObject read FSceneObjectCollection;
    property CursorLayer: TOSWBaseSceneObject read FCursorLayer;
    property PerfView: TOSWBaseSceneObject read FPerfView;
    property PerfViewRender: TOSWBaseSceneObject read FPerfViewRender;
    property PerfViewProgress: TOSWBaseSceneObject read FPerfViewProgress;
    property PerfViewLanSend: TOSWBaseSceneObject read FPerfViewLanSend;
    property PerfViewLanRecv: TOSWBaseSceneObject read FPerfViewLanRecv;
    property ShadowMap: TXShadowMap read FShadowMap;
    property SelectionBrush: TOSWBaseSceneObject read FSelectionBrush;
    property SpacePartition: TXSpacePartition read FSpacePartition;
    property Terrain: TXTerrain read FTerrain;
    property Environment: TOSWBaseSceneObject read FEnvironment;
    property GuiBaseControl: TOSWBaseSceneObject read FGuiBaseControl;
    property ProgressBar: TOSWBaseSceneObject read FProgressBar;
    property CameraList: TXCameraList read FCameraList;
    property Listener: TOSWBaseSceneObject read FListener;
    property SceneCamerasCollection: TOSWBaseSceneObject read FSceneCamerasCollection;
    property ViewFrustum: TXViewFrustum read FViewFrustum;
    property RenderEnable: Boolean read FRenderEnable write FRenderEnable;
    property ProgressEnable: Boolean read FProgressEnable write FProgressEnable;
    property ProgressPauseMode: Boolean read FProgressPauseMode write FProgressPauseMode;
    property ShadowEnable: Boolean read FShadowEnable write SetShadowEnable;
    property SoundVolumes: TXSoundVolumes read FSoundVolumes;
    property WorldViewer: TOSWBaseSceneObject read FWorldViewer;
    property PatternMask: TOSWBaseSceneObject read FPatternMask;
    property ArmiesViewer: TOSWBaseSceneObject read FArmiesViewer;
    property AIRegionViewer: TOSWBaseSceneObject read FAIRegionViewer;
    property ArrowBrush: TOSWBaseSceneObject read FArrowBrush;
    property GroupDataViewer: TOSWBaseSceneObject read FGroupDataViewer;
    property HighlightRender: TOSWBaseSceneObject read FHighlightRender;
    property StretchBrush: TXStretchBrush read FStretchBrush;
    property PerlinFXRenderer: TOSWBaseSceneObject read FPerlinFXRenderer;
    property FireFXRenderer: TOSWBaseSceneObject read FFireFXRenderer;
    property TracerFXRenderer: TOSWBaseSceneObject read FTracerFXRenderer;
    property ThorFXRenderer: TOSWBaseSceneObject read FThorFXRenderer;
    property FountainFXRenderer: TOSWBaseSceneObject read FFountainFXRenderer;
    property TrailFXRenderer: TOSWBaseSceneObject read FTrailFXRenderer;
    property AtmosphereFXRenderer: TOSWBaseSceneObject read FAtmosphereFXRenderer;
    property SpriteFXRenderer: TOSWBaseSceneObject read FSpriteFXRenderer;
    property AnimatedSpriteFXRenderer: TOSWBaseSceneObject read FAnimatedSpriteFXRenderer;
    property FOWRender: TOSWFOWRender read FFOWRender;
    property MiniMap: TOSWBaseSceneObject read FMiniMap;
    property PHDR: TXPHDR read FPHDR;
    property HDRType: TXHDRType read FHDRType write SetHDRType;
    property HorizonRender: TXHorizonRender read FHorizonRender;
    property RenderGUI: Boolean read FRenderGUI write FRenderGUI;
    property TerrainBorders: TXTerrainBorders read FTerrainBorders;
    property OutShaderRender: TOSWBaseSceneObject read FOutShaderRender;
    property DOFEnable: Boolean read FDOFEnable write FDOFEnable;
    property SSAOEnable: Boolean read FSSAOEnable write FSSAOEnable;
    property FXAAEnable: Boolean read FFXAAEnable write FFXAAEnable;
    property FOWEnable: Boolean read GetFOWEnable write SetFOWEnable;
    property GraphDebugger: TOSWBaseSceneObject read FGraphDebugger;
  end;

function Sub_005DA9DC(Index: Byte): AnsiString;
function Sub_005DA9FC(S: AnsiString): Integer;
procedure Sub_005DBDC0(RenderTree: TObject);

implementation

uses
  OSWSerializer, OSWObjects, OSWGui, XMiniMap, XPerformanceView, XSedimentInterface, XEnvironment, XWaterShader, XWater;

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
  FHDRType := 1;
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
    if FHDRType = 0 then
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
begin
  // PORT: body missing (1771-byte routine that creates every child of the tree; not yet translated)
end;

{ 0x5DB24C }
procedure TXRenderTree.Sub_005DB24C;
begin
  FCameraList.Destroy;
  TXMiniMap(FMiniMap).Sub_00773FB0(nil);
  Sub_004C9A64;
end;

{ 0x5DB3FC (478 bytes) }
procedure TXRenderTree.Sub_005DB3FC;
begin
  // PORT: body missing (not yet translated)
end;

{ 0x5DB610 (1698 bytes) }
procedure TXRenderTree.Sub_005DB610;
begin
  // PORT: body missing (not yet translated)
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

{ 0x5DBE14 (1115 bytes) }
procedure TXRenderTree.Sub_005DBE14;
begin
  // PORT: body missing (not yet translated)
end;

{ 0x5DC27C (779 bytes) }
procedure TXRenderTree.Sub_005DC27C;
begin
  // PORT: body missing (not yet translated)
end;

{ 0x5DC5A4 (384 bytes) }
procedure TXRenderTree.Sub_005DC5A4;

var
  V: TXPerfView;
begin
  { the network views below the progress view, created once }
  if FPerfViewLanSend = nil then
  begin
    FPerfViewLanSend := FOutShaderRender.Sub_004C9EE4(TXPerfView);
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
    FPerfViewLanRecv := FOutShaderRender.Sub_004C9EE4(TXPerfView);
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
