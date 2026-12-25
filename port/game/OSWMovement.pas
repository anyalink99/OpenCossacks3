unit OSWMovement;
{$I oc3.inc}

{ Movement paths of scene objects (a fork of the GLScene movement unit): path nodes (position, rotation, scale,
  speed), paths travelled along cubic splines and the movement behaviour that drives its owner along the active
  path. Ported from this repository's decomp/ recovery and the game binary (0x6047A8..0x605FBC).
  The data streamed by TWriter/TReader keeps the original order and types (the node vectors are written raw,
  16 bytes each, the spline mode as one byte). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWCollection, OSWScene, OSWSpline, OSWObjects;

type
  TLineSplineMode = OSWObjects.TLineSplineMode;

  TOSWMovementPath = class;
  TOSWMovement = class;

  TOSWPathNode = class(TCollectionItem)
  public
    FPosition: TVector;                       { 0C }
    FScale: TVector;                          { 1C }
    FRotation: TVector;                       { 2C }
    FSpeed: Single;                           { 3C }
    procedure dep_00604A40(Index: Integer; Value: Single);
    procedure dep_00604A68(Index: Integer; Value: Single);
    procedure dep_00604A90(Index: Integer; Value: Single);
    procedure dep_00604AB8(Value: Single);
  protected
    function GetDisplayName: string; override;                          { 0x604AC8 }
  public
    constructor Create(ACollection: TCollection); override;             { 0x6047A8 }
    destructor Destroy; override;                                       { 0x604854 }
    procedure Assign(Source: TPersistent); override;                    { 0x6049EC }
    procedure Sub_0060487C(Writer: TWriter);                            { WriteToFiler }
    procedure Sub_00604948(Reader: TReader);                            { ReadFromFiler }
  published
    property X: Single index 0 read FPosition[0] write dep_00604A40;
    property Y: Single index 1 read FPosition[1] write dep_00604A40;
    property Z: Single index 2 read FPosition[2] write dep_00604A40;
    property PitchAngle: Single index 0 read FRotation[0] write dep_00604A68;
    property TurnAngle: Single index 1 read FRotation[1] write dep_00604A68;
    property RollAngle: Single index 2 read FRotation[2] write dep_00604A68;
    property ScaleX: Single index 0 read FScale[0] write dep_00604A90;
    property ScaleY: Single index 1 read FScale[1] write dep_00604A90;
    property ScaleZ: Single index 2 read FScale[2] write dep_00604A90;
    property Speed: Single read FSpeed write dep_00604AB8;
  end;

  TOSWPathNodes = class(TCollection)
  private
    FOwner: TPersistent;                      { 18 }
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TPersistent);                            { 0x604AF0 }
    procedure Sub_00604B7C; virtual;                                    { slot +$28 NotifyChange }
    function Sub_00604B30: TPersistent;                                 { owner }
    function Sub_00604B34(Index: Integer): TOSWPathNode;                { items }
    function Sub_00604B48: TOSWPathNode;                                { add }
    procedure Sub_00604B60(Index: Integer);                             { delete }
  end;

  TPathTravelStartEvent = procedure(Sender: TObject; Path: TOSWMovementPath) of object;
  TPathTravelStopEvent = procedure(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean) of object;

  TOSWMovementPath = class(TCollectionItem)
  public
    FPathLine: TOSWLines;                     { 0C }
    FShowPath: Boolean;                       { 10 }
    FPathSplineMode: TLineSplineMode;         { 11 }
    FNodes: TOSWPathNodes;                    { 14 }
    FStartTime: Double;                       { 18 }
    FCurrentTime: Double;                     { 20 }
    FEstimateTime: Double;                    { 28 }
    FCurrentNode: TOSWPathNode;               { 30 }
    FInTravel: Boolean;                       { 34 }
    FLooped: Boolean;                         { 35 }
    FName: AnsiString;                        { 38 }
    FMotionSplineControl: TCubicSpline;       { 3C position }
    FRotationSplineControl: TCubicSpline;     { 40 rotation }
    FScaleSplineControl: TCubicSpline;        { 44 scale }
    FOnTravelStart: TNotifyEvent;             { 48 }
    FOnTravelStop: TNotifyEvent;              { 50 }
    FCurrentNodeIndex: Integer;               { 58 }
    constructor Create(ACollection: TCollection); override;             { 0x604B88 }
    destructor Destroy; override;                                       { 0x604C28 }
    procedure Assign(Source: TPersistent); override;                    { 0x605808 }
    procedure Sub_00604C74(Writer: TWriter);                            { WriteToFiler }
    procedure Sub_00604D7C(Reader: TReader);                            { ReadFromFiler }
    procedure SetPathSplineMode(Value: TLineSplineMode);                { 0x604EDC }
    procedure Sub_00604EF8;                                             { update the path line }
    procedure SetShowPath(Value: Boolean);                              { 0x604F40 }
    procedure Sub_00604FD4;                                             { clear nodes }
    procedure Sub_0060500C(Index: Integer);                             { set current node index }
    function Sub_00605074(Index: Integer): TOSWPathNode;                { delete a node }
    function Sub_006050F0: Integer;                                     { previous node }
    function Sub_00605128: Integer;                                     { next node }
    function Sub_00605164(A, B: TOSWPathNode): Extended;                { node distance }
    procedure Sub_0060529C(const ATime: Double);                        { CalculateState }
    function Sub_006053D4: Boolean;                                     { CanTravel }
    procedure Sub_00605438;                                             { build the splines }
    procedure Sub_006056D8(Value: Boolean);                             { SetInTravel }
    procedure Sub_006057C8(Value: Boolean; const AStartTime: Double);   { TravelPath }
    function Sub_006057E8: Integer;                                     { node count }
    procedure SetStartTime(const Value: Double);                        { 0x6057F4 }
    function Sub_0060588C: TOSWPathNode;                                { add a node }
    property CurrentNode: TOSWPathNode read FCurrentNode;
    property InTravel: Boolean read FInTravel;
    property CurrentNodeIndex: Integer read FCurrentNodeIndex write Sub_0060500C;
  published
    property Name: AnsiString read FName write FName;
    property PathSplineMode: TLineSplineMode read FPathSplineMode write SetPathSplineMode;
    property StartTime: Double read FStartTime write SetStartTime;
    property EstimateTime: Double read FEstimateTime;
    property Looped: Boolean read FLooped write FLooped;
    property Nodes: TOSWPathNodes read FNodes;
    property ShowPath: Boolean read FShowPath write SetShowPath;
  end;

  TOSWMovementPaths = class(TCollection)
  private
    FOwner: TPersistent;                      { 18 }
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TPersistent);                            { 0x6058C8 }
    procedure Sub_00605954; virtual;                                    { slot +$28 NotifyChange }
    function Sub_00605908: TPersistent;                                 { owner }
    function Sub_0060590C(Index: Integer): TOSWMovementPath;            { items }
    function Sub_00605920: TOSWMovementPath;                            { add }
    procedure Sub_00605938(Index: Integer);                             { delete }
  end;

  TOSWMovement = class(TOSWBehaviour)
  public
    FPaths: TOSWMovementPaths;                       { 0C }
    FAutoStartNextPath: Boolean;                     { 10 }
    FActivePathIndex: Integer;                       { 14 }
    FOnAllPathTravelledOver: TNotifyEvent;           { 18 }
    FOnPathTravelStart: TPathTravelStartEvent;       { 20 }
    FOnPathTravelStop: TPathTravelStopEvent;         { 28 }
    constructor Create(AOwner: TOSWCollection); override;               { 0x605958 }
    destructor Destroy; override;                                       { 0x6059C4 }
    procedure Assign(Source: TPersistent); override;                    { 0x605D74 }
    procedure WriteToFiler(Writer: TWriter); override;                  { 0x6059F8 }
    procedure ReadFromFiler(Reader: TReader); override;                 { 0x605A98 }
    class function FriendlyName: AnsiString; override;                  { 0x605DD8 }
    class function FriendlyDescription: AnsiString; override;           { 0x605E08 }
    class function UniqueItem: Boolean; override;                       { 0x605E44 }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override; { 0x605EDC DoProgress }
    procedure Sub_00605B08;                                             { clear paths }
    procedure Sub_00605B1C(Sender: TObject);                            { path travel start }
    procedure Sub_00605B34(Sender: TObject);                            { path travel stop }
    function Sub_00605B94: TOSWMovementPath;                            { add a path }
    procedure Sub_00605BB8;                                             { delete the active path }
    function Sub_00605BC4(Index: Integer): TOSWMovementPath;            { delete a path }
    procedure SetActivePathIndex(Value: Integer);                       { 0x605C44 }
    function Sub_00605C8C: Integer;                                     { next path }
    function Sub_00605CA0: Integer;                                     { previous path }
    function Sub_00605CCC: Integer;                                     { first path }
    function Sub_00605CE8: Integer;                                     { last path }
    function Sub_00605D08: TOSWMovementPath;                            { GetActivePath }
    procedure Sub_00605D20(Value: TOSWMovementPath);                    { SetActivePath }
    function Sub_00605D68: Integer;                                     { path count }
    procedure Sub_00605E48(const ATime: Double);                        { start the active path }
    procedure Sub_00605E80;                                             { start the active path now }
    procedure Sub_00605EB0;                                             { stop the active path }
    property OnAllPathTravelledOver: TNotifyEvent read FOnAllPathTravelledOver write FOnAllPathTravelledOver;
    property OnPathTravelStart: TPathTravelStartEvent read FOnPathTravelStart write FOnPathTravelStart;
    property OnPathTravelStop: TPathTravelStopEvent read FOnPathTravelStop write FOnPathTravelStop;
  published
    property Paths: TOSWMovementPaths read FPaths;
    property AutoStartNextPath: Boolean read FAutoStartNextPath write FAutoStartNextPath;
    property ActivePathIndex: Integer read FActivePathIndex write SetActivePathIndex;
  published
    property ActivePath: TOSWMovementPath read Sub_00605D08 write Sub_00605D20;
  end;

implementation

uses
  OSWCadencer;

type
  TSplineFloatBuffer = array[0..MaxInt div 8] of Single;
  PSplineFloatBuffer = ^TSplineFloatBuffer;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWPathNode }

constructor TOSWPathNode.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FPosition := Sub_004A21E8(0, 0, 0, 1);
  FRotation := Sub_004A21E8(0, 0, 0, 1);
  FScale := Sub_004A21E8(1, 1, 1, 1);
  FSpeed := 0;
end;

destructor TOSWPathNode.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWPathNode.Sub_0060487C(Writer: TWriter);
var
  B: Boolean;
begin
  Writer.WriteInteger(0);
  if Sub_004A3830(FPosition, NullHmgPoint) and Sub_004A3830(FRotation, NullHmgPoint)
    and Sub_004A3830(FScale, Sub_004A21E8(1, 1, 1, 0)) and (FSpeed = 0) then
    B := False
  else
    B := True;
  Writer.WriteBoolean(B);
  if B then
  begin
    Writer.Write(FPosition, 16);
    Writer.Write(FRotation, 16);
    Writer.Write(FScale, 16);
    Writer.WriteFloat(FSpeed);
  end;
end;

procedure TOSWPathNode.Sub_00604948(Reader: TReader);
begin
  Reader.ReadInteger;
  if Reader.ReadBoolean then
  begin
    Reader.Read(FPosition, 16);
    Reader.Read(FRotation, 16);
    Reader.Read(FScale, 16);
    FSpeed := Reader.ReadFloat;
  end
  else
  begin
    FPosition := NullHmgPoint;
    FRotation := NullHmgPoint;
    FScale := Sub_004A21E8(1, 1, 1, 1);
    FSpeed := 0;
  end;
end;

procedure TOSWPathNode.Assign(Source: TPersistent);
begin
  if Source is TOSWPathNode then
  begin
    FPosition := TOSWPathNode(Source).FPosition;
    FRotation := TOSWPathNode(Source).FRotation;
    FScale := TOSWPathNode(Source).FScale;
    FSpeed := TOSWPathNode(Source).FSpeed;
  end
  else
    inherited Assign(Source);
end;

procedure TOSWPathNode.dep_00604A40(Index: Integer; Value: Single);
begin
  FPosition[Index] := Value;
  (Collection as TOSWPathNodes).Sub_00604B7C;
end;

procedure TOSWPathNode.dep_00604A68(Index: Integer; Value: Single);
begin
  FRotation[Index] := Value;
  (Collection as TOSWPathNodes).Sub_00604B7C;
end;

procedure TOSWPathNode.dep_00604A90(Index: Integer; Value: Single);
begin
  FScale[Index] := Value;
  (Collection as TOSWPathNodes).Sub_00604B7C;
end;

procedure TOSWPathNode.dep_00604AB8(Value: Single);
begin
  FSpeed := Value;
end;

function TOSWPathNode.GetDisplayName: string;
begin
  Result := 'PathNode';
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWPathNodes }

constructor TOSWPathNodes.Create(AOwner: TPersistent);
begin
  FOwner := AOwner;
  inherited Create(TOSWPathNode);
end;

function TOSWPathNodes.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

function TOSWPathNodes.Sub_00604B30: TPersistent;
begin
  Result := FOwner;
end;

function TOSWPathNodes.Sub_00604B34(Index: Integer): TOSWPathNode;
begin
  Result := TOSWPathNode(inherited Items[Index]);
end;

function TOSWPathNodes.Sub_00604B48: TOSWPathNode;
begin
  Result := Add as TOSWPathNode;
end;

procedure TOSWPathNodes.Sub_00604B60(Index: Integer);
var
  Item: TCollectionItem;
begin
  Item := inherited Items[Index];
  Item.Collection := nil;
  Item.Free;
end;

procedure TOSWPathNodes.Sub_00604B7C;
begin
  TOSWMovementPath(FOwner).Sub_00604EF8;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWMovementPath }

constructor TOSWMovementPath.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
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
  FMotionSplineControl := nil;
  FRotationSplineControl := nil;
  FScaleSplineControl := nil;
  FShowPath := False;
  FPathLine := nil;
  FPathSplineMode := TLineSplineMode(1);
end;

destructor TOSWMovementPath.Destroy;
begin
  Sub_00604FD4;
  FNodes.Free;
  FreeAndNil(FMotionSplineControl);
  FreeAndNil(FRotationSplineControl);
  FreeAndNil(FScaleSplineControl);
  inherited Destroy;
end;

procedure TOSWMovementPath.Sub_00604C74(Writer: TWriter);
var
  B: Boolean;
  I: Integer;
begin
  Writer.WriteInteger(0);
  B := (FNodes.Count > 0) or FLooped or (FCurrentNodeIndex <> -1) or FShowPath
    or (Ord(FPathSplineMode) <> 1);
  Writer.WriteBoolean(B);
  if B then
  begin
    Writer.WriteString(FName);
    Writer.WriteFloat(FStartTime);
    Writer.WriteFloat(FCurrentTime);
    Writer.WriteFloat(FEstimateTime);
    Writer.WriteBoolean(FInTravel);
    Writer.WriteBoolean(FLooped);
    Writer.WriteInteger(FCurrentNodeIndex);
    Writer.Write(FPathSplineMode, 1);
    Writer.WriteInteger(FNodes.Count);
    for I := 0 to FNodes.Count - 1 do
      FNodes.Sub_00604B34(I).Sub_0060487C(Writer);
    Writer.WriteBoolean(FShowPath);
  end;
end;

procedure TOSWMovementPath.Sub_00604D7C(Reader: TReader);
var
  D: Double;
  I, N: Integer;
  Behaviours: TPersistent;
  Obj: TOSWBaseSceneObject;
begin
  Sub_00604FD4;
  Reader.ReadInteger;
  if Reader.ReadBoolean then
  begin
    FName := Reader.ReadString;
    FStartTime := Reader.ReadFloat;
    FCurrentTime := Reader.ReadFloat;
    { the scene object owning the movement behaviour: collection owner -> movement -> behaviours -> object }
    Behaviours := TOSWMovement(TOSWMovementPaths(Collection).FOwner).Owner;
    if Behaviours <> nil then
      Obj := TOSWBaseSceneObject(TOSWBehaviours(Behaviours).Owner)
    else
      Obj := nil;
    if Obj <> nil then
    begin
      D := FCurrentTime - FStartTime;
      FCurrentTime := TOSWCadencer(Obj.Scene.FCadencer).CurrentTime;
      FStartTime := FCurrentTime - D;
    end;
    FEstimateTime := Reader.ReadFloat;
    FInTravel := Reader.ReadBoolean;
    FLooped := Reader.ReadBoolean;
    FCurrentNodeIndex := Reader.ReadInteger;
    Reader.Read(FPathSplineMode, 1);
    N := Reader.ReadInteger;
    for I := 0 to N - 1 do
      Sub_0060588C.Sub_00604948(Reader);
    Sub_00605438;
    Sub_0060500C(FCurrentNodeIndex);
    SetShowPath(Reader.ReadBoolean);
  end
  else
  begin
    FLooped := False;
    FCurrentNodeIndex := -1;
    FShowPath := False;
    FPathSplineMode := TLineSplineMode(1);
  end;
  Sub_00604EF8;
end;

procedure TOSWMovementPath.SetPathSplineMode(Value: TLineSplineMode);
begin
  if Value = FPathSplineMode then
    Exit;
  FPathSplineMode := Value;
  if not FShowPath then
    Exit;
  FPathLine.SetSplineMode(FPathSplineMode);
end;

procedure TOSWMovementPath.Sub_00604EF8;
var
  I, N: Integer;
begin
  if not FShowPath then
    Exit;
  FPathLine.Nodes.Clear;
  N := FNodes.Count;
  for I := 0 to N - 1 do
    FPathLine.Sub_00877D88(FNodes.Sub_00604B34(I).FPosition);
end;

procedure TOSWMovementPath.SetShowPath(Value: Boolean);
var
  ObjOfOwner: TOSWBaseSceneObject;
begin
  if Value = FShowPath then
    Exit;
  FShowPath := Value;
  ObjOfOwner := TOSWBehaviours(TOSWMovement((Collection as TOSWMovementPaths).FOwner).Owner).Owner
    as TOSWBaseSceneObject;
  if FShowPath then
  begin
    FPathLine := ObjOfOwner.Scene.Objects.Sub_004C9EE4(TOSWLines) as TOSWLines;
    FPathLine.SetSplineMode(FPathSplineMode);
    Sub_00604EF8;
  end
  else
  begin
    ObjOfOwner.Scene.Objects.Sub_004CBC20(FPathLine, False);
    FPathLine.Free;
    FPathLine := nil;
  end;
end;

procedure TOSWMovementPath.Sub_00604FD4;
begin
  Sub_006056D8(False);
  FNodes.Clear;
  if FCurrentNode <> nil then
  begin
    FCurrentNode.Free;
    FCurrentNode := nil;
  end;
  FCurrentNodeIndex := -1;
  Sub_00604EF8;
end;

procedure TOSWMovementPath.Sub_0060500C(Index: Integer);
begin
  if FNodes.Count = 0 then
  begin
    FCurrentNodeIndex := -1;
    Exit;
  end;
  if FInTravel then
    Exit;
  if Index > FNodes.Count - 1 then
    Exit;
  if Index < 0 then
    Exit;
  FCurrentNodeIndex := Index;
  if FCurrentNode = nil then
    FCurrentNode := TOSWPathNode.Create(nil);
  FCurrentNode.Assign(FNodes.Sub_00604B34(FCurrentNodeIndex));
end;

function TOSWMovementPath.Sub_00605074(Index: Integer): TOSWPathNode;
begin
  Result := nil;
  if FInTravel then
    Exit;
  if FNodes.Sub_00604B34(Index) <> nil then
  begin
    FNodes.Sub_00604B60(Index);
    if FCurrentNodeIndex < 0 then
      Exit;
    if Index = 0 then
    begin
      if FNodes.Count > 0 then
        FCurrentNodeIndex := 0
      else
        FCurrentNodeIndex := -1;
    end
    else if Index = FNodes.Count then
    begin
      Dec(Index);
      FCurrentNodeIndex := Index;
    end
    else
      FCurrentNodeIndex := Index;
    Result := FNodes.Sub_00604B34(FCurrentNodeIndex);
  end;
  Sub_00604EF8;
end;

function TOSWMovementPath.Sub_006050F0: Integer;
var
  L: Integer;
begin
  L := FCurrentNodeIndex;
  if FNodes.Count <> 0 then
  begin
    FCurrentNodeIndex := FCurrentNodeIndex - 1;
    if FCurrentNodeIndex < 0 then
      FCurrentNodeIndex := 0
    else
      Sub_0060500C(FCurrentNodeIndex);
    L := FCurrentNodeIndex;
  end;
  Result := L;
end;

function TOSWMovementPath.Sub_00605128: Integer;
begin
  Result := FCurrentNodeIndex;
  if FNodes.Count <> 0 then
  begin
    Inc(FCurrentNodeIndex);
    if FCurrentNodeIndex = FNodes.Count then
      Dec(FCurrentNodeIndex)
    else
      Sub_0060500C(FCurrentNodeIndex);
    Result := FCurrentNodeIndex;
  end;
end;

function TOSWMovementPath.Sub_00605164(A, B: TOSWPathNode): Extended;
var
  L: TVector;
begin
  L := Sub_004A257C(A.FPosition, B.FPosition);
  Result := Sub_004A3224(L);
end;

procedure TOSWMovementPath.Sub_0060529C(const ATime: Double);

  { 0x605194: the state of Node at the spline parameter Index + Delta / Duration }
  procedure CalcNode(Node: TOSWPathNode; Index: Integer; const Duration, Delta: Double);
  var
    T: Double;
    X, Y, Z, RX, RY, RZ, SX, SY, SZ: Single;
  begin
    T := Delta / Duration + Index;
    if FMotionSplineControl <> nil then
      FMotionSplineControl.Sub_004AFA44(T, X, Y, Z);
    if FRotationSplineControl <> nil then
      FRotationSplineControl.Sub_004AFA44(T, RX, RY, RZ);
    if FScaleSplineControl <> nil then
      FScaleSplineControl.Sub_004AFA44(T, SX, SY, SZ);
    if Node <> nil then
    begin
      Node.FPosition := Sub_004A21E8(X, Y, Z, 1);
      Node.FRotation := Sub_004A21E8(RX, RY, RZ, 1);
      Node.FScale := Sub_004A21E8(SX, SY, SZ, 1);
    end;
  end;

var
  L, W: Double;
  S: Single;
  Found: Boolean;
  I: Integer;
begin
  I := 1;
  if (FStartTime = 0) or (FStartTime > ATime) then
    FStartTime := ATime;
  FCurrentTime := ATime;
  L := FStartTime;
  Found := False;
  while I < FNodes.Count do
  begin
    S := Sub_00605164(FNodes.Sub_00604B34(I), FNodes.Sub_00604B34(I - 1));
    W := S / FNodes.Sub_00604B34(I - 1).FSpeed;
    if L + W >= ATime then
    begin
      CalcNode(FCurrentNode, I - 1, W, ATime - L);
      Found := True;
      Break;
    end;
    Inc(I);
    L := L + W;
  end;
  if not Found then
  begin
    CalcNode(FCurrentNode, FNodes.Count - 1, 1, 0);
    Sub_006056D8(False);
  end;
end;

function TOSWMovementPath.Sub_006053D4: Boolean;
var
  I: Integer;
begin
  Result := True;
  if FNodes.Count < 2 then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to FNodes.Count - 1 do
    if Abs(FNodes.Sub_00604B34(I).FSpeed) < 0.01 then
    begin
      Result := False;
      Break;
    end;
end;

procedure TOSWMovementPath.Sub_00605438;
var
  PX, PY, PZ, RX, RY, RZ, SX, SY, SZ: PSplineFloatBuffer;
  I, N: Integer;
  Node: TOSWPathNode;
begin
  GetMem(PX, FNodes.Count shl 2);
  GetMem(PY, FNodes.Count shl 2);
  GetMem(PZ, FNodes.Count shl 2);
  GetMem(RX, FNodes.Count shl 2);
  GetMem(RY, FNodes.Count shl 2);
  GetMem(RZ, FNodes.Count shl 2);
  GetMem(SX, FNodes.Count shl 2);
  GetMem(SY, FNodes.Count shl 2);
  GetMem(SZ, FNodes.Count shl 2);
  N := FNodes.Count;
  for I := 0 to N - 1 do
  begin
    PX^[I] := FNodes.Sub_00604B34(I).FPosition[0];
    PY^[I] := FNodes.Sub_00604B34(I).FPosition[1];
    PZ^[I] := FNodes.Sub_00604B34(I).FPosition[2];
    RX^[I] := FNodes.Sub_00604B34(I).FRotation[0];
    RY^[I] := FNodes.Sub_00604B34(I).FRotation[1];
    RZ^[I] := FNodes.Sub_00604B34(I).FRotation[2];
    SX^[I] := FNodes.Sub_00604B34(I).FScale[0];
    SY^[I] := FNodes.Sub_00604B34(I).FScale[1];
    SZ^[I] := FNodes.Sub_00604B34(I).FScale[2];
  end;
  FreeAndNil(FMotionSplineControl);
  FreeAndNil(FRotationSplineControl);
  FreeAndNil(FScaleSplineControl);
  FMotionSplineControl := TCubicSpline.Create(PSplineFloatArray(PX), PSplineFloatArray(PY),
    PSplineFloatArray(PZ), nil, FNodes.Count);
  FRotationSplineControl := TCubicSpline.Create(PSplineFloatArray(RX), PSplineFloatArray(RY),
    PSplineFloatArray(RZ), nil, FNodes.Count);
  FScaleSplineControl := TCubicSpline.Create(PSplineFloatArray(SX), PSplineFloatArray(SY),
    PSplineFloatArray(SZ), nil, FNodes.Count);
  FreeMem(PX);
  FreeMem(PY);
  FreeMem(PZ);
  FreeMem(RX);
  FreeMem(RY);
  FreeMem(RZ);
  FreeMem(SX);
  FreeMem(SY);
  FreeMem(SZ);
  FreeAndNil(FCurrentNode);
  Node := TOSWPathNode.Create(nil);
  FCurrentNode := Node;
  Node.Assign(FNodes.Sub_00604B34(0));
  FCurrentNodeIndex := -1;
end;

procedure TOSWMovementPath.Sub_006056D8(Value: Boolean);
var
  I: Integer;
  D: Double;
begin
  if (FInTravel <> Value) and (FNodes.Count <> 0) then
    if not Value or Sub_006053D4 then
    begin
      FInTravel := Value;
      if FInTravel then
      begin
        Sub_00605438;
        FEstimateTime := 0;
        for I := 1 to FNodes.Count - 1 do
        begin
          D := Sub_00605164(FNodes.Sub_00604B34(I), FNodes.Sub_00604B34(I - 1));
          FEstimateTime := D / FNodes.Sub_00604B34(I - 1).FSpeed + FEstimateTime;
        end;
        if Assigned(FOnTravelStart) then
          FOnTravelStart(Self);
      end
      else
      begin
        FreeAndNil(FMotionSplineControl);
        FreeAndNil(FRotationSplineControl);
        FreeAndNil(FScaleSplineControl);
        if Assigned(FOnTravelStop) then
          FOnTravelStop(Self);
      end;
    end;
end;

procedure TOSWMovementPath.Sub_006057C8(Value: Boolean; const AStartTime: Double);
begin
  if Value = FInTravel then
    Exit;
  FStartTime := AStartTime;
  Sub_006056D8(Value);
end;

function TOSWMovementPath.Sub_006057E8: Integer;
begin
  Result := FNodes.Count;
end;

procedure TOSWMovementPath.SetStartTime(const Value: Double);
begin
  FStartTime := Value;
end;

procedure TOSWMovementPath.Assign(Source: TPersistent);
var
  I: Integer;
  S: TOSWMovementPath;
begin
  if Source is TOSWMovementPath then
  begin
    S := TOSWMovementPath(Source);
    Sub_00604FD4;
    for I := 0 to S.Sub_006057E8 - 1 do
    begin
      Sub_0060588C;
      FNodes.Sub_00604B34(I).Assign(S.FNodes.Sub_00604B34(I));
      FStartTime := S.FStartTime;
      FCurrentTime := S.FCurrentTime;
      FLooped := S.FLooped;
    end;
  end;
end;

function TOSWMovementPath.Sub_0060588C: TOSWPathNode;
var
  N: Integer;
begin
  Result := FNodes.Sub_00604B48;
  N := FNodes.Count;
  if N > 1 then
    Result.Assign(FNodes.Sub_00604B34(N - 2));
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWMovementPaths }

constructor TOSWMovementPaths.Create(AOwner: TPersistent);
begin
  FOwner := AOwner;
  inherited Create(TOSWMovementPath);
end;

function TOSWMovementPaths.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

function TOSWMovementPaths.Sub_00605908: TPersistent;
begin
  Result := FOwner;
end;

function TOSWMovementPaths.Sub_0060590C(Index: Integer): TOSWMovementPath;
begin
  Result := TOSWMovementPath(inherited Items[Index]);
end;

function TOSWMovementPaths.Sub_00605920: TOSWMovementPath;
begin
  Result := Add as TOSWMovementPath;
end;

procedure TOSWMovementPaths.Sub_00605938(Index: Integer);
var
  Item: TCollectionItem;
begin
  Item := inherited Items[Index];
  Item.Collection := nil;
  Item.Free;
end;

procedure TOSWMovementPaths.Sub_00605954;
begin
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWMovement }

constructor TOSWMovement.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FPaths := TOSWMovementPaths.Create(Self);
  FAutoStartNextPath := True;
  FActivePathIndex := -1;
  FOnAllPathTravelledOver := nil;
  FOnPathTravelStart := nil;
  FOnPathTravelStop := nil;
end;

destructor TOSWMovement.Destroy;
begin
  Sub_00605B08;
  FPaths.Free;
  inherited Destroy;
end;

procedure TOSWMovement.WriteToFiler(Writer: TWriter);
var
  I: Integer;
  HasData: Boolean;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  HasData := (FPaths.Count > 0) or not FAutoStartNextPath or (FActivePathIndex <> -1);
  Writer.WriteBoolean(HasData);
  if HasData then
  begin
    Writer.WriteBoolean(FAutoStartNextPath);
    Writer.WriteInteger(FActivePathIndex);
    Writer.WriteInteger(FPaths.Count);
    for I := 0 to FPaths.Count - 1 do
      FPaths.Sub_0060590C(I).Sub_00604C74(Writer);
  end;
end;

procedure TOSWMovement.ReadFromFiler(Reader: TReader);
var
  I, N: Integer;
begin
  inherited ReadFromFiler(Reader);
  Sub_00605B08;
  Reader.ReadInteger;
  if Reader.ReadBoolean then
  begin
    FAutoStartNextPath := Reader.ReadBoolean;
    FActivePathIndex := Reader.ReadInteger;
    N := Reader.ReadInteger;
    for I := 0 to N - 1 do
      Sub_00605B94.Sub_00604D7C(Reader);
  end
  else
  begin
    FAutoStartNextPath := True;
    FActivePathIndex := -1;
  end;
end;

procedure TOSWMovement.Sub_00605B08;
begin
  FPaths.Clear;
  FActivePathIndex := -1;
end;

procedure TOSWMovement.Sub_00605B1C(Sender: TObject);
begin
  if not Assigned(FOnPathTravelStart) then
    Exit;
  FOnPathTravelStart(Self, TOSWMovementPath(Sender));
end;

procedure TOSWMovement.Sub_00605B34(Sender: TObject);
var
  Path: TOSWMovementPath;
begin
  Path := TOSWMovementPath(Sender);
  if Assigned(FOnPathTravelStop) then
    FOnPathTravelStop(Self, Path, Path.FLooped);
  if Path.FLooped then
    Sub_00605E80
  else if FPaths.Count - 1 = FActivePathIndex then
  begin
    if Assigned(FOnAllPathTravelledOver) then
      FOnAllPathTravelledOver(Self);
  end
  else if FAutoStartNextPath then
  begin
    Inc(FActivePathIndex);
    Sub_00605E80;
  end;
end;

function TOSWMovement.Sub_00605B94: TOSWMovementPath;
begin
  Result := FPaths.Sub_00605920;
  Result.FOnTravelStart := Sub_00605B1C;
  Result.FOnTravelStop := Sub_00605B34;
end;

procedure TOSWMovement.Sub_00605BB8;
begin
  Sub_00605BC4(FActivePathIndex);
end;

function TOSWMovement.Sub_00605BC4(Index: Integer): TOSWMovementPath;
begin
  Result := nil;
  if (Index >= 0) and (Index < FPaths.Count) and (Index >= 0) then
  begin
    FPaths.Sub_0060590C(Index).Free;
    FPaths.Sub_00605938(Index);
    if FActivePathIndex < 0 then
      Exit;
    if Index = 0 then
    begin
      if FPaths.Count > 0 then
        FActivePathIndex := 0
      else
        FActivePathIndex := -1;
    end
    else if Index = FPaths.Count then
    begin
      Dec(Index);
      FActivePathIndex := Index;
    end
    else
      FActivePathIndex := Index;
    Result := Sub_00605D08;
  end;
end;

procedure TOSWMovement.SetActivePathIndex(Value: Integer);
begin
  if Value = FActivePathIndex then
    Exit;
  if (Sub_00605D08 <> nil) and Sub_00605D08.FInTravel then
    Exit;
  if (Value >= 0) and (Value < FPaths.Count) then
    FActivePathIndex := Value
  else
  begin
    if Value >= 0 then
      Exit;
    FActivePathIndex := -1;
  end;
end;

function TOSWMovement.Sub_00605C8C: Integer;
begin
  SetActivePathIndex(FActivePathIndex + 1);
  Result := FActivePathIndex;
end;

function TOSWMovement.Sub_00605CA0: Integer;
begin
  SetActivePathIndex(FActivePathIndex - 1);
  if FActivePathIndex < 0 then
    if FPaths.Count > 0 then
    begin
      Result := 0;
      Exit;
    end;
  Result := FActivePathIndex;
end;

function TOSWMovement.Sub_00605CCC: Integer;
begin
  if FPaths.Count > 0 then
    FActivePathIndex := 0;
  Result := FActivePathIndex;
end;

function TOSWMovement.Sub_00605CE8: Integer;
begin
  if FPaths.Count > 0 then
    FActivePathIndex := FPaths.Count - 1;
  Result := FActivePathIndex;
end;

function TOSWMovement.Sub_00605D08: TOSWMovementPath;
begin
  if FActivePathIndex >= 0 then
    Result := FPaths.Sub_0060590C(FActivePathIndex)
  else
    Result := nil;
end;

procedure TOSWMovement.Sub_00605D20(Value: TOSWMovementPath);
var
  I: Integer;
begin
  SetActivePathIndex(-1);
  for I := 0 to FPaths.Count - 1 do
    if FPaths.Sub_0060590C(I) = Value then
    begin
      SetActivePathIndex(I);
      Break;
    end;
end;

function TOSWMovement.Sub_00605D68: Integer;
begin
  Result := FPaths.Count;
end;

procedure TOSWMovement.Assign(Source: TPersistent);
var
  I, N: Integer;
begin
  if not (Source is TOSWMovement) then
    Exit;
  Sub_00605B08;
  N := TOSWMovement(Source).Sub_00605D68;
  for I := 0 to N - 1 do
  begin
    Sub_00605B94;
    FPaths.Sub_0060590C(I).Assign(TOSWMovement(Source).FPaths.Sub_0060590C(I));
  end;
  FAutoStartNextPath := TOSWMovement(Source).FAutoStartNextPath;
end;

class function TOSWMovement.FriendlyName: AnsiString;
begin
  Result := 'Movement controls';
end;

class function TOSWMovement.FriendlyDescription: AnsiString;
begin
  Result := 'Object movement path controls';
end;

class function TOSWMovement.UniqueItem: Boolean;
begin
  Result := True;
end;

procedure TOSWMovement.Sub_00605E48(const ATime: Double);
begin
  if FActivePathIndex < 0 then
    Exit;
  if FActivePathIndex >= Sub_00605D68 then
    Exit;
  FPaths.Sub_0060590C(FActivePathIndex).Sub_006057C8(True, ATime);
end;

procedure TOSWMovement.Sub_00605E80;
begin
  if FActivePathIndex < 0 then
    Exit;
  if FActivePathIndex >= Sub_00605D68 then
    Exit;
  FPaths.Sub_0060590C(FActivePathIndex).Sub_006057C8(True, 0);
end;

procedure TOSWMovement.Sub_00605EB0;
begin
  if FActivePathIndex < 0 then
    Exit;
  if FActivePathIndex >= Sub_00605D68 then
    Exit;
  FPaths.Sub_0060590C(FActivePathIndex).Sub_006056D8(False);
end;

procedure TOSWMovement.Sub_004CC5F8(const ProgressTime: TProgressTimes);
var
  O: TOSWMovementPath;
  Node: TOSWPathNode;
  P: TPersistent;
  H: TOSWBaseSceneObject;
begin
  if (FActivePathIndex >= 0) and FPaths.Sub_0060590C(FActivePathIndex).FInTravel then
  begin
    O := FPaths.Sub_0060590C(FActivePathIndex);
    O.Sub_0060529C(ProgressTime.newTime);
    Node := O.FCurrentNode;
    if Node <> nil then
    begin
      P := TOSWBehaviours(Owner).Owner;
      if P is TOSWBaseSceneObject then
      begin
        H := TOSWBaseSceneObject(P);
        H.Position.Sub_00890CD0(Node.FPosition);
        H.Scale.Sub_00890CD0(O.FCurrentNode.FScale);
        H.PitchAngle := O.FCurrentNode.FRotation[0];
        H.TurnAngle := O.FCurrentNode.FRotation[1];
        H.RollAngle := O.FCurrentNode.FRotation[2];
      end;
    end;
  end;
end;

initialization
  RegisterOSWCollectionItemClass(TOSWMovement);

finalization
  UnregisterOSWCollectionItemClass(TOSWMovement);

end.
