unit XRenderer;

interface

uses
  Classes, Wave4Base, XSelectionBrush, XEnvironment, XCursor,
  XAIRegionViewer, XArmiesViewer, XGroupDataViewer, XArrowBrush;

type
  TXRenderTree = class;

  TXRender = class(TComponent)
  public
    FScene: TOSWScene;
    Tree: TXRenderTree;
  end;

  TXRenderTree = class(TOSWBaseSceneObject)
  public
    FRender: TXRender;
    FSceneCliffCollection: TXDummyCollection;
    FSceneObjectCollection: TXDummyCollection;
    FCameraRoot: TOSWDummyCube;
    FSpacePartition: TXSpacePartition;
    FTerrain: TXTerrain;
    FEnvironment: TXEnvironment;
    FCameras: TXCameraList;
    FUseSoundManagerListenerAsObject: TOSWDummyCube;
    FShadowMap: TXShadowMap;
    FSelectionBrush: TXSelectionBrush;
    FGui: TXBaseControl;
    FRenderEnabled: Boolean;
    FProgressEnabled: Boolean;
    FProgressPaused: Boolean;
    FShadowEnabled: Boolean;
    FSoundVolumes: TXSoundVolumes;
    FWorldViewer: TXWorldViewer;
    FPatternMask: TXPatternMask;
    FArmiesViewer: TXArmiesViewer;
    FAIRegionViewer: TXAIRegionViewer;
    FGroupDataViewer: TXGroupDataViewer;
    FHighlightRender: TXHighlightRender;
    FArrowBrush: TXArrowBrush;
    FParticleRenderer: TOSWParticleFXRenderer;
    FFireRenderer: TOSWFireFXRenderer;
    FTracerRenderer: TXTracerFXRenderer;
    FThorRenderer: TOSWThorFXRenderer;
    FFountainRenderer: TOSWFountainFXRenderer;
    FTrailRenderer: TOSWTrailFXRenderer;
    FAtmosphereRenderer: TOSWAtmosphereFXRenderer;
    FSpriteRenderer: TOSWSpriteFXRenderer;
    FAnimatedSpriteRenderer: TOSWAnimatedSpriteFXRenderer;
    FFogOfWar: TOSWFOWRender;
    FMiniMap: TXMiniMap;
    FCursorLayer: TXCursorLayer;
    FPerfView: TXPerfView;
    FPerfViewRender: TXPerfView;
    FPerfViewProgress: TXPerfView;
    FPerfViewLanSend: TXPerfView;
    FPerfViewLanRecv: TXPerfView;
    FStretchBrush: TXStretchBrush;
    FProgressBar: TXProgressBar;
    FViewFrustum: TXViewFrustum;
    FHorizon: TXHorizonRender;
    FPHDR: TXPHDR;
    FRenderGUI: Boolean;
    FHDRType: TXHDRType;
    FTerrainBorders: TXTerrainBorders;
    FHDRInitialized: Boolean;
    FHDRTypeChanged: Boolean;
    FOverlayRoot: TOSWDummyCube;
    FGraphDebugger: TXGraphDebugger;
    FDOFEnable: Boolean;
    FSSAOEnable: Boolean;
    FFXAAEnable: Boolean;
  end;

implementation

end.
