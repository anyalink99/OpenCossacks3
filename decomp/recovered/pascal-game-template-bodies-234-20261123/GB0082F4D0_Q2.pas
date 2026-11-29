unit GB0082F4D0_Q2;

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

  { XTerrainData grid elements }
  TTile = record
    Material: Integer;
    Flag: Byte;
    Extra: record X, Y, Z, W: Single; end;
  end;
  TBlock = record
    A, B: Integer;
    Valid: Boolean;
  end;
  TCell = packed record
    A, B, C: Integer;
    Dirty: Boolean;
  end;

  { XTerrainData.TXTerrainData (VMT 0082DA18, 104 bytes) }
  TXTerrainData = class(TObject)
  private
    FWidth: Integer;                                     { 04 }
    FHeight: Integer;                                    { 08 }
    FBlockSize: Integer;                                 { 0C }
    F10: Integer;
    FTiles: array of array of TTile;                     { 14 }
    FHeights: array of array of Single;                  { 18 }
    FBlocks: array of array of TBlock;                   { 1C }
    FCells: array of array of TCell;                     { 20 }
    F24: Integer;
    F28: Integer;
    F2C: Integer;
    FCliffs: array of array of TXCliffProxy;             { 30 }
    FWaters: array of array of TXWaterProxy;             { 34 }
    procedure dep_00832758;                              { fires the change event }
    procedure dep_0082F260(AValue: Byte);
    procedure dep_0082F2F8(AValue: Byte);
    procedure dep_0082F3F8(AValue: Single);
    procedure dep_0082F490;
  public
    procedure SetSize(AWidth, AHeight: Integer);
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

procedure TXTerrainData.dep_00832758; begin end;
procedure TXTerrainData.dep_0082F260(AValue: Byte); begin end;
procedure TXTerrainData.dep_0082F2F8(AValue: Byte); begin end;
procedure TXTerrainData.dep_0082F3F8(AValue: Single); begin end;
procedure TXTerrainData.dep_0082F490; begin end;

procedure TXTerrainData.SetSize(AWidth, AHeight: Integer);
begin
  dep_00832758;
  FWidth := AWidth;
  FHeight := AHeight;
  SetLength(FTiles, FWidth, FHeight);
  SetLength(FHeights, FWidth + 1, FHeight + 1);
  SetLength(FBlocks, FWidth div FBlockSize + 1, FHeight div FBlockSize + 1);
  SetLength(FCells, FWidth, FHeight);
  SetLength(FCliffs, FWidth, FHeight);
  SetLength(FWaters, FWidth, FHeight);
  dep_0082F260(0);
  dep_0082F2F8(0);
  dep_0082F3F8(0);
  dep_0082F490;
end;

end.
