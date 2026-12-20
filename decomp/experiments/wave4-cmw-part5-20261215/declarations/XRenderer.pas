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
    FField0986: TOSWDummyCube;
    FShadowMap: TXShadowMap;
    FSelectionBrush: TXSelectionBrush;
    FGui: TXBaseControl;
    FField0693: Boolean;
    FProgressEnabled: Boolean;
    FField0650: Boolean;
    FShadowEnabled: Boolean;
    FSoundVolumes: TXSoundVolumes;
    FWorldViewer: TXWorldViewer;
    FPatternMask: TXPatternMask;
    FArmiesViewer: TXArmiesViewer;
    FAIRegionViewer: TXAIRegionViewer;
    FGroupDataViewer: TXGroupDataViewer;
    FHighlightRender: TXHighlightRender;
    FArrowBrush: TXArrowBrush;
    FField0580: TOSWParticleFXRenderer;
    FField0287: TOSWFireFXRenderer;
    FField0943: TXTracerFXRenderer;
    FField0857: TOSWThorFXRenderer;
    FField0310: TOSWFountainFXRenderer;
    FField0955: TOSWTrailFXRenderer;
    FField0116: TOSWAtmosphereFXRenderer;
    FField0793: TOSWSpriteFXRenderer;
    FField0106: TOSWAnimatedSpriteFXRenderer;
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
    FField0374: Boolean;
    FField0377: Boolean;
    FField0566: TOSWDummyCube;
    FGraphDebugger: TXGraphDebugger;
    FDOFEnable: Boolean;
    FSSAOEnable: Boolean;
    FFXAAEnable: Boolean;
  end;

implementation

end.
