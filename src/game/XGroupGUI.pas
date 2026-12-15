unit XGroupGUI;

interface

uses Classes, OSWGui, OSWGeometry, OSWVectorLists, OSWMisc, OSWScene, OSWState, XGroup, XGameObject, XPlayer, OSWTexture;

type
  TXHUDPositionType = (hptHide, hptFloat, hptStickLeft, hptStickTop, hptStickRight, hptStickBottom); // @size $01
  TXGroupHUDItem = class;

  TXGroupHUDItem = class(TOSWDummyGuiControl) // @size $1C0
  public
    FGroup: TXGroup; // @offset $188
    FGameObject: TXGameObject; // @offset $18C
    FPositionType: TXHUDPositionType; // @offset $190
    FGroupHUDAlwaysShow: Boolean; // @offset $191
    FGroupHUDMidDistance: Single; // @offset $194
    FGroupHUDMinDistance: Single; // @offset $198
    FGroupHUDTerrainOffset: Single; // @offset $19C
    FGroupHUDMaxDistance: Single; // @offset $1A0
    FGroupHUDMinScaleDistance: Single; // @offset $1A4
    FGroupHUDMaxScaleDistance: Single; // @offset $1A8
    FGroupHUDAutoDestroy: Boolean; // @offset $1AC
    FGroupHUDMaxScale: Single; // @offset $1B0
    FGroupHUDMinScale: Single; // @offset $1B4
    FGroupHUDEnabled: Boolean; // @offset $1B8
    FRenderDepth: Single; // @offset $1BC
    procedure ResetProperties; // @addr $5F3178
    constructor Create(AOwner: TComponent); override; // @addr $5F3120
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5F31E0
    function GetWorldPos: TAffineVector; // @addr $5F3230 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure PrepareRender1(var RCI: TRenderContextInfo); // @unbound
    procedure PrepareRender(var RCI: TRenderContextInfo); // @addr $5F32D8
  end;

  TXGroupHUDCollection = class(TOSWDummyGuiControl) // @size $1B4
  public
    FGroupHUDAlwaysShow: Boolean; // @offset $188
    FGroupHUDMidDistance: Single; // @offset $18C
    FGroupHUDMinDistance: Single; // @offset $190
    FGroupHUDTerrainOffset: Single; // @offset $194
    FGroupHUDMaxDistance: Single; // @offset $198
    FGroupHUDMinScaleDistance: Single; // @offset $19C
    FGroupHUDMaxScaleDistance: Single; // @offset $1A0
    FGroupHUDAutoDestroy: Boolean; // @offset $1A4
    FGroupHUDMaxScale: Single; // @offset $1A8
    FGroupHUDMinScale: Single; // @offset $1AC
    FRestrictLines: TVectorList; // @offset $1B0
    function AddGameObject(agameobject: TXGameObject): TXGroupHUDItem; // @addr $5F39D8
    procedure DeleteGameObject(agameobject: TXGameObject); // @addr $5F3B40
    procedure RestrictLinesAddBottom(x1, x2, y: Integer); // @addr $5F3C54
    procedure RestrictLinesAddLeft(y1, y2, x: Integer); // @addr $5F3C98
    procedure RestrictLinesAddRight(y1, y2, x: Integer); // @addr $5F3CDC
    procedure RestrictLinesAddTop(x1, x2, y: Integer); // @addr $5F3D20
    procedure RestrictLinesClear; // @addr $5F3D64
    procedure ResetProperties; // @addr $5F3BF8
    function GetGameObjectHUDItemByHandle(agameobject: TXGameObject): TXGroupHUDItem; // @addr $5F3BA8
    constructor Create(AOwner: TComponent); override; // @addr $5F3888
    destructor Destroy; override; // @addr $5F38EC
    function GetGroupHUDItemByHandle(Group: TXGroup): TXGroupHUDItem; // @addr $5F3B58
    function AddGroup(Group: TXGroup): TXGroupHUDItem; // @addr $5F391C
    procedure DeleteGroup(Group: TXGroup); // @addr $5F3A94
    procedure DeletePlayer(Player: TXPlayer); // @addr $5F3AAC
    procedure DoRestrict(Item: TXGroupHUDItem); // @addr $5F3D70
    procedure DoPrepareRender(var RCI: TRenderContextInfo); // @addr $5F40E4
    procedure DoSortRender(First, Last: Integer); // @addr $5F4140
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5F4328 @slot $98
  end;

implementation

uses Math, XMath, XProject;

{ @routine $5F3120 TXGroupHUDItem_Create }
constructor TXGroupHUDItem.Create(AOwner: TComponent);
begin
  FSpatialData := AOwner;
  FGameObject := nil;
  FGroup := nil;
  ResetProperties;
  inherited Create(AOwner);
end;
{ @end $5F3120 }

{ @routine $5F3178 TXGroupHUDItem_ResetProperties }
procedure TXGroupHUDItem.ResetProperties;
begin
  FGroupHUDAlwaysShow := True;
  FGroupHUDAutoDestroy := True;
  FGroupHUDMinDistance := 1.0;
  FGroupHUDMidDistance := 10.0;
  FGroupHUDMaxDistance := 100.0;
  FGroupHUDMinScaleDistance := 10.0;
  FGroupHUDMaxScaleDistance := 30.0;
  FGroupHUDTerrainOffset := 1.0;
  FGroupHUDMinScale := 1.0;
  FGroupHUDMaxScale := 1.0;
  FGroupHUDEnabled := True;
end;
{ @end $5F3178 }

{ @routine $5F31E0 TXGroupHUDItem_DoProgress }
procedure TXGroupHUDItem.DoProgress(const Times: TProgressTimes);
begin
  if FGroupHUDAutoDestroy and (((FGroup <> nil) and (FGroup.GetCountGameObjects = 0)) or
     ((FGroup = nil) and (FGameObject = nil))) then Destroy
  else inherited DoProgress(Times);
end;
{ @end $5F31E0 }

{ @routine $5F3230 TXGroupHUDItem_GetWorldPos }
function TXGroupHUDItem.GetWorldPos: TAffineVector;
begin
  Result := NullVector;
  if FGroup <> nil then
  begin
    if FGroup.Flagman = nil then
    begin
      Result := FGroup.Position;
      TXProject(TXPlayer(FGroup.GetPlayer).FOwner.Project).TerrainRayCast(Result[0], Result[2], Result[1]);
    end
    else Result := AffineVectorMake(FGroup.Flagman.GetAbsolutePosition);
  end
  else if FGameObject <> nil then
    Result := AffineVectorMake(FGameObject.GetAbsolutePosition)
  else Exit;
  Result[1] := Result[1] + FGroupHUDTerrainOffset;
end;
{ @end $5F3230 }

{ @routine $5F32D8 TXGroupHUDItem_PrepareRender }
procedure TXGroupHUDItem.PrepareRender(var RCI: TRenderContextInfo);
var
  Target, Center, Direction, Intersection, Nearest: TVector;
  CenterAffine: TAffineVector absolute Center;
  DirectionAffine: TAffineVector absolute Direction;
  IntersectionAffine: TAffineVector absolute Intersection;
  FarCorners: array[0..3] of TVector;
  NearestDistance, Distance: Single;
begin
  FPositionType := hptHide;
  SetVisible(False);
  if not FGroupHUDEnabled or ((FGroup = nil) and (FGameObject = nil)) then Exit;
  SetVector(Target, GetWorldPos, 0);
  FRenderDepth := VectorDistance(Target, RCI.CameraPosition);
  if (FRenderDepth < FGroupHUDMinDistance) or (FRenderDepth > FGroupHUDMaxDistance) then
    Exit;

  if FRenderDepth >= FGroupHUDMidDistance then
    SetUserBlend(1)
  else
    SetUserBlend(1 - (FGroupHUDMidDistance - FRenderDepth) /
      (FGroupHUDMidDistance - FGroupHUDMinDistance));

  if (FGroupHUDMinScale > 0) and (FGroupHUDMinScale < FGroupHUDMaxScale) then
  begin
    Distance := FGroupHUDMaxScaleDistance - FGroupHUDMinScaleDistance;
    if Distance > 0 then
      FScale.FCoords[0] := ClampValue(OSWGeometry.Lerp(FGroupHUDMinScale, FGroupHUDMaxScale,
        (Distance - (FRenderDepth - FGroupHUDMinScaleDistance)) / Distance),
        FGroupHUDMinScale, FGroupHUDMaxScale)
    else
      FScale.FCoords[0] := FGroupHUDMaxScale;
  end
  else
    FScale.FCoords[0] := 1;
  FScale.FCoords[1] := FScale.FCoords[0];

  if (PlaneEvaluatePoint1(RCI.Frustum.Planes.pLeft, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pRight, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pTop, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pBottom, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pNear, Target) <= 0) then
  begin
    if not FGroupHUDAlwaysShow then Exit;
    Center[3] := 0;
    Intersection[3] := 0;
    with RCI.Frustum.Planes do
    begin
      Cast3PlanesIntersect(pFar, pLeft, pTop, FarCorners[0]);
      Cast3PlanesIntersect(pFar, pRight, pTop, FarCorners[1]);
      Cast3PlanesIntersect(pFar, pRight, pBottom, FarCorners[2]);
      Cast3PlanesIntersect(pFar, pLeft, pBottom, FarCorners[3]);
      Center[0] := (FarCorners[0][0] + FarCorners[1][0] + FarCorners[2][0] + FarCorners[3][0]) / 4;
      Center[1] := (FarCorners[0][1] + FarCorners[1][1] + FarCorners[2][1] + FarCorners[3][1]) / 4;
      Center[2] := (FarCorners[0][2] + FarCorners[1][2] + FarCorners[2][2] + FarCorners[3][2]) / 4;
      NearestDistance := 3.4e38;
      Nearest := Target;
      Direction := VectorDirection(Center, Target);
      if (IntersectLinePlane(Center, Direction, pLeft, @Intersection) = 1) and
         (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
           IntersectionAffine)) > 0.0001) then
      begin
        Distance := VectorDistance(CenterAffine, IntersectionAffine);
        if NearestDistance > Distance then
        begin
          FPositionType := hptStickLeft;
          Nearest := Intersection;
          NearestDistance := Distance;
        end;
      end;
      if (IntersectLinePlane(Center, Direction, pTop, @Intersection) = 1) and
         (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
           IntersectionAffine)) > 0.0001) then
      begin
        Distance := VectorDistance(CenterAffine, IntersectionAffine);
        if NearestDistance > Distance then
        begin
          FPositionType := hptStickTop;
          Nearest := Intersection;
          NearestDistance := Distance;
        end;
      end;
      if (IntersectLinePlane(Center, Direction, pRight, @Intersection) = 1) and
         (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
           IntersectionAffine)) > 0.0001) then
      begin
        Distance := VectorDistance(CenterAffine, IntersectionAffine);
        if NearestDistance > Distance then
        begin
          FPositionType := hptStickRight;
          Nearest := Intersection;
          NearestDistance := Distance;
        end;
      end;
      if (IntersectLinePlane(Center, Direction, pBottom, @Intersection) = 1) and
         (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
           IntersectionAffine)) > 0.0001) then
      begin
        Distance := VectorDistance(CenterAffine, IntersectionAffine);
        if NearestDistance > Distance then
        begin
          FPositionType := hptStickBottom;
          Nearest := Intersection;
        end;
      end;
    end;
    if FPositionType = hptHide then Exit;
    Target := Nearest;
  end
  else
  begin
    if not FGroupHUDAlwaysShow and (PlaneEvaluatePoint1(RCI.Frustum.Planes.pFar, Target) <= 0) then Exit;
    FPositionType := hptFloat;
  end;
  Target := Scene.CurrentBuffer.WorldToScreen(Target);
  FPositionX := OSWGeometry.Round(Target[0]);
  FPositionY := OSWGeometry.Round(Scene.CurrentBuffer.Height - Target[1]);
  SetVisible(True);
end;
{ @end $5F32D8 }

procedure TXGroupHUDItem.PrepareRender1(var RCI: TRenderContextInfo);
var
  Target, Center, Direction, Intersection: TVector;
  CenterAffine: TAffineVector absolute Center;
  DirectionAffine: TAffineVector absolute Direction;
  IntersectionAffine: TAffineVector absolute Intersection;
  Nearest: TVector;
  Corners: array[0..3] of TVector;
  NearestDistance, Distance: Single;
  GroundPlane, LinePlane: THmgPlane;
  TopBehind, BottomBehind: Boolean;
begin
  FPositionType := hptHide;
  SetVisible(False);
  if not FGroupHUDEnabled or ((FGroup = nil) and (FGameObject = nil)) then Exit;
  SetVector(Target, GetWorldPos, 0);
  FRenderDepth := VectorDistance(Target, RCI.CameraPosition);
  if (FRenderDepth < FGroupHUDMinDistance) or (FRenderDepth > FGroupHUDMaxDistance) then
    Exit;

  if FRenderDepth >= FGroupHUDMidDistance then
    SetUserBlend(1)
  else
    SetUserBlend(1 - (FGroupHUDMidDistance - FRenderDepth) /
      (FGroupHUDMidDistance - FGroupHUDMinDistance));

  if (PlaneEvaluatePoint1(RCI.Frustum.Planes.pLeft, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pRight, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pTop, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pBottom, Target) <= 0) or
     (PlaneEvaluatePoint1(RCI.Frustum.Planes.pNear, Target) <= 0) then
  begin
    if not FGroupHUDAlwaysShow then Exit;
    Center[3] := 0;
    Intersection[3] := 0;
    GroundPlane := PlaneMake(Target, YHmgVector);
    with RCI.Frustum.Planes do
    begin
      Cast3PlanesIntersect(GroundPlane, pLeft, pTop, Corners[0]);
      Cast3PlanesIntersect(GroundPlane, pRight, pTop, Corners[1]);
      Cast3PlanesIntersect(GroundPlane, pRight, pBottom, Corners[2]);
      Cast3PlanesIntersect(GroundPlane, pLeft, pBottom, Corners[3]);
      TopBehind := PlaneEvaluatePoint1(pBottom, Corners[0]) < 0;
      BottomBehind := PlaneEvaluatePoint1(pTop, Corners[2]) < 0;
    end;
    if TopBehind then
    begin
      Corners[0] := VectorLerp(RCI.Frustum.ViewPosition, Corners[0], -1);
      Corners[1] := VectorLerp(RCI.Frustum.ViewPosition, Corners[1], -1);
    end;
    if BottomBehind then
    begin
      Corners[2] := VectorLerp(RCI.Frustum.ViewPosition, Corners[2], -1);
      Corners[3] := VectorLerp(RCI.Frustum.ViewPosition, Corners[3], -1);
    end;
    GroundPlane := PlaneMake(Corners[0], Corners[1], Corners[2]);
    Cast3PlanesIntersect(GroundPlane,
      PlaneMake(Corners[0], Corners[2], RCI.Frustum.ViewPosition),
      PlaneMake(Corners[1], Corners[3], RCI.Frustum.ViewPosition), Center);
    LinePlane := PlaneMake(Target, Center, RCI.Frustum.ViewPosition);
    NearestDistance := 3.4e38;
    Nearest := Target;
    Direction := VectorDirection(Center, Target);
    if (IntersectLinePlane(Corners[3], VectorDirection(Corners[3], Corners[0]),
      LinePlane, @Intersection) = 1) and
       (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
         IntersectionAffine)) > 0.0001) then
    begin
      Distance := VectorDistance(CenterAffine, IntersectionAffine);
      if NearestDistance > Distance then
      begin
        FPositionType := hptStickLeft;
        Nearest := Intersection;
        NearestDistance := Distance;
      end;
    end;
    if (IntersectLinePlane(Corners[0], VectorDirection(Corners[0], Corners[1]),
      LinePlane, @Intersection) = 1) and
       (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
         IntersectionAffine)) > 0.0001) then
    begin
      Distance := VectorDistance(CenterAffine, IntersectionAffine);
      if NearestDistance > Distance then
      begin
        FPositionType := hptStickTop;
        Nearest := Intersection;
        NearestDistance := Distance;
      end;
    end;
    if (IntersectLinePlane(Corners[1], VectorDirection(Corners[1], Corners[2]),
      LinePlane, @Intersection) = 1) and
       (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
         IntersectionAffine)) > 0.0001) then
    begin
      Distance := VectorDistance(CenterAffine, IntersectionAffine);
      if NearestDistance > Distance then
      begin
        FPositionType := hptStickRight;
        Nearest := Intersection;
        NearestDistance := Distance;
      end;
    end;
    if (IntersectLinePlane(Corners[2], VectorDirection(Corners[2], Corners[3]),
      LinePlane, @Intersection) = 1) and
       (VectorAngleCosine(DirectionAffine, VectorDirection(CenterAffine,
         IntersectionAffine)) > 0.0001) then
    begin
      Distance := VectorDistance(CenterAffine, IntersectionAffine);
      if NearestDistance > Distance then
      begin
        FPositionType := hptStickBottom;
        Nearest := Intersection;
      end;
    end;
    if FPositionType = hptHide then Exit;
    Target := Nearest;
  end
  else
  begin
    if not FGroupHUDAlwaysShow and (PlaneEvaluatePoint1(RCI.Frustum.Planes.pFar, Target) <= 0) then Exit;
    FPositionType := hptFloat;
  end;
  Target := Scene.CurrentBuffer.WorldToScreen(Target);
  FPositionX := OSWGeometry.Round(Target[0]);
  FPositionY := OSWGeometry.Round(Scene.CurrentBuffer.Height - Target[1]);
  SetVisible(True);
end;

{ @routine $5F3888 TXGroupHUDCollection_Create }
constructor TXGroupHUDCollection.Create(AOwner: TComponent);
begin
  FRestrictLines := TVectorList.Create;
  FRestrictLines.ReleaseOnClear := False;
  inherited Create(AOwner);
  ResetProperties;
end;
{ @end $5F3888 }

{ @routine $5F38EC TXGroupHUDCollection_Destroy }
destructor TXGroupHUDCollection.Destroy;
begin
  FRestrictLines.Free;
  inherited Destroy;
end;
{ @end $5F38EC }

{ @routine $5F391C TXGroupHUDCollection_AddGroup }
function TXGroupHUDCollection.AddGroup(Group: TXGroup): TXGroupHUDItem;
begin
  Result := GetGroupHUDItemByHandle(Group);
  if (Result = nil) and (Group <> nil) then
  begin
    Result := TXGroupHUDItem(AddNewChild(TXGroupHUDItem));
    Result.FSpatialData := Self;
    Result.FGroup := Group;
    Result.FGameObject := nil;
    Result.FGroupHUDAlwaysShow := FGroupHUDAlwaysShow;
    Result.FGroupHUDAutoDestroy := FGroupHUDAutoDestroy;
    Result.FGroupHUDTerrainOffset := FGroupHUDTerrainOffset;
    Result.FGroupHUDMinDistance := FGroupHUDMinDistance;
    Result.FGroupHUDMidDistance := FGroupHUDMidDistance;
    Result.FGroupHUDMaxDistance := FGroupHUDMaxDistance;
    Result.FGroupHUDMinScaleDistance := FGroupHUDMinScaleDistance;
    Result.FGroupHUDMaxScaleDistance := FGroupHUDMaxScaleDistance;
    Result.FGroupHUDMinScale := FGroupHUDMinScale;
    Result.FGroupHUDMaxScale := FGroupHUDMaxScale;
  end;
end;
{ @end $5F391C }

{ @routine $5F39D8 TXGroupHUDCollection_AddGameObject }
function TXGroupHUDCollection.AddGameObject(agameobject: TXGameObject): TXGroupHUDItem;
begin
  Result := GetGameObjectHUDItemByHandle(agameobject);
  if (Result = nil) and (agameobject <> nil) then
  begin
    Result := TXGroupHUDItem(AddNewChild(TXGroupHUDItem));
    Result.FSpatialData := Self;
    Result.FGroup := nil;
    Result.FGameObject := agameobject;
    Result.FGroupHUDAlwaysShow := FGroupHUDAlwaysShow;
    Result.FGroupHUDAutoDestroy := FGroupHUDAutoDestroy;
    Result.FGroupHUDTerrainOffset := FGroupHUDTerrainOffset;
    Result.FGroupHUDMinDistance := FGroupHUDMinDistance;
    Result.FGroupHUDMidDistance := FGroupHUDMidDistance;
    Result.FGroupHUDMaxDistance := FGroupHUDMaxDistance;
    Result.FGroupHUDMinScaleDistance := FGroupHUDMinScaleDistance;
    Result.FGroupHUDMaxScaleDistance := FGroupHUDMaxScaleDistance;
    Result.FGroupHUDMinScale := FGroupHUDMinScale;
    Result.FGroupHUDMaxScale := FGroupHUDMaxScale;
  end;
end;
{ @end $5F39D8 }

{ @routine $5F3A94 TXGroupHUDCollection_DeleteGroup }
procedure TXGroupHUDCollection.DeleteGroup(Group: TXGroup);
begin
  GetGroupHUDItemByHandle(Group).Free;
end;
{ @end $5F3A94 }

{ @routine $5F3AAC TXGroupHUDCollection_DeletePlayer }
procedure TXGroupHUDCollection.DeletePlayer(Player: TXPlayer);
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    if Get(I).FSpatialData = Self then
      if ((TXGroupHUDItem(Get(I)).FGroup <> nil) and
          (TXGroupHUDItem(Get(I)).FGroup.GetPlayer = Player)) or
         ((TXGroupHUDItem(Get(I)).FGameObject <> nil) and
          (TXGroupHUDItem(Get(I)).FGameObject.FOwnerPlayer = Player)) then
        Get(I).Free;
end;
{ @end $5F3AAC }

{ @routine $5F3B40 TXGroupHUDCollection_DeleteGameObject }
procedure TXGroupHUDCollection.DeleteGameObject(agameobject: TXGameObject);
begin
  GetGameObjectHUDItemByHandle(agameobject).Free;
end;
{ @end $5F3B40 }

{ @routine $5F3B58 TXGroupHUDCollection_GetGroupHUDItemByHandle }
function TXGroupHUDCollection.GetGroupHUDItemByHandle(Group: TXGroup): TXGroupHUDItem;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    if (Get(I).FSpatialData = Self) and
       (TXGroupHUDItem(Get(I)).FGroup = Group) then
    begin
      Result := TXGroupHUDItem(Get(I));
      Exit;
    end;
  Result := nil;
end;
{ @end $5F3B58 }

{ @routine $5F3BA8 TXGroupHUDCollection_GetGameObjectHUDItemByHandle }
function TXGroupHUDCollection.GetGameObjectHUDItemByHandle(agameobject: TXGameObject): TXGroupHUDItem;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    if (Get(I).FSpatialData = Self) and
       (TXGroupHUDItem(Get(I)).FGameObject = agameobject) then
    begin
      Result := TXGroupHUDItem(Get(I));
      Exit;
    end;
  Result := nil;
end;
{ @end $5F3BA8 }

{ @routine $5F3BF8 TXGroupHUDCollection_ResetProperties }
procedure TXGroupHUDCollection.ResetProperties;
begin
  FGroupHUDAlwaysShow := True;
  FGroupHUDAutoDestroy := True;
  FGroupHUDMinDistance := 1.0;
  FGroupHUDMidDistance := 10.0;
  FGroupHUDMaxDistance := 100.0;
  FGroupHUDMinScaleDistance := 10.0;
  FGroupHUDMaxScaleDistance := 30.0;
  FGroupHUDTerrainOffset := 1.0;
  FGroupHUDMinScale := 0.0;
  FGroupHUDMaxScale := 0.0;
end;
{ @end $5F3BF8 }

{ @routine $5F3C54 TXGroupHUDCollection_RestrictLinesAddBottom }
procedure TXGroupHUDCollection.RestrictLinesAddBottom(x1, x2, y: Integer);
begin
  FRestrictLines.Add(x1, x2, y, 3);
end;
{ @end $5F3C54 }

{ @routine $5F3C98 TXGroupHUDCollection_RestrictLinesAddLeft }
procedure TXGroupHUDCollection.RestrictLinesAddLeft(y1, y2, x: Integer);
begin
  FRestrictLines.Add(y1, y2, x, 0);
end;
{ @end $5F3C98 }

{ @routine $5F3CDC TXGroupHUDCollection_RestrictLinesAddRight }
procedure TXGroupHUDCollection.RestrictLinesAddRight(y1, y2, x: Integer);
begin
  FRestrictLines.Add(y1, y2, x, 2);
end;
{ @end $5F3CDC }

{ @routine $5F3D20 TXGroupHUDCollection_RestrictLinesAddTop }
procedure TXGroupHUDCollection.RestrictLinesAddTop(x1, x2, y: Integer);
begin
  FRestrictLines.Add(x1, x2, y, 1);
end;
{ @end $5F3D20 }

{ @routine $5F3D64 TXGroupHUDCollection_RestrictLinesClear }
procedure TXGroupHUDCollection.RestrictLinesClear;
begin
  FRestrictLines.Clear;
end;
{ @end $5F3D64 }

{ @routine $5F3D70 TXGroupHUDCollection_DoRestrict }
procedure TXGroupHUDCollection.DoRestrict(Item: TXGroupHUDItem);
var
  I, X, Y, X1, Y1, X2, Y2: Integer;
begin
  for I := FRestrictLines.Count - 1 downto 0 do
    case OSWGeometry.Round(FRestrictLines.Get(I)[3]) of
      0:
        begin
          Y1 := OSWGeometry.Round(FRestrictLines.Get(I)[0]);
          Y2 := OSWGeometry.Round(FRestrictLines.Get(I)[1]);
          X := OSWGeometry.Round(FRestrictLines.Get(I)[2]);
          if IsInRange(Item.FPositionY, Y1, Y2) then
            if Item.FPositionX < X then
              Item.FPositionX := X;
        end;
      1:
        begin
          X1 := OSWGeometry.Round(FRestrictLines.Get(I)[0]);
          X2 := OSWGeometry.Round(FRestrictLines.Get(I)[1]);
          Y := OSWGeometry.Round(FRestrictLines.Get(I)[2]);
          if IsInRange(Item.FPositionX, X1, X2) then
            if Item.FPositionY < Y then
              Item.FPositionY := Y;
        end;
      2:
        begin
          Y1 := OSWGeometry.Round(FRestrictLines.Get(I)[0]);
          Y2 := OSWGeometry.Round(FRestrictLines.Get(I)[1]);
          X := OSWGeometry.Round(FRestrictLines.Get(I)[2]);
          if IsInRange(Item.FPositionY, Y1, Y2) then
          begin
            if Item.FPositionX + Item.FLogicWidth > X then
              Item.FPositionX := X - Item.FLogicWidth;
          end;
        end;
      3:
        begin
          X1 := OSWGeometry.Round(FRestrictLines.Get(I)[0]);
          X2 := OSWGeometry.Round(FRestrictLines.Get(I)[1]);
          Y := OSWGeometry.Round(FRestrictLines.Get(I)[2]);
          if IsInRange(Item.FPositionX, X1, X2) then
          begin
            if Item.FPositionY + Item.FLogicHeight > Y then
              Item.FPositionY := Y - Item.FLogicHeight;
          end;
        end;
    end;
  if Item.FPositionX < 0 then
    Item.FPositionX := 0
  else if Item.FPositionX + Item.FLogicWidth > FLogicWidth then
    Item.FPositionX := FLogicWidth - Item.FLogicWidth;
  if Item.FPositionY < 0 then
    Item.FPositionY := 0
  else if Item.FPositionY + Item.FLogicHeight > FLogicHeight then
    Item.FPositionY := FLogicHeight - Item.FLogicHeight;
end;
{ @end $5F3D70 }

{ @routine $5F40E4 TXGroupHUDCollection_DoPrepareRender }
procedure TXGroupHUDCollection.DoPrepareRender(var RCI: TRenderContextInfo);
var
  Item: TXGroupHUDItem;
  Index: Integer;
begin
  for Index := GetCount - 1 downto 0 do
  begin
    if Get(Index).FSpatialData <> Self then Continue;
    Item := TXGroupHUDItem(Get(Index));
    Item.PrepareRender(RCI);
    if Item.FPositionType = hptHide then Continue;
    DoRestrict(Item);
  end;
end;
{ @end $5F40E4 }

{ @routine $5F4140 TXGroupHUDCollection_DoSortRender }
procedure TXGroupHUDCollection.DoSortRender(First, Last: Integer);
var
  Left, Right: Integer;
  Pivot: TXGroupHUDItem;
  Item: TObject;
begin
  if Last - First > 1 then
    repeat
      Left := ClampValue(First, 0, GetCount - 1);
      Right := ClampValue(Last, 0, GetCount - 1);
      if Get(Left).FSpatialData <> Self then
        First := ClampValue(Left + 1, 0, GetCount - 1)
      else
      begin
        Pivot := TXGroupHUDItem(Get((First + Last) shr 1));
        if IsNan(Pivot.FRenderDepth) then Exit;
        repeat
          while (Left < GetCount - 1) and
            ((Get(Left).FSpatialData <> Self) or
             IsNan(TXGroupHUDItem(Get(Left)).FRenderDepth) or
             (TXGroupHUDItem(Get(Left)).FRenderDepth > Pivot.FRenderDepth)) do
            Inc(Left);
          while (Right > 0) and
            ((Get(Right).FSpatialData <> Self) or
             IsNan(TXGroupHUDItem(Get(Right)).FRenderDepth) or
             (TXGroupHUDItem(Get(Right)).FRenderDepth < Pivot.FRenderDepth)) do
            Dec(Right);
          if (Left <= Right) and (Left >= 0) and (Left < GetCount) and
            (Right >= 0) and (Right < GetCount) then
          begin
            Item := FChildren.Get(Left);
            FChildren.Put(Left, FChildren.Get(Right));
            FChildren.Put(Right, Item);
            Left := ClampValue(Left + 1, 0, GetCount - 1);
            Right := ClampValue(Right - 1, 0, GetCount - 1);
          end;
        until Left > Right;
        if First < Right then DoSortRender(First, Right);
        First := Left;
      end;
    until Left >= Last;
end;
{ @end $5F4140 }

{ @routine $5F4328 TXGroupHUDCollection_DoRender }
procedure TXGroupHUDCollection.DoRender(var RCI: TRenderContextInfo;
  RenderSelf, RenderChildren: Boolean);
var
  UnreferencedPositions: array[0..1] of TAffineVector;
begin
  Scene.BeginUpdate;
  try
    DoPrepareRender(RCI);
    if GetCount > 1 then
      DoSortRender(0, GetCount - 1);
  except
  end;
  Scene.EndUpdate;
  inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $5F4328 }

// @unit-initialization $5F43E8
// @unit-finalization $5F43B8
initialization
  RegisterGuiClass(TXGroupHUDCollection);
end.
