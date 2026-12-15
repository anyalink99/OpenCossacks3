unit OSWObjects;

interface

uses Classes, OSWBase, OSWState;

type
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var RCI: TRenderContextInfo): Boolean of object;
  TOSWLinesNodes = class(TCollection);
  TLineNodesAspect = (lnaInvisible, lnaAxes, lnaCube, lnaDodecahedron);
  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop);
  TLinesOption = (loUseNodeColorForLines, loColorLogicXor);
  TLinesOptions = set of TLinesOption;

  TOSWDummyCube = class(TOSWCameraInvariantObject)
  private
    FCubeSize: Single;
    FEdgeColor: TOSWColor;
    FVisibleAtRunTime: Boolean;
    FAmalgamate: Boolean;
    FGroupList: TOSWListHandle;
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent;
  end;

  TOSWLineBase = class(TOSWImmaterialSceneObject)
  private
    FLineColor: TOSWColor;
    FLinePattern: Word;
    FLineWidth: Single;
    FAntiAliased: Boolean;
    FSavedLineWidth: Single;
    FSavedStippleFactor: Integer;
    FSavedStipplePattern: Word;
    FSavedColor: TVector;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDestination: TDstBlendFunction;
    FSavedLighting: Boolean;
    FSavedLineSmooth: Boolean;
    FSavedLineStipple: Boolean;
    FSavedBlend: Boolean;
  end;

  TOSWNodedLines = class(TOSWLineBase)
  public
    FNodes: TOSWLinesNodes;
    FNodesAspect: TLineNodesAspect;
    FNodeColor: TOSWColor;
    FNodeSize: Single;
    FPreviousNodeColor: TVector;
  end;

  TOSWLines = class(TOSWNodedLines)
  public
    FDivision: Integer;
    FLineSplineMode: TLineSplineMode;
    FLineOptions: TLinesOptions;
    FNURBSOrder: Integer;
    FNURBSTolerance: Single;
    FNURBSKnots: TSingleList;
  end;

implementation

end.
