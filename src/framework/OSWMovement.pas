unit OSWMovement;

interface

uses Classes, OSWScene, OSWGeometry, OSWCollection, OSWObjects, OSWSpline, OSWMisc, OSWVectorTypes;

type
  TOSWPathNode = class(TCollectionItem) // @size $40
  public
    FPosition: TVector4f; // @offset $0C
    FScale: TVector4f; // @offset $1C
    FRotation: TVector4f; // @offset $2C
    FSpeed: Single; // @offset $3C
    procedure SetPositionCoordinate(Index: Integer; Value: Single); // @addr $604A40
    procedure SetRotationCoordinate(Index: Integer; Value: Single); // @addr $604A68
    procedure SetScaleCoordinate(Index: Integer; Value: Single); // @addr $604A90
    procedure SetSpeed(Value: Single); // @addr $604AB8
    constructor Create(Collection: TCollection); override; // @addr $6047A8
    destructor Destroy; override; // @addr $604854
    procedure WriteToFiler(Writer: TWriter); // @addr $60487C
    procedure ReadFromFiler(Reader: TReader); // @addr $604948
    procedure Assign(Source: TPersistent); override; // @addr $6049EC
    function GetDisplayName: AnsiString; override; // @addr $604AC8
    procedure SetPositionAsVector(const Value: TVector); // @unbound
    procedure SetRotationAsVector(const Value: TVector); // @unbound
    procedure SetScaleAsVector(const Value: TVector); // @unbound
    function PositionAsAddress: PSingle; // @unbound
    function RotationAsAddress: PSingle; // @unbound
    function ScaleAsAddress: PSingle; // @unbound
    procedure InitializeByObject(Obj: TOSWBaseSceneObject); // @unbound
    function EqualNode(aNode: TOSWPathNode): Boolean; // @unbound
    property PositionAsVector: TVector read FPosition write SetPositionAsVector;
    property RotationAsVector: TVector read FRotation write SetRotationAsVector;
    property ScaleAsVector: TVector read FScale write SetScaleAsVector;
  published
    property X: Single index 0 read FPosition[0] write SetPositionCoordinate;
    property Y: Single index 1 read FPosition[1] write SetPositionCoordinate;
    property Z: Single index 2 read FPosition[2] write SetPositionCoordinate;
    property PitchAngle: Single index 0 read FRotation[0] write SetRotationCoordinate;
    property TurnAngle: Single index 1 read FRotation[1] write SetRotationCoordinate;
    property RollAngle: Single index 2 read FRotation[2] write SetRotationCoordinate;
    property ScaleX: Single index 0 read FScale[0] write SetScaleCoordinate;
    property ScaleY: Single index 1 read FScale[1] write SetScaleCoordinate;
    property ScaleZ: Single index 2 read FScale[2] write SetScaleCoordinate;
    property Speed: Single read FSpeed write SetSpeed;
  end;

  TOSWMovementPath = class;

  TOSWPathNodes = class(TCollection) // @size $1C
  public
    FOwner: TOSWMovementPath; // @offset $18
    function GetItems(Index: Integer): TOSWPathNode; // @addr $604B34
    constructor Create(AOwner: TOSWMovementPath); // @addr $604AF0
    function GetOwner: TPersistent; override; // @addr $604B30 @dmt -1
    function Add: TOSWPathNode; // @addr $604B48
    procedure Delete(Index: Integer); // @addr $604B60
    procedure NotifyChange; virtual; // @addr $604B7C @slot $28
    procedure SetItems(index: Integer; const val: TOSWPathNode); // @unbound
    function FindItemID(ID: Integer): TOSWPathNode; // @unbound
    property Items[Index: Integer]: TOSWPathNode read GetItems write SetItems; default;
  end;

  TOSWMovementPath = class(TCollectionItem) // @size $5C
  public
    FPathLine: TOSWLines; // @offset $0C
    FShowPath: Boolean; // @offset $10
    FSplineMode: TLineSplineMode; // @offset $11
    FNodes: TOSWPathNodes; // @offset $14
    FStartTime: Double; // @offset $18
    FCurrentTime: Double; // @offset $20
    FEstimateTime: Double; // @offset $28
    FCurrentNode: TOSWPathNode; // @offset $30
    FInTravel: Boolean; // @offset $34
    FLooped: Boolean; // @offset $35
    FPathName: AnsiString; // @offset $38
    MotionSplineControl: TCubicSpline; // @offset $3C
    RotationSplineControl: TCubicSpline; // @offset $40
    ScaleSplineControl: TCubicSpline; // @offset $44
    FOnTravelStart: TNotifyEvent; // @offset $48
    FOnTravelStop: TNotifyEvent; // @offset $50
    FCurrentNodeIndex: Integer; // @offset $58
    procedure SetShowPath(Value: Boolean); // @addr $604F40
    procedure SetCurrentNodeIndex(Value: Integer); // @addr $60500C
    function GetNodeCount: Integer; // @addr $6057E8
    function PrevNode: Integer; // @addr $6050F0
    function NextNode: Integer; // @addr $605128
    procedure SetStartTime(Value: Double); // @addr $6057F4
    procedure SetPathSplineMode(Value: TLineSplineMode); // @addr $604EDC
    function AddNode: TOSWPathNode; overload; // @addr $60588C
    procedure ClearNodes; // @addr $604FD4
    function DeleteNode(Index: Integer): TOSWPathNode; overload; // @addr $605074
    constructor Create(Collection: TCollection); override; // @addr $604B88
    destructor Destroy; override; // @addr $604C28
    procedure WriteToFiler(Writer: TWriter); // @addr $604C74
    procedure ReadFromFiler(Reader: TReader); // @addr $604D7C
    procedure UpdatePathLine; // @addr $604EF8
    function NodeDistance(Node1, Node2: TOSWPathNode): Double; // @addr $605164
    procedure CalculateState(CurrentTime: Double); // @addr $60529C
    function CanTravel: Boolean; // @addr $6053D4
    procedure PreparePath; // @addr $605438
    procedure TravelPath(Start: Boolean); overload; // @addr $6056D8
    procedure TravelPath(Start: Boolean; StartTime: Double); overload; // @addr $6057C8 @identity TravelPathAt
    procedure Assign(Source: TPersistent); override; // @addr $605808
    function InsertNode(Node: TOSWPathNode; Index: Integer): TOSWPathNode; overload; // @unbound @identity InsertNodeFromNode
    function InsertNode(Index: Integer): TOSWPathNode; overload; // @unbound @identity InsertNodeAt
    function AddNodeFromObject(Obj: TOSWBaseSceneObject): TOSWPathNode; // @unbound
    function InsertNodeFromObject(Obj: TOSWBaseSceneObject; Index: Integer): TOSWPathNode; // @unbound
    function DeleteNode(Node: TOSWPathNode): TOSWPathNode; overload; // @unbound @identity DeleteNodeFromNode
    function AddNode(Node: TOSWPathNode): TOSWPathNode; overload; // @unbound @identity AddNodeFromNode
    property CurrentNodeIndex: Integer read FCurrentNodeIndex write SetCurrentNodeIndex;
    property OnTravelStart: TNotifyEvent read FOnTravelStart write FOnTravelStart;
    property OnTravelStop: TNotifyEvent read FOnTravelStop write FOnTravelStop;
  published
    property Name: AnsiString read FPathName write FPathName;
    property PathSplineMode: TLineSplineMode read FSplineMode write SetPathSplineMode;
    property StartTime: Double read FStartTime write SetStartTime;
    property EstimateTime: Double read FEstimateTime;
    property Looped: Boolean read FLooped write FLooped;
    property Nodes: TOSWPathNodes read FNodes;
    property ShowPath: Boolean read FShowPath write SetShowPath;
  end;

  TOSWMovement = class;

  TOSWMovementPaths = class(TCollection) // @size $1C
  public
    FOwner: TOSWBehaviour; // @offset $18
    function GetItems(Index: Integer): TOSWMovementPath; // @addr $60590C
    constructor Create(AOwner: TOSWMovement); // @addr $6058C8
    function GetOwner: TPersistent; override; // @addr $605908 @dmt -1
    function Add: TOSWMovementPath; // @addr $605920
    procedure Delete(Index: Integer); // @addr $605938
    procedure NotifyChange; virtual; // @addr $605954 @slot $28
    procedure SetItems(index: Integer; const val: TOSWMovementPath); // @unbound
    function FindItemID(ID: Integer): TOSWMovementPath; // @unbound
    property Items[Index: Integer]: TOSWMovementPath read GetItems write SetItems; default;
  end;

  TPathTravelStartEvent = procedure(Sender: TObject; Path: TOSWMovementPath) of object;
  TPathTravelStopEvent = procedure(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean) of object;

  TOSWMovement = class(TOSWBehaviour) // @size $30
  protected
    FPaths: TOSWMovementPaths; // @offset $0C
    FAutoStartNextPath: Boolean; // @offset $10
    FActivePathIndex: Integer; // @offset $14
    FOnAllPathTravelledOver: TNotifyEvent; // @offset $18
    FOnPathTravelStart: TPathTravelStartEvent; // @offset $20
    FOnPathTravelStop: TPathTravelStopEvent; // @offset $28
  public
    function GetPathCount: Integer; // @addr $605D68
    function NextPath: Integer; // @addr $605C8C
    function PrevPath: Integer; // @addr $605CA0
    function FirstPath: Integer; // @addr $605CCC
    function LastPath: Integer; // @addr $605CE8
    procedure StartPathTravel(Value: Double); overload; // @addr $605E48 @identity StartPathTravelAt
    procedure SetActivePathIndex(Value: Integer); // @addr $605C44
    procedure StartPathTravel; overload; // @addr $605E80
    procedure StopPathTravel; // @addr $605EB0
    function AddPath: TOSWMovementPath; overload; // @addr $605B94
    procedure ClearPaths; // @addr $605B08
    function DeletePath: TOSWMovementPath; overload; // @addr $605BB8 @identity DeleteActivePath
    function DeletePath(Index: Integer): TOSWMovementPath; overload; // @addr $605BC4
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6059F8 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $605A98 @slot $14
    procedure Assign(Source: TPersistent); override; // @addr $605D74
    constructor Create(AOwner: TOSWCollection); override; // @addr $605958
    destructor Destroy; override; // @addr $6059C4
    procedure PathTravelStart(Sender: TObject); // @addr $605B1C
    procedure PathTravelStop(Sender: TObject); // @addr $605B34
    function GetActivePath: TOSWMovementPath; // @addr $605D08
    procedure SetActivePath(Value: TOSWMovementPath); // @addr $605D20
    class function FriendlyName: AnsiString; override; // @addr $605DD8
    class function FriendlyDescription: AnsiString; override; // @addr $605E08
    class function UniqueItem: Boolean; override; // @addr $605E44
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $605EDC
    function AddPath(aObject: TOSWBaseSceneObject): TOSWMovementPath; overload; // @unbound @identity AddPathFromObject
    function AddPath(Path: TOSWMovementPath): TOSWMovementPath; overload; // @unbound @identity AddPathFromPath
    function DeletePath(Path: TOSWMovementPath): TOSWMovementPath; overload; // @unbound @identity DeletePathFromPath
  published
    property Paths: TOSWMovementPaths read FPaths;
    property AutoStartNextPath: Boolean read FAutoStartNextPath write FAutoStartNextPath;
    property ActivePathIndex: Integer read FActivePathIndex write SetActivePathIndex;
    property ActivePath: TOSWMovementPath read GetActivePath write SetActivePath;
  end;
function GetMovement(Behaviours: TOSWBehaviours): TOSWMovement; overload; // @unbound @identity GetMovementInCollection
function GetMovement(Obj: TOSWBaseSceneObject): TOSWMovement; overload; // @unbound
function GetOrCreateMovement(Behaviours: TOSWBehaviours): TOSWMovement; overload; // @unbound @identity GetOrCreateMovementInCollection
function GetOrCreateMovement(Obj: TOSWBaseSceneObject): TOSWMovement; overload; // @unbound
procedure StartAllMovements(Scene: TOSWScene; StartCamerasMove, StartObjectsMove: Boolean); // @unbound
procedure StopAllMovements(Scene: TOSWScene; StopCamerasMove, StopObjectsMove: Boolean); // @unbound


implementation

// @unit-initialization $605FBC
// @unit-finalization $605F80

uses SysUtils, OSWCadencer;

{ @routine $6047A8 TOSWPathNode_Create }
constructor TOSWPathNode.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FPosition := VectorMake(0, 0, 0, 1);
  FRotation := VectorMake(0, 0, 0, 1);
  FScale    := VectorMake(1, 1, 1, 1);
  FSpeed    := 0;
end;
{ @end $6047A8 }

{ @routine $604854 TOSWPathNode_Destroy }
destructor TOSWPathNode.Destroy;
begin
  inherited Destroy;
end;
{ @end $604854 }

procedure TOSWPathNode.SetPositionAsVector(const Value: TVector);
begin
  FPosition := Value;
  (Collection as TOSWPathNodes).NotifyChange;
end;

procedure TOSWPathNode.SetRotationAsVector(const Value: TVector);
begin
  FRotation := Value;
  (Collection as TOSWPathNodes).NotifyChange;
end;

procedure TOSWPathNode.SetScaleAsVector(const Value: TVector);
begin
  FScale := Value;
  (Collection as TOSWPathNodes).NotifyChange;
end;

function TOSWPathNode.PositionAsAddress: PSingle;
begin
  Result := @FPosition;
end;

function TOSWPathNode.RotationAsAddress: PSingle;
begin
  Result := @FRotation;
end;

function TOSWPathNode.ScaleAsAddress: PSingle;
begin
  Result := @FScale;
end;

{ @routine $60487C TOSWPathNode_WriteToFiler }
procedure TOSWPathNode.WriteToFiler(writer : TWriter);
var
  WriteStuff: boolean;
begin
  with Writer do
  begin
    WriteInteger(0);
    WriteStuff := not (VectorEquals(FPosition, NullHmgPoint) and VectorEquals(FRotation, NullHmgPoint)
      and VectorEquals(FScale, VectorMake(1, 1, 1, 0)) and (FSpeed=0));
    WriteBoolean(writeStuff);
    if WriteStuff then
    begin
      Write(FPosition, sizeof(FPosition));
      Write(FRotation, sizeof(FRotation));
      Write(FScale, sizeof(FScale));
      WriteFloat(FSpeed);
    end;
  end;
end;
{ @end $60487C }

{ @routine $604948 TOSWPathNode_ReadFromFiler }
procedure TOSWPathNode.ReadFromFiler(reader : TReader);
begin
  with Reader do
  begin
    ReadInteger;
    if ReadBoolean then
    begin
      Read(FPosition, sizeof(FPosition));
      Read(FRotation, sizeof(FRotation));
      Read(FScale, sizeof(FScale));
      FSpeed := ReadFloat;
    end else
    begin
      FPosition := NullHmgPoint;
      FRotation := NullHmgPoint;
      FScale := VectorMake(1, 1, 1, 1);
      FSpeed := 0;
    end;
  end;
end;
{ @end $604948 }

procedure TOSWPathNode.InitializeByObject(Obj: TOSWBaseSceneObject);
begin
  if Assigned(Obj) then
  begin
    FPosition := Obj.Position.AsVector;
    FScale := Obj.Scale.AsVector;
    FRotation := Obj.FRotation.AsVector;
  end;
end;

{ @routine $6049EC TOSWPathNode_Assign }
procedure TOSWPathNode.Assign(Source: TPersistent);
begin
  if Source is TOSWPathNode then
  begin
    FPosition := TOSWPathNode(Source).FPosition;
    FRotation := TOSWPathNode(Source).FRotation;
    FScale    := TOSWPathNode(Source).FScale;
    FSpeed    := TOSWPathNode(Source).FSpeed;
  end else
    inherited Assign(Source);
end;
{ @end $6049EC }

function TOSWPathNode.EqualNode(aNode: TOSWPathNode): Boolean;
begin
  Result := (VectorEquals(FPosition, aNode.FPosition)) and
    (VectorEquals(FRotation, aNode.FRotation)) and
    (VectorEquals(FScale, aNode.FScale));
end;

{ @routine $604A40 TOSWPathNode_SetPositionCoordinate }
procedure TOSWPathNode.SetPositionCoordinate(Index: integer; Value: Single);
begin
  FPosition[Index] := Value;
    (Collection as TOSWPathNodes).NotifyChange;
end;
{ @end $604A40 }

{ @routine $604A68 TOSWPathNode_SetRotationCoordinate }
procedure TOSWPathNode.SetRotationCoordinate(Index: integer; Value: Single);
begin
  FRotation[Index] := Value;
    (Collection as TOSWPathNodes).NotifyChange;
end;
{ @end $604A68 }

{ @routine $604A90 TOSWPathNode_SetScaleCoordinate }
procedure TOSWPathNode.SetScaleCoordinate(Index: integer; Value: Single);
begin
  FScale[Index] := Value;
    (Collection as TOSWPathNodes).NotifyChange;
end;
{ @end $604A90 }

{ @routine $604AB8 TOSWPathNode_SetSpeed }
procedure TOSWPathNode.SetSpeed(Value: single);
begin
  FSpeed := Value;
end;
{ @end $604AB8 }

{ @routine $604AC8 TOSWPathNode_GetDisplayName }
function TOSWPathNode.GetDisplayName: AnsiString;
begin
  Result := 'PathNode';
end;
{ @end $604AC8 }

{ @routine $604AF0 TOSWPathNodes_Create }
constructor TOSWPathNodes.Create(aOwner: TOSWMovementPath);
begin
  FOwner := aOwner;
  inherited Create(TOSWPathNode);
end;
{ @end $604AF0 }

{ @routine $604B30 TOSWPathNodes_GetOwner }
function TOSWPathNodes.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $604B30 }

procedure TOSWPathNodes.SetItems(index: Integer; const val: TOSWPathNode);
begin
  inherited Items[index] := val;
end;

{ @routine $604B34 TOSWPathNodes_GetItems }
function TOSWPathNodes.GetItems(index: integer): TOSWPathNode;
begin
  Result := TOSWPathNode(inherited Items[index]);
end;
{ @end $604B34 }

{ @routine $604B48 TOSWPathNodes_Add }
function TOSWPathNodes.Add: TOSWPathNode;
begin
  Result := (inherited Add) as TOSWPathNode;
end;
{ @end $604B48 }

function TOSWPathNodes.FindItemID(ID: Integer): TOSWPathNode;
begin
  Result := (inherited FindItemID(ID)) as TOSWPathNode;
end;

{ @routine $604B60 TOSWPathNodes_Delete }
procedure TOSWPathNodes.Delete(index: integer);
var
  item: TCollectionItem;
begin
  item := inherited Items[index];
  item.Collection := nil;
  item.Free;
end;
{ @end $604B60 }

{ @routine $604B7C TOSWPathNodes_NotifyChange }
procedure TOSWPathNodes.NotifyChange;
begin
  (FOwner as TOSWMovementPath).UpdatePathLine;
end;
{ @end $604B7C }

{ @routine $604B88 TOSWMovementPath_Create }
constructor TOSWMovementPath.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FNodes := TOSWPathNodes.Create(Self);
  FStartTime := 0;
  FCurrentTime := 0;
  FEstimateTime := 0;
  FInTravel := False;
  FOnTravelStart := nil;
  FOnTravelStop := nil;
  FLooped := False;
  FCurrentNodeIndex := -1;
  FCurrentNode := nil;
  MotionSplineControl := nil;
  RotationSplineControl := nil;
  ScaleSplineControl := nil;
  FShowPath := False;
  FPathLine := nil;
  FSplineMode := lsmCubicSpline;
end;
{ @end $604B88 }

{ @routine $604C28 TOSWMovementPath_Destroy }
destructor TOSWMovementPath.Destroy;
begin
  ClearNodes;
  FNodes.Free;
  FreeAndNil(MotionSplineControl);
  FreeAndNil(RotationSplineControl);
  FreeAndNil(ScaleSplineControl);
  inherited Destroy;
end;
{ @end $604C28 }

{ @routine $604C74 TOSWMovementPath_WriteToFiler }
procedure TOSWMovementPath.WriteToFiler(Writer: TWriter);
var
  WriteStuff: Boolean;
  I: Integer;
begin
  with Writer do
  begin
    WriteInteger(0);
    WriteStuff := (FNodes.Count > 0) or FLooped or (FCurrentNodeIndex <> -1)
      or FShowPath or (FSplineMode <> lsmCubicSpline);
    WriteBoolean(WriteStuff);
    if WriteStuff then
    begin
      WriteString(FPathName);
      WriteFloat(FStartTime);
      WriteFloat(FCurrentTime);
      WriteFloat(FEstimateTime);
      WriteBoolean(FInTravel);
      WriteBoolean(FLooped);
      WriteInteger(FCurrentNodeIndex);
      Write(FSplineMode, SizeOf(FSplineMode));
      WriteInteger(FNodes.Count);
      for I := 0 to FNodes.Count - 1 do
        FNodes[I].WriteToFiler(Writer);
      WriteBoolean(FShowPath);
    end;
  end;
end;
{ @end $604C74 }

{ @routine $604D7C TOSWMovementPath_ReadFromFiler }
procedure TOSWMovementPath.ReadFromFiler(Reader: TReader);
var
  I, Count: Integer;
  Node: TOSWPathNode;
  Obj: TOSWBaseSceneObject;
  Elapsed: Double;
begin
  ClearNodes;
  with Reader do
  begin
    ReadInteger;
    if ReadBoolean then
    begin
      FPathName := ReadString;
      FStartTime := ReadFloat;
      FCurrentTime := ReadFloat;
      if Assigned(TOSWMovementPaths(Collection).FOwner.FOwner) then
        Obj := TOSWBaseSceneObject(TOSWMovementPaths(Collection).FOwner.FOwner.Owner)
      else
        Obj := nil;
      if Assigned(Obj) then
      begin
        Elapsed := FCurrentTime - FStartTime;
        FCurrentTime := TOSWCadencer(Obj.Scene.Cadencer).CurrentTime;
        FStartTime := FCurrentTime - Elapsed;
      end;
      FEstimateTime := ReadFloat;
      FInTravel := ReadBoolean;
      FLooped := ReadBoolean;
      FCurrentNodeIndex := ReadInteger;
      Read(FSplineMode, SizeOf(FSplineMode));
      Count := ReadInteger;
      for I := 0 to Count - 1 do
      begin
        Node := AddNode;
        Node.ReadFromFiler(Reader);
      end;
      PreparePath;
      CurrentNodeIndex := FCurrentNodeIndex;
      SetShowPath(ReadBoolean);
    end
    else
    begin
      FLooped := False;
      FCurrentNodeIndex := -1;
      FShowPath := False;
      FSplineMode := lsmCubicSpline;
    end;
  end;
  UpdatePathLine;
end;
{ @end $604D7C }

{ @routine $604EDC TOSWMovementPath_SetPathSplineMode }
procedure TOSWMovementPath.SetPathSplineMode(Value: TLineSplineMode);
begin
  if Value<>FSplineMode then
  begin
    FSplineMode := Value;
    if FShowPath then
      FPathLine.SetSplineMode(FSplineMode);
  end;
end;
{ @end $604EDC }

{ @routine $604EF8 TOSWMovementPath_UpdatePathLine }
procedure TOSWMovementPath.UpdatePathLine;
var
  I: Integer;
  Node: TOSWPathNode;
begin
  if FShowPath then
  begin
    FPathLine.Nodes.Clear;
    for I:=0 to Nodes.Count-1 do
    begin
      Node := Nodes.Items[I];
      FPathLine.AddNode(Node.FPosition);
    end;
  end;
end;
{ @end $604EF8 }

{ @routine $604F40 TOSWMovementPath_SetShowPath }
procedure TOSWMovementPath.SetShowPath(Value: Boolean);
var
  OwnerObj: TOSWBaseSceneObject;
  LineObj: TOSWLines;
begin
  if FShowPath<>Value then
  begin
    FShowPath := Value;

    OwnerObj := (Collection as TOSWMovementPaths).FOwner.FOwner.Owner as TOSWBaseSceneObject;
    if FShowPath then
    begin

      LineObj := OwnerObj.Scene.Objects.AddNewChild(TOSWLines) as TOSWLines;

      FPathLine := LineObj;
      FPathLine.SetSplineMode(FSplineMode);

      UpdatePathLine;
    end else
    begin
      OwnerObj.Scene.Objects.Remove(FPathLine, False);
      FPathLine.free;
      FPathLine := nil;
    end;
  end;
end;
{ @end $604F40 }

{ @routine $604FD4 TOSWMovementPath_ClearNodes }
procedure TOSWMovementPath.ClearNodes;
begin
  TravelPath(False);
  FNodes.Clear;
  if Assigned(FCurrentNode) then
  begin
    FCurrentNode.Free;
    FCurrentNode := nil;
  end;
  FCurrentNodeIndex := -1;
  UpdatePathLine;
end;
{ @end $604FD4 }

{ @routine $60500C TOSWMovementPath_SetCurrentNodeIndex }
procedure TOSWMovementPath.SetCurrentNodeIndex(Value: integer);
begin
  if FNodes.Count = 0 then
  begin
    FCurrentNodeIndex := -1;
    exit;
  end;
  if (FInTravel) or (Value > FNodes.Count - 1) or (Value < 0) then
    exit
  else
  begin
    FCurrentNodeIndex := Value;
    if not Assigned(FCurrentNode) then
      FCurrentNode := TOSWPathNode.Create(nil);
    FCurrentNode.Assign(Nodes[FCurrentNodeIndex]);
  end;
end;
{ @end $60500C }

function TOSWMovementPath.InsertNode(Node: TOSWPathNode; Index: Integer): TOSWPathNode; // @identity InsertNodeFromNode
var
  N: TOSWPathNode;
begin
  Result := nil;
  if FInTravel then
    exit;
  if (Assigned(Node)) and (Assigned(Nodes[Index])) then
  begin
    N := TOSWPathNode(FNodes.Insert(Index));
    if Index > 0 then
      N.Assign(Nodes[Index - 1]);
  end
  else
    N := FNodes.Add;
  Result := N;
  UpdatePathLine;
end;

function TOSWMovementPath.InsertNode(Index: Integer): TOSWPathNode; // @identity InsertNodeAt
var
  N: TOSWPathNode;
begin
  Result := nil;
  if FInTravel then
    exit;
  if (Assigned(Nodes[Index])) then
  begin
    N := TOSWPathNode(FNodes.Insert(Index));
    if Index > 0 then
      N.Assign(Nodes[Index - 1]);
    Result := N;
  end
  else
    Result := AddNode;
  UpdatePathLine;
end;

function TOSWMovementPath.AddNodeFromObject(Obj: TOSWBaseSceneObject): TOSWPathNode;
begin
  Result := nil;
  if (FInTravel) or (not Assigned(Obj)) then
    exit;
  Result := AddNode;
  Result.FPosition := Obj.Position.AsVector;
  Result.FScale := Obj.Scale.AsVector;
  Result.FRotation := Obj.FRotation.AsVector;
  UpdatePathLine;
end;

function TOSWMovementPath.InsertNodeFromObject(Obj: TOSWBaseSceneObject; Index: Integer): TOSWPathNode;
var
  N: TOSWPathNode;
begin
  Result := nil;
  if (FInTravel) or (not Assigned(Obj)) then
    exit;
  N := InsertNode(Index);
  N.FPosition := Obj.Position.AsVector;
  N.FScale := Obj.Scale.AsVector;
  N.FRotation := Obj.FRotation.AsVector;
  Result := N;
  UpdatePathLine;
end;

{ @routine $605074 TOSWMovementPath_DeleteNode }
function TOSWMovementPath.DeleteNode(Index: integer): TOSWPathNode;
var
  Node: TOSWPathNode;
begin
  Result := nil;

  if FInTravel then
    exit;
  Node := Nodes[Index];
  if Assigned(Node) then
  begin
    FNodes.Delete(Index);
    if FCurrentNodeIndex < 0 then
      exit;
    if (Index =0) then
    begin
      if FNodes.Count > 0 then
        FCurrentNodeIndex := 0
      else
        FCurrentNodeIndex := -1;
    end
    else
    begin

      if Index =FNodes.Count then
        FCurrentNodeIndex := Index -1
      else
        FCurrentNodeIndex := Index;
    end;
    Result := Nodes[FCurrentNodeIndex];
  end;
  UpdatePathLine;
end;
{ @end $605074 }

function TOSWMovementPath.DeleteNode(Node: TOSWPathNode): TOSWPathNode; // @identity DeleteNodeFromNode
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FNodes.Count - 1 do
  begin
    if Node = Nodes[I] then
    begin
      Result := DeleteNode(I);
      break;
    end;
  end;
  UpdatePathLine;
end;

{ @routine $6050F0 TOSWMovementPath_PrevNode }
function TOSWMovementPath.PrevNode: integer;
begin
  Result := FCurrentNodeIndex;
  if FNodes.Count = 0 then
    exit;
  Dec(FCurrentNodeIndex);
  if (FCurrentNodeIndex < 0) then
    FCurrentNodeIndex := 0
  else

    CurrentNodeIndex := FCurrentNodeIndex;
  Result             := FCurrentNodeIndex;
end;
{ @end $6050F0 }

{ @routine $605128 TOSWMovementPath_NextNode }
function TOSWMovementPath.NextNode: integer;
begin
  Result := FCurrentNodeIndex;
  if FNodes.Count = 0 then
    exit;
  Inc(FCurrentNodeIndex);
  if (FCurrentNodeIndex = FNodes.Count) then
    Dec(FCurrentNodeIndex)
  else

    CurrentNodeIndex := FCurrentNodeIndex;
  Result             := FCurrentNodeIndex;
end;
{ @end $605128 }

{ @routine $605164 TOSWMovementPath_NodeDistance }
function TOSWMovementPath.NodeDistance(Node1, Node2: TOSWPathNode): double;
var
  Vector: TVector;
begin
  Vector := VectorSubtract(Node1.FPosition, Node2.FPosition);
  Result := VectorLength(Vector);
end;
{ @end $605164 }

{ @routine $60529C TOSWMovementPath_CalculateState }
procedure TOSWMovementPath.CalculateState(CurrentTime: Double);
var
  I: Integer;
  SumTime: Double;
  L: Single;
  Interpolated: Boolean;
  T: Double;
  // @nested $605194 Interpolation
  procedure Interpolation(ReturnNode: TOSWPathNode; Time1, Time2: Double; Index: Integer); // @addr $605194
  var
    Ratio: Double;
    X, Y, Z, P, Turn, R, SX, SY, SZ: Single;
  begin
    Ratio := Time2 / Time1 + Index;
    if Assigned(MotionSplineControl) then MotionSplineControl.SplineXYZ(Ratio, X, Y, Z);
    if Assigned(RotationSplineControl) then RotationSplineControl.SplineXYZ(Ratio, P, Turn, R);
    if Assigned(ScaleSplineControl) then ScaleSplineControl.SplineXYZ(Ratio, SX, SY, SZ);
    if Assigned(ReturnNode) then
    begin
      ReturnNode.FPosition := VectorMake(X, Y, Z, 1);
      ReturnNode.FRotation := VectorMake(P, Turn, R, 1);
      ReturnNode.FScale := VectorMake(SX, SY, SZ, 1);
    end;
  end;
begin
  I := 1;
  if (FStartTime = 0) or (FStartTime > CurrentTime) then FStartTime := CurrentTime;
  FCurrentTime := CurrentTime;
  SumTime := FStartTime;
  Interpolated := False;
  while I < FNodes.Count do
  begin
    L := NodeDistance(Nodes[I], Nodes[I - 1]);
    T := L / Nodes[I - 1].FSpeed;
    if SumTime + T >= CurrentTime then
    begin
      Interpolation(FCurrentNode, T, CurrentTime - SumTime, I - 1);
      Interpolated := True;
      Break;
    end
    else
    begin
      Inc(I);
      SumTime := SumTime + T;
    end;
  end;
  if not Interpolated then
  begin
    Interpolation(FCurrentNode, 1.0, 0.0, FNodes.Count - 1);
    TravelPath(False);
  end;
end;
{ @end $60529C }

{ @routine $6053D4 TOSWMovementPath_CanTravel }
function TOSWMovementPath.CanTravel: boolean;
var
  I: integer;
begin
  Result := True;
  if FNodes.Count < 2 then
  begin
    Result := False;
    exit;
  end;
  for I := 0 to FNodes.Count - 1 do
    if Abs(Nodes[I].FSpeed) < 0.01 then
    begin
      Result := False;
      break;
    end;
end;
{ @end $6053D4 }

{ @routine $605438 TOSWMovementPath_PreparePath }
procedure TOSWMovementPath.PreparePath;
var
  X, Y, Z, P, T, R, SX, SY, SZ: PFloatVector;
  I: Integer;
begin
  GetMem(X, SizeOf(Single) * FNodes.Count);
  GetMem(Y, SizeOf(Single) * FNodes.Count);
  GetMem(Z, SizeOf(Single) * FNodes.Count);
  GetMem(P, SizeOf(Single) * FNodes.Count);
  GetMem(T, SizeOf(Single) * FNodes.Count);
  GetMem(R, SizeOf(Single) * FNodes.Count);
  GetMem(SX, SizeOf(Single) * FNodes.Count);
  GetMem(SY, SizeOf(Single) * FNodes.Count);
  GetMem(SZ, SizeOf(Single) * FNodes.Count);
  for I := 0 to FNodes.Count - 1 do
  begin
    X[I] := Nodes[I].FPosition[0];
    Y[I] := Nodes[I].FPosition[1];
    Z[I] := Nodes[I].FPosition[2];
    P[I] := Nodes[I].FRotation[0];
    T[I] := Nodes[I].FRotation[1];
    R[I] := Nodes[I].FRotation[2];
    SX[I] := Nodes[I].FScale[0];
    SY[I] := Nodes[I].FScale[1];
    SZ[I] := Nodes[I].FScale[2];
  end;
  FreeAndNil(MotionSplineControl);
  FreeAndNil(RotationSplineControl);
  FreeAndNil(ScaleSplineControl);
  MotionSplineControl := TCubicSpline.Create(X, Y, Z, nil, FNodes.Count);
  RotationSplineControl := TCubicSpline.Create(P, T, R, nil, FNodes.Count);
  ScaleSplineControl := TCubicSpline.Create(SX, SY, SZ, nil, FNodes.Count);
  FreeMem(X);
  FreeMem(Y);
  FreeMem(Z);
  FreeMem(P);
  FreeMem(T);
  FreeMem(R);
  FreeMem(SX);
  FreeMem(SY);
  FreeMem(SZ);
  FreeAndNil(FCurrentNode);
  FCurrentNode := TOSWPathNode.Create(nil);
  FCurrentNode.Assign(Nodes[0]);
  FCurrentNodeIndex := -1;
end;
{ @end $605438 }

{ @routine $6056D8 TOSWMovementPath_TravelPath }
procedure TOSWMovementPath.TravelPath(Start: Boolean);
var
  I: Integer;
begin
  if (FInTravel = Start) or (FNodes.Count = 0) then Exit;
  if Start and not CanTravel then Exit;
  FInTravel := Start;
  if FInTravel then
  begin
    PreparePath;
    FEstimateTime := 0;
    for I := 1 to FNodes.Count - 1 do
      FEstimateTime := FEstimateTime + NodeDistance(Nodes[I], Nodes[I - 1]) / Nodes[I - 1].FSpeed;
    if Assigned(FOnTravelStart) then FOnTravelStart(Self);
  end
  else
  begin
    FreeAndNil(MotionSplineControl);
    FreeAndNil(RotationSplineControl);
    FreeAndNil(ScaleSplineControl);
    if Assigned(FOnTravelStop) then FOnTravelStop(Self);
  end;
end;
{ @end $6056D8 }

{ @routine $6057C8 TOSWMovementPath_TravelPathAt }
procedure TOSWMovementPath.TravelPath(Start: Boolean; StartTime: Double); // @identity TravelPathAt
begin
  if FInTravel = Start then Exit;
  FStartTime := StartTime;
  TravelPath(Start);
end;
{ @end $6057C8 }

{ @routine $6057E8 TOSWMovementPath_GetNodeCount }
function TOSWMovementPath.GetNodeCount: integer;
begin
  Result := FNodes.Count;
end;
{ @end $6057E8 }

{ @routine $6057F4 TOSWMovementPath_SetStartTime }
procedure TOSWMovementPath.SetStartTime(Value: double);
begin
  FStartTime := Value;
end;
{ @end $6057F4 }

{ @routine $605808 TOSWMovementPath_Assign }
procedure TOSWMovementPath.Assign(Source: TPersistent);
var
  I: integer;
begin
  if Source is TOSWMovementPath then
  begin
    ClearNodes;
    for I := 0 to TOSWMovementPath(Source).GetNodeCount - 1 do
    begin
      AddNode;
      Nodes[I].Assign(TOSWMovementPath(Source).Nodes[I]);
      FStartTime := TOSWMovementPath(Source).FStartTime;
      FCurrentTime := TOSWMovementPath(Source).FCurrentTime;

      FLooped := TOSWMovementPath(Source).FLooped;
    end;
  end;
end;
{ @end $605808 }

{ @routine $60588C TOSWMovementPath_AddNode }
function TOSWMovementPath.AddNode: TOSWPathNode;
var
  Node: TOSWPathNode;
  I:    integer;
begin

  Node := FNodes.Add;
  I    := FNodes.Count;
  if I > 1 then
    Node.Assign(Nodes[I - 2]);
  Result := Node;
end;
{ @end $60588C }

function TOSWMovementPath.AddNode(Node: TOSWPathNode): TOSWPathNode; // @identity AddNodeFromNode
begin
  Result := AddNode;
  if Assigned(Node) then
    Result.Assign(Node);
end;

{ @routine $6058C8 TOSWMovementPaths_Create }
constructor TOSWMovementPaths.Create(aOwner: TOSWMovement);
begin
  FOwner := aOwner;
  inherited Create(TOSWMovementPath);
end;
{ @end $6058C8 }

procedure TOSWMovementPaths.SetItems(index: Integer; const val: TOSWMovementPath);
begin
  inherited Items[index] := val;
end;

{ @routine $605908 TOSWMovementPaths_GetOwner }
function TOSWMovementPaths.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $605908 }

{ @routine $60590C TOSWMovementPaths_GetItems }
function TOSWMovementPaths.GetItems(index: integer): TOSWMovementPath;
begin
  Result := TOSWMovementPath(inherited Items[index]);
end;
{ @end $60590C }

{ @routine $605920 TOSWMovementPaths_Add }
function TOSWMovementPaths.Add: TOSWMovementPath;
begin
  Result := (inherited Add) as TOSWMovementPath;
end;
{ @end $605920 }

function TOSWMovementPaths.FindItemID(ID: Integer): TOSWMovementPath;
begin
  Result := (inherited FindItemID(ID)) as TOSWMovementPath;
end;

{ @routine $605938 TOSWMovementPaths_Delete }
procedure TOSWMovementPaths.Delete(index: integer);
var
  item: TCollectionItem;
begin
  item := inherited Items[index];
  item.Collection := nil;
  item.Free;
end;
{ @end $605938 }

{ @routine $605954 TOSWMovementPaths_NotifyChange }
procedure TOSWMovementPaths.NotifyChange;
begin

end;
{ @end $605954 }

{ @routine $605958 TOSWMovement_Create }
constructor TOSWMovement.Create(aOwner: TOSWCollection);
begin
  inherited Create(aOwner);
  FPaths           := TOSWMovementPaths.Create(Self);
  FAutoStartNextPath := True;
  FActivePathIndex := -1;
  FOnAllPathTravelledOver := nil;
  FOnPathTravelStart := nil;
  FOnPathTravelStop := nil;
end;
{ @end $605958 }

{ @routine $6059C4 TOSWMovement_Destroy }
destructor TOSWMovement.Destroy;
begin
  ClearPaths;
  FPaths.Free;
  inherited Destroy;
end;
{ @end $6059C4 }

{ @routine $6059F8 TOSWMovement_WriteToFiler }
procedure TOSWMovement.WriteToFiler(writer : TWriter);
var
  WriteStuff: boolean;
  I: Integer;
begin
  inherited;
  with Writer do
  begin
    WriteInteger(0);
    WriteStuff := (FPaths.Count>0) or (not FAutoStartNextPath) or (FActivePathIndex<>-1);
    WriteBoolean(WriteStuff);
    if WriteStuff then
    begin
      WriteBoolean(FAutoStartNextPath);
      WriteInteger(FActivePathIndex);

      WriteInteger(FPaths.Count);
      for I:=0 to FPaths.Count-1 do
        FPaths.Items[I].WriteToFiler(Writer);
    end;
  end;
end;
{ @end $6059F8 }

{ @routine $605A98 TOSWMovement_ReadFromFiler }
procedure TOSWMovement.ReadFromFiler(reader : TReader);
var
  I: Integer;
  Count: Integer;
  Path: TOSWMovementPath;
begin
  inherited;
  ClearPaths;
  with Reader do
  begin
    ReadInteger;
    if ReadBoolean then
    begin
      FAutoStartNextPath := ReadBoolean;
      FActivePathIndex := ReadInteger;

      Count := ReadInteger;
      for I:=0 to Count-1 do
      begin
        Path := AddPath;
        Path.ReadFromFiler(Reader);
      end;
    end else
    begin
      FAutoStartNextPath := True;
      FActivePathIndex := -1;
    end;
  end;
end;
{ @end $605A98 }

{ @routine $605B08 TOSWMovement_ClearPaths }
procedure TOSWMovement.ClearPaths;
begin
  FPaths.Clear;
  FActivePathIndex := -1;
end;
{ @end $605B08 }

{ @routine $605B1C TOSWMovement_PathTravelStart }
procedure TOSWMovement.PathTravelStart(Sender: TObject);
begin
  if Assigned(FOnPathTravelStart) then
    FOnPathTravelStart(Self, TOSWMovementPath(Sender));
end;
{ @end $605B1C }

{ @routine $605B34 TOSWMovement_PathTravelStop }
procedure TOSWMovement.PathTravelStop(Sender: TObject);
begin
  if Assigned(FOnPathTravelStop) then
    FOnPathTravelStop(Self, TOSWMovementPath(Sender), TOSWMovementPath(Sender).FLooped);
  if TOSWMovementPath(Sender).FLooped then
  begin

    StartPathTravel;
  end
  else if (FActivePathIndex = FPaths.Count - 1) then
  begin
    if (Assigned(FOnAllPathTravelledOver)) then
      FOnAllPathTravelledOver(Self);
  end
  else
  if FAutoStartNextPath then
  begin
    Inc(FActivePathIndex);
    StartPathTravel;
  end;
end;
{ @end $605B34 }

{ @routine $605B94 TOSWMovement_AddPath }
function TOSWMovement.AddPath: TOSWMovementPath;
var
  Path: TOSWMovementPath;
begin
  Path   := FPaths.Add;
  Path.OnTravelStart := PathTravelStart;
  Path.OnTravelStop := PathTravelStop;
  Result := Path;
end;
{ @end $605B94 }

function TOSWMovement.AddPath(aObject: TOSWBaseSceneObject): TOSWMovementPath; // @identity AddPathFromObject
begin
  Result := AddPath;
  Result.AddNodeFromObject(aObject);
end;

function TOSWMovement.AddPath(Path: TOSWMovementPath): TOSWMovementPath; // @identity AddPathFromPath
begin
  Result := AddPath;
  if Assigned(Path) then
    Result.Assign(Path);
end;

{ @routine $605BB8 TOSWMovement_DeleteActivePath }
function TOSWMovement.DeletePath: TOSWMovementPath; // @identity DeleteActivePath
begin
  Result := DeletePath(FActivePathIndex);
end;
{ @end $605BB8 }

function TOSWMovement.DeletePath(Path: TOSWMovementPath): TOSWMovementPath; // @identity DeletePathFromPath
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FPaths.Count - 1 do
  begin
    if Path = Paths[I] then
    begin
      Result := DeletePath(I);
      break;
    end;
  end;
end;

{ @routine $605BC4 TOSWMovement_DeletePath }
function TOSWMovement.DeletePath(Index: Integer): TOSWMovementPath;
begin
  Result := nil;
  if (Index < 0) or (Index >= FPaths.Count) then Exit;
  if Index >= 0 then
  begin
    TOSWMovementPath(FPaths[Index]).Free;
    FPaths.Delete(Index);
    if FActivePathIndex < 0 then Exit;
    if Index = 0 then
    begin
      if FPaths.Count > 0 then FActivePathIndex := 0 else FActivePathIndex := -1;
    end
    else
    begin
      if Index = FPaths.Count then FActivePathIndex := Index - 1 else FActivePathIndex := Index;
    end;
    Result := ActivePath;
  end;
end;
{ @end $605BC4 }

{ @routine $605C44 TOSWMovement_SetActivePathIndex }
procedure TOSWMovement.SetActivePathIndex(Value: integer);
begin
  if FActivePathIndex = Value then
    exit;

  if (Assigned(ActivePath)) and (ActivePath.FInTravel) then
    exit;
  if (Value >= 0) and (Value < FPaths.Count) then
  begin
    FActivePathIndex := Value;

  end
  else if Value < 0 then
  begin
    FActivePathIndex := -1;

  end;
end;
{ @end $605C44 }

{ @routine $605C8C TOSWMovement_NextPath }
function TOSWMovement.NextPath: integer;
begin
  ActivePathIndex := FActivePathIndex + 1;
  Result           := FActivePathIndex;
end;
{ @end $605C8C }

{ @routine $605CA0 TOSWMovement_PrevPath }
function TOSWMovement.PrevPath: integer;
begin
  ActivePathIndex := FActivePathIndex - 1;
  if (FActivePathIndex < 0) and (FPaths.Count > 0) then
    Result := 0
  else
    Result := FActivePathIndex;
end;
{ @end $605CA0 }

{ @routine $605CCC TOSWMovement_FirstPath }
function TOSWMovement.FirstPath: integer;
begin
  if FPaths.Count > 0 then
    FActivePathIndex := 0;
  Result              := FActivePathIndex;
end;
{ @end $605CCC }

{ @routine $605CE8 TOSWMovement_LastPath }
function TOSWMovement.LastPath: integer;
begin
  if FPaths.Count > 0 then
    FActivePathIndex := FPaths.Count - 1;
  Result              := FActivePathIndex;
end;
{ @end $605CE8 }

{ @routine $605D08 TOSWMovement_GetActivePath }
function TOSWMovement.GetActivePath: TOSWMovementPath;
begin
  if FActivePathIndex >= 0 then
    Result := Paths[FActivePathIndex]
  else
    Result := nil;
end;
{ @end $605D08 }

{ @routine $605D20 TOSWMovement_SetActivePath }
procedure TOSWMovement.SetActivePath(Value: TOSWMovementPath);
var
  I: integer;
begin
  ActivePathIndex := -1;
  for I := 0 to FPaths.Count - 1 do
  begin
    if Value = Paths[I] then
    begin
      ActivePathIndex := I;
      break;
    end;
  end;
end;
{ @end $605D20 }

{ @routine $605D68 TOSWMovement_GetPathCount }
function TOSWMovement.GetPathCount: integer;
begin
  Result := FPaths.Count;
end;
{ @end $605D68 }

{ @routine $605D74 TOSWMovement_Assign }
procedure TOSWMovement.Assign(Source: TPersistent);
var
  I: integer;
begin
  if Source is TOSWMovement then
  begin
    ClearPaths;
    for I := 0 to TOSWMovement(Source).GetPathCount - 1 do
    begin
      AddPath;
      Paths[I].Assign(TOSWMovement(Source).Paths[I]);
    end;
    FAutoStartNextPath := TOSWMovement(Source).FAutoStartNextPath;
  end;
end;
{ @end $605D74 }

{ @routine $605DD8 TOSWMovement_FriendlyName }
class function TOSWMovement.FriendlyName: AnsiString;
begin
  Result := 'Movement controls'
end;
{ @end $605DD8 }

{ @routine $605E08 TOSWMovement_FriendlyDescription }
class function TOSWMovement.FriendlyDescription: AnsiString;
begin
  Result := 'Object movement path controls'
end;
{ @end $605E08 }

{ @routine $605E44 TOSWMovement_UniqueItem }
class function TOSWMovement.UniqueItem: boolean;
begin
  Result := True;
end;
{ @end $605E44 }

{ @routine $605E48 TOSWMovement_StartPathTravelAt }
procedure TOSWMovement.StartPathTravel(Value: Double); // @identity StartPathTravelAt
begin
  if (FActivePathIndex < 0) or (FActivePathIndex >= GetPathCount) then Exit;
  Paths[FActivePathIndex].TravelPath(True, Value);
end;
{ @end $605E48 }

{ @routine $605E80 TOSWMovement_StartPathTravel }
procedure TOSWMovement.StartPathTravel;
begin
  if (FActivePathIndex < 0) or (FActivePathIndex >= GetPathCount) then Exit;
  Paths[FActivePathIndex].TravelPath(True, 0);
end;
{ @end $605E80 }

{ @routine $605EB0 TOSWMovement_StopPathTravel }
procedure TOSWMovement.StopPathTravel;
begin
  if (FActivePathIndex < 0) or (FActivePathIndex >= GetPathCount) then Exit;
  Paths[FActivePathIndex].TravelPath(False);
end;
{ @end $605EB0 }

{ @routine $605EDC TOSWMovement_DoProgress }
procedure TOSWMovement.DoProgress(const ProgressTime: TProgressTimes);
var
  Path: TOSWMovementPath;
begin
  if (FActivePathIndex >= 0) and Paths[FActivePathIndex].FInTravel then
  begin
    Path := Paths[FActivePathIndex];
    Path.CalculateState(ProgressTime.NewTime);
    if Assigned(Path.FCurrentNode) then
      if FOwner.Owner is TOSWBaseSceneObject then
        with TOSWBaseSceneObject(FOwner.Owner) do
        begin
          FPosition.SetAsVector(Path.FCurrentNode.FPosition);
          FScale.SetAsVector(Path.FCurrentNode.FScale);
          SetPitchAngle(Path.FCurrentNode.FRotation[0]);
          SetTurnAngle(Path.FCurrentNode.FRotation[1]);
          SetRollAngle(Path.FCurrentNode.FRotation[2]);
        end;
  end;
end;
{ @end $605EDC }
function GetMovement(Behaviours: TOSWBehaviours): TOSWMovement; // @identity GetMovementInCollection
var
  I: Integer;
begin
  I := Behaviours.IndexOfClass(TOSWMovement);
  if I >= 0 then Result := TOSWMovement(Behaviours.GetBehaviour(I))
  else Result := nil;
end;

function GetMovement(Obj: TOSWBaseSceneObject): TOSWMovement;
begin
  Result := GetMovement(Obj.Behaviours);
end;

function GetOrCreateMovement(Behaviours: TOSWBehaviours): TOSWMovement; // @identity GetOrCreateMovementInCollection
var
  I: Integer;
begin
  I := Behaviours.IndexOfClass(TOSWMovement);
  if I >= 0 then Result := TOSWMovement(Behaviours.GetBehaviour(I))
  else Result := TOSWMovement.Create(Behaviours);
end;

function GetOrCreateMovement(Obj: TOSWBaseSceneObject): TOSWMovement;
begin
  Result := GetOrCreateMovement(Obj.Behaviours);
end;

procedure StartStopTravel(Obj: TOSWBaseSceneObject; Start: Boolean); // @unbound
var
  Child: TOSWBaseSceneObject;
  I: Integer;
  Movement: TOSWMovement;
begin
  Movement := GetMovement(Obj);
  if Assigned(Movement) then
    if Start then
    begin
      if (Movement.GetPathCount > 0) and (Movement.ActivePathIndex = -1) then
        Movement.ActivePathIndex := 0;
      Movement.StartPathTravel;
    end
    else
      Movement.StopPathTravel;
  for I := 0 to Obj.GetCount - 1 do
  begin
    Child := Obj.Get(I);
    StartStopTravel(Child, Start);
  end;
end;

procedure StartAllMovements(Scene: TOSWScene; StartCamerasMove, StartObjectsMove: Boolean);
begin
  if Assigned(Scene) then
  begin
    if StartCamerasMove then StartStopTravel(Scene.Cameras, StartCamerasMove);
    if StartObjectsMove then StartStopTravel(Scene.Objects, StartObjectsMove);
  end;
end;

procedure StopAllMovements(Scene: TOSWScene; StopCamerasMove, StopObjectsMove: Boolean);
begin
  if Assigned(Scene) then
  begin
    if StopCamerasMove then StartStopTravel(Scene.Cameras, False);
    if StopObjectsMove then StartStopTravel(Scene.Objects, False);
  end;
end;


initialization
  RegisterOSWCollectionItemClass(TOSWMovement);
finalization
  UnregisterOSWCollectionItemClass(TOSWMovement);
end.
