unit XRenderer;

{ Sixty-ninth route (class-metadata-witness-69, ANON18): the renderer of the native unit XRenderer (RTTI unit name):
  TXRender (the component that owns the scene and the render tree) and TXRenderTree (the scene object that owns the
  render passes: published field accessors for its sub-renderers, two flags from installed code). Methods are
  declared only where a published property needs its native accessor (dep_<VA>, installed bodies);
  declarations.json cites the native evidence. }

interface

uses Classes, OSWScene, OSWAnimatedSprite, OSWAtmosphere, OSWObjects, XFOWRender, OSWFireFX, OSWFountainFX, OSWParticleFX, OSWSpriteFX, OSWThorFX, OSWTrail, XAIRegionViewer, XArmiesViewer, XArrowBrush, XGui, XCamera, XCursor, XLODActorLibrary, XEnvironment, XGraphDebugger, XGroupDataViewer, XHighlight, XHorizonRender, XMiniMap, XPHDR, XPatternMask, XPerformanceView, XProgressBar, XSelectionBrush, XShadowMap, XSound, XSpacePartition, XStretchBrush, XTerrain, XTerrainBorders, XTracerFX, XViewFrustum, XWorldViewer, XTypes;

type
  TXRenderTree = class;

  { TXRender: the scene and the render tree (published field accessors). }
  TXRender = class(TComponent)
  private
    FScene: TOSWScene;                           { 30 }
    FRenderTree: TXRenderTree;                   { 34 }
  published
    property Scene: TOSWScene read FScene;
    property RenderTree: TXRenderTree read FRenderTree;
  end;

  { TXRenderTree: published field accessors; +$154 / +$155 from installed code (declarations.json); $14E..$14F, $156..$157, $163 alignment. }
  TXRenderTree = class(TOSWBaseSceneObject)
  private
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
    FPHDRPrepared: Boolean;                      { 154 identifier not evidenced; role from code }
    FHDRSwitched: Boolean;                       { 155 identifier not evidenced; role from code }
    FOutShaderRender: TOSWDummyCube;             { 158 }
    FGraphDebugger: TXGraphDebugger;             { 15C }
    FDOFEnable: Boolean;                         { 160 }
    FSSAOEnable: Boolean;                        { 161 }
    FFXAAEnable: Boolean;                        { 162 }
    procedure dep_005DC58C(Value: Boolean);
    procedure dep_005DB274(Value: TXHDRType);
    function dep_005DB29C: Boolean;
    procedure dep_005DB2A8(Value: Boolean);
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
    property ShadowEnable: Boolean read FShadowEnable write dep_005DC58C;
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
    property HDRType: TXHDRType read FHDRType write dep_005DB274;
    property HorizonRender: TXHorizonRender read FHorizonRender;
    property RenderGUI: Boolean read FRenderGUI write FRenderGUI;
    property TerrainBorders: TXTerrainBorders read FTerrainBorders;
    property OutShaderRender: TOSWDummyCube read FOutShaderRender;
    property DOFEnable: Boolean read FDOFEnable write FDOFEnable;
    property SSAOEnable: Boolean read FSSAOEnable write FSSAOEnable;
    property FXAAEnable: Boolean read FFXAAEnable write FFXAAEnable;
    property FOWEnable: Boolean read dep_005DB29C write dep_005DB2A8;
    property GraphDebugger: TXGraphDebugger read FGraphDebugger;
  end;

implementation



procedure TXRenderTree.dep_005DC58C(Value: Boolean); begin end;
procedure TXRenderTree.dep_005DB274(Value: TXHDRType); begin end;
function TXRenderTree.dep_005DB29C: Boolean; begin Result := False; end;
procedure TXRenderTree.dep_005DB2A8(Value: Boolean); begin end;

end.
