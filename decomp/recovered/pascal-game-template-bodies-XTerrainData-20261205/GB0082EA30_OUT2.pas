unit GB0082EA30_OUT2;

{ Companion of the XTerrainData revision (wave 13, TERRAIN): the element classes of TXTerrainData's cliff and water
  grids (TXCliffProxy, TXWaterProxy, unit XCliff natively) with the OSWMisc / OSWScene class chain they need, exactly
  as round 315's accepted unit GB0082EA30_OUT2 (game-template-bodies-315-20261123) declares them; round 315's
  TXTerrainData moved into the real unit XTerrainData of this layer. Only their published interface (TypeInfo)
  matters to this layer: the grids' anonymous dynamic arrays name these classes as element types. The dep_<VA>
  property accessors are the boundaries of the installed native accessors (targets.json, as in round 315). }
interface
uses
  Classes;
type
  { OSWMisc / OSWScene / XCliff class chain of the proxy grids: these classes are element types of
    the TXTerrainData grids, so only their published interface (TypeInfo) matters to this code }
  TOSWCadenceAbleComponent = class(TComponent)
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  end;

  TOSWUpdateAbleObject = class(TPersistent)
  end;

  TOSWCoordinates = class(TOSWUpdateAbleObject)
  end;

  TOSWBehaviours = class(TCollection)
  end;

  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWProgressEvent = procedure(Sender: TObject; const DeltaTime, NewTime: Double) of object;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FPosition: TOSWCoordinates;
    FDirection: TOSWCoordinates;
    FUp: TOSWCoordinates;
    FScaling: TOSWCoordinates;
    FVisible: Boolean;
    FShowAxes: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FOnProgress: TOSWProgressEvent;
    function dep_004CB5E4: Single;                       { GetPitchAngle }
    function dep_004CB5F4: Single;                       { GetTurnAngle }
    function dep_004CB604: Single;                       { GetRollAngle }
    procedure dep_004CB1B4(AValue: Single);              { SetPitchAngle }
    procedure dep_004CB374(AValue: Single);              { SetRollAngle }
    procedure dep_004CB524(AValue: Single);              { SetTurnAngle }
    procedure dep_004CB6C4(AValue: Boolean);             { SetShowAxes }
    procedure dep_004CB6D0(AValue: TOSWCoordinates);     { SetScaling }
    procedure dep_004CC340(AValue: TOSWCoordinates);     { SetPosition }
    procedure dep_004CC354(AValue: TOSWCoordinates);     { SetDirection }
    procedure dep_004CC37C(AValue: TOSWCoordinates);     { SetUp }
    procedure dep_004CC3B4(AValue: TOSWObjectsSorting);  { SetObjectsSorting }
    function dep_004CC3E4: TOSWBehaviours;               { GetBehaviours }
    procedure dep_004CC3CC(AValue: TOSWBehaviours);      { SetBehaviours }
  protected
    procedure SetVisible(AValue: Boolean); virtual;
  public
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write dep_004CC3B4 default osInherited;
    property Direction: TOSWCoordinates read FDirection write dep_004CC354;
    property PitchAngle: Single read dep_004CB5E4 write dep_004CB1B4;
    property Position: TOSWCoordinates read FPosition write dep_004CC340;
    property RollAngle: Single read dep_004CB604 write dep_004CB374;
    property Scale: TOSWCoordinates read FScaling write dep_004CB6D0;
    property ShowAxes: Boolean read FShowAxes write dep_004CB6C4 default False;
    property TurnAngle: Single read dep_004CB5F4 write dep_004CB524;
    property Up: TOSWCoordinates read FUp write dep_004CC37C;
    property Visible: Boolean read FVisible write SetVisible default True;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property Behaviours: TOSWBehaviours read dep_004CC3E4 write dep_004CC3CC stored False;
  end;

  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  private
    FMasterObject: TOSWBaseSceneObject;
    FProxyOptions: TOSWProxyObjectOptions;
    procedure dep_004CF338(AValue: TOSWBaseSceneObject); { SetMasterObject }
    procedure dep_004CF36C(AValue: TOSWProxyObjectOptions); { SetProxyOptions }
  published
    property MasterObject: TOSWBaseSceneObject read FMasterObject write dep_004CF338;
    property ProxyOptions: TOSWProxyObjectOptions read FProxyOptions write dep_004CF36C default [pooEffects, pooObjects, pooTransformation];
    property ObjectsSorting;
    property Direction;
    property PitchAngle;
    property Position;
    property RollAngle;
    property Scale;
    property ShowAxes;
    property TurnAngle;
    property Up;
    property Visible;
    property OnProgress;
    property Behaviours;
  end;

  { XCliff }
  TXCliffProxy = class(TOSWProxyObject)
  end;

  TXWaterManager = class(TPersistent)
  end;

  TXWaterProxy = class(TOSWBaseSceneObject)
  private
    FTerrain: TObject;
    FRayCastIntersected: Boolean;
    function dep_00851348: TXWaterManager;               { GetWaterManager }
    function dep_0085135C: Single;                       { GetWaterOffset }
  published
    property Terrain: TObject read FTerrain write FTerrain;
    property WaterManager: TXWaterManager read dep_00851348;
    property RayCastIntersected: Boolean read FRayCastIntersected write FRayCastIntersected;
    property WaterOffset: Single read dep_0085135C;
  end;

implementation

function TOSWBaseSceneObject.dep_004CB5E4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB5F4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB604: Single; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CB1B4(AValue: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB374(AValue: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB524(AValue: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB6C4(AValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB6D0(AValue: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC340(AValue: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC354(AValue: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC37C(AValue: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B4(AValue: TOSWObjectsSorting); begin end;
function TOSWBaseSceneObject.dep_004CC3E4: TOSWBehaviours; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC3CC(AValue: TOSWBehaviours); begin end;
procedure TOSWBaseSceneObject.SetVisible(AValue: Boolean); begin end;
procedure TOSWProxyObject.dep_004CF338(AValue: TOSWBaseSceneObject); begin end;
procedure TOSWProxyObject.dep_004CF36C(AValue: TOSWProxyObjectOptions); begin end;
function TXWaterProxy.dep_00851348: TXWaterManager; begin Result := nil; end;
function TXWaterProxy.dep_0085135C: Single; begin Result := 0; end;

end.
