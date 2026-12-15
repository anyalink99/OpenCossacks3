unit XEditorBrushes;

interface

uses OSWSerializer, OSWGeometryBB, OSWMisc, OSWState, Classes, OSWScene, OSWGeometry, OSWPersistentClasses, OSWTexture;

type
  TXEditorBrushMode = (ebmNone, ebmMove, ebmRotate, ebmScale); // @size $01
  TXEditorBrushIntersectionVector = (ebivXVector, ebivYVector, ebivZVector); // @size $01
  TXEditorBrushIntersectionVectors = set of TXEditorBrushIntersectionVector; // @size $01
  TXBrushSceneObject = class(TObject) // @size $38
  public
    SceneObject: TOSWBaseSceneObject; // @offset $04
    OriginOffset: TAffineVector; // @offset $08
    OriginalPosition: TAffineVector; // @offset $14
    OriginalDirection: TAffineVector; // @offset $20
    OriginalUp: TAffineVector; // @offset $2C
  end;

  TXEditorBrushIntersection = record // @size $C4
    Mode: TXEditorBrushMode; // @offset $00
    Axes: TXEditorBrushIntersectionVectors; // @offset $01
    Target: TXBrushSceneObject; // @offset $04
    Bounds: TBoundingBox; // @offset $08
    Origin: TAffineVector; // @offset $88
    XAxis: TAffineVector; // @offset $94
    YAxis: TAffineVector; // @offset $A0
    ZAxis: TAffineVector; // @offset $AC
    Hit: TAffineVector; // @offset $B8
  end;

  TXEditorBrush = class(TOSWBaseSceneObject) // @size $21C
  public
    function CalcManipulator(var Index: Integer; var Bounds: TBoundingBox; var Origin, XAxis, YAxis, ZAxis: TAffineVector): Boolean; // @addr $743ED8
    procedure UpdateMouseRay(X, Y: Integer); // @addr $7445E8
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $743EA0 @slot $10 @ida "void __usercall $name(void *Self@<eax>, void *AComponent@<edx>, unsigned __int8 Operation@<cl>);"
    procedure RemoveTargetObject(Target: TOSWBaseSceneObject); // @addr $743E6C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $742E9C
    destructor Destroy; override; // @addr $742E64
    constructor Create(AOwner: TComponent); override; // @addr $742C94
    function IsIntersectSide(const Origin, First, Second: TAffineVector; var Hit: TAffineVector): Boolean; // @addr $744904
    function IsIntersectRotation(const Tangent, Axis, Origin: TAffineVector; var Hit: TAffineVector): Boolean; // @addr $7447C8
    function MouseMove(X, Y: Integer): Boolean; // @addr $742EA0
    procedure UpdateIntersection; // @addr $742EC8
    procedure AddTargetObject(Target: TOSWBaseSceneObject); // @addr $743DA8
    function IndexOfTargetObject(Target: TOSWBaseSceneObject): Integer; // @addr $743DE8
    procedure ClearTargetObjects; // @addr $743D9C
    function GetTargetsCount: Integer; // @addr $743E60
    function GetTargetObjectByIndex(Index: Integer): TXBrushSceneObject; // @addr $743E24
    function IsIntersectTriSide(const Point: TAffineVector; var Hit: TAffineVector): Boolean; // @addr $7449B0
    function IsIntersectMove(const Point: TAffineVector; var Hit: TAffineVector): Boolean; // @addr $74476C
    function IsIntersectScale(const Point: TAffineVector; var Hit: TAffineVector): Boolean; // @addr $7446FC
    function GetRotationRay(Axis: TAffineVector): TAffineVector; // @addr $744564 @ida "void __usercall $name(void *Self@<eax>, float *Axis@<edx>, float *Result@<ecx>);"
    function GetMovePosition(const Origin, Axis: TAffineVector): TAffineVector; // @addr $74452C @ida "void __userpurge $name(void *Self@<eax>, float *Origin@<edx>, float *Axis@<ecx>, float *Result@<^0>);"
    function GetScalePosition(const Origin, Axis: TAffineVector): TAffineVector; // @addr $7444F4 @ida "void __userpurge $name(void *Self@<eax>, float *Origin@<edx>, float *Axis@<ecx>, float *Result@<^0>);"
    procedure EndTransform(const Intersection: TXEditorBrushIntersection); // @addr $744AF8
    procedure BeginTransform(const Intersection: TXEditorBrushIntersection); // @addr $744A0C @ida "void __usercall $name(void *Self@<eax>, const TXEditorBrushIntersection *Intersection@<edx>);"
    procedure TransformMoveObjects(const Intersection: TXEditorBrushIntersection; Position: TAffineVector); // @addr $744B50 @ida "void __usercall $name(void *Self@<eax>, const TXEditorBrushIntersection *Intersection@<edx>, TAffineVector *Position@<ecx>);"
    procedure TransformRotateObjects(const Intersection: TXEditorBrushIntersection; Axis: TAffineVector; Angle: Single); // @addr $744BFC @ida "void __userpurge $name(void *Self@<eax>, const TXEditorBrushIntersection *Intersection@<edx>, TAffineVector *Axis@<ecx>, float Angle@<^0>);"
  public
    Targets: TPersistentObjectList; // @offset $A0
    XYColor: TVector; // @offset $A4
    YZColor: TVector; // @offset $B4
    ZXColor: TVector; // @offset $C4
    PlaneSize: Single; // @offset $D4
    CenterHitRadius: Single; // @offset $D8
    XAxisColor: TVector; // @offset $DC
    YAxisColor: TVector; // @offset $EC
    ZAxisColor: TVector; // @offset $FC
    AxisLength: Single; // @offset $10C
    ArrowLength: Single; // @offset $110
    ArrowRadius: Single; // @offset $114
    ArrowBottom: Single; // @offset $118
    ScaleBoxSize: Single; // @offset $11C
    BoundingBoxColor: TVector; // @offset $120
    FMode: TXEditorBrushMode; // @offset $130
    FShowGroupTransform: Boolean; // @offset $131
    FShowWorldTransform: Boolean; // @offset $132
    RayOrigin: TAffineVector; // @offset $134
    RayDirection: TAffineVector; // @offset $140
    SelectedTransform: TXEditorBrushIntersection; // @offset $14C
    FShowBoundingBox: Boolean; // @offset $210
    FShowCustAABBinSP: Boolean; // @offset $211
    FProject: TObject; // @offset $214
    FShowTerrainBrush: Boolean; // @offset $218
    FShowTrackPoints: Boolean; // @offset $219
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure DrawRotate(var RCI: TRenderContextInfo; AxisID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis: TAffineVector; Color: TVector); // @unbound
    procedure DrawScale(var RCI: TRenderContextInfo; AxisID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis: TAffineVector; Color: TVector); // @unbound
    procedure DrawMove(var RCI: TRenderContextInfo; AxisID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis: TAffineVector; Color: TVector); // @unbound
    procedure DrawAxesSide(var RCI: TRenderContextInfo; Axis1ID, Axis2ID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis1, Axis2: TAffineVector; SideColor, Color1, Color2: TVector); // @unbound
    procedure DrawManipulator(var RCI: TRenderContextInfo; Target: TXBrushSceneObject; const Bounds: THmgBoundingBox; const Origin, XAxis, YAxis, ZAxis: TAffineVector); // @unbound
    procedure BuildListRectangle(Obj: TOSWBaseSceneObject; OffsetX, OffsetZ, RadiusX, RadiusZ, Height: Single; FollowTerrain: Boolean); // @unbound
    procedure BuildListEllipse(Obj: TOSWBaseSceneObject; var RCI: TRenderContextInfo; X, Y, RadiusX, RadiusY, GroundRadiusX, GroundRadiusY, Height: Single; FollowTerrain: Boolean); // @unbound
    procedure BuildListPicked(Obj: TOSWBaseSceneObject; var RCI: TRenderContextInfo); // @unbound
    procedure DrawTerrainBrush(var RCI: TRenderContextInfo; X, Y, RadiusX, RadiusY, Height: Single; FollowTerrain, Ellipse, Rectangle, Cross: Boolean); // @unbound
    procedure BuildListTrackPoint(Obj: TOSWBaseSceneObject; var RCI: TRenderContextInfo); // @unbound
    procedure DrawBoundingBox(var RCI: TRenderContextInfo; Bounds: THmgBoundingBox); // @unbound
  end;

implementation

uses {$IFDEF EDITOR}XBrush,{$ENDIF} OSWOpenGL, XGroup, XTrackPoint, XProject, XTerrain, XProperty, XTypes, XMath, XGameObject, XSpacePartition;
{ @routine $742C94 TXEditorBrush_Create }
constructor TXEditorBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
  FMode := ebmMove;
  FShowBoundingBox := True;
  FShowCustAABBinSP := False;
  XYColor := clrYellow;
  XYColor[3] := 0.2;
  YZColor := clrYellow;
  YZColor[3] := 0.2;
  ZXColor := clrYellow;
  ZXColor[3] := 0.2;
  PlaneSize := 0.1;
  CenterHitRadius := PlaneSize / 3;
  XAxisColor := clrRed;
  YAxisColor := clrLime;
  ZAxisColor := clrBlue;
  AxisLength := 0.4;
  ArrowLength := 0.1;
  ArrowRadius := 0.01;
  ArrowBottom := 0.015;
  ScaleBoxSize := 0.03;
  BoundingBoxColor := clrWhite;
  BoundingBoxColor[3] := 0.5;
  FShowGroupTransform := True;
  FShowWorldTransform := False;
  Targets := TPersistentObjectList.Create;
  RayOrigin := NullVector;
  RayDirection := XVector;
  FProject := nil;
  FShowTerrainBrush := True;
  FShowTrackPoints := False;
end;
{ @end $742C94 }

{ @routine $742E64 TXEditorBrush_Destroy }
destructor TXEditorBrush.Destroy;
begin
  ClearTargetObjects;
  Targets.Free;
  inherited Destroy;
end;
{ @end $742E64 }

procedure TXEditorBrush.BuildListEllipse(Obj: TOSWBaseSceneObject; var RCI: TRenderContextInfo; X, Y, RadiusX, RadiusY, GroundRadiusX, GroundRadiusY, Height: Single; FollowTerrain: Boolean);
const
  Midpoint = 0;
var
  UnusedVertex: TAffineVector;
  Vertex: TAffineVector;
  Delta: TVector;
  I, Segments: Integer;
  WestX, NorthX, EastX, SouthX: Single;
  WestY, NorthY, EastY, SouthY: Single;
  WestHeight, NorthHeight, EastHeight, SouthHeight: Single;
  GroundHeight, Across, Along, Distance, Angle, Step, NearRadius, FarRadius: Single;

  procedure IntPoint(var PX, PY: Single; CenterX, CenterY, PointX, PointY: Single);
  begin
    PX := CenterX - (CenterX - PointX);
    PY := CenterY - (CenterY - PointY);
  end;

begin
  Delta := VectorSubtract(RCI.CameraPosition, Obj.FPosition.AsVector);
  Delta[3] := 0;
  Distance := VectorNorm(Delta);
  FarRadius := FScene.CurrentCamera.DepthOfView * 0.65;
  if Distance > Sqr(FarRadius) then Segments := 2
  else
  begin
    NearRadius := FScene.CurrentCamera.DepthOfView * 0.2;
    if Distance > Sqr(NearRadius) then Segments := 4 else Segments := 8;
  end;
  Step := Pi / Segments;
  SetVector(Vertex, Obj.FUp.X, Obj.FUp.Y, Obj.FUp.Z);
  if Abs(Vertex[0]) > 1E-6 then Angle := (Sign(Vertex[0]) + 1) * (Pi / 2) + ArcTan(Vertex[2] / Vertex[0])
  else Angle := Sign(Vertex[2]) * (-Pi / 2);
  Angle := Pi / 2 + Angle;
  glBegin(GL_LINE_STRIP);
  WestX := -RadiusX;
  NorthX := 0;
  EastX := RadiusX;
  SouthX := 0;
  WestY := RadiusY * Sqrt(1 - Sqr(WestX / RadiusX));
  NorthY := RadiusY * Sqrt(1 - Sqr(NorthX / RadiusX));
  EastY := RadiusY * Sqrt(1 - Sqr(EastX / RadiusX));
  SouthY := -RadiusY * Sqrt(1 - Sqr(SouthX / RadiusX));
  IntPoint(X, Y, Obj.FPosition.X, -Obj.FPosition.Z,
    Obj.FPosition.X + WestX / RadiusX * GroundRadiusX,
    -(Obj.FPosition.Z + WestY / RadiusY * GroundRadiusY));
  WestHeight := gProject.GetTerrain.RayCastIntersect2(X, Y);
  IntPoint(X, Y, Obj.FPosition.X, -Obj.FPosition.Z,
    Obj.FPosition.X + NorthX / RadiusX * GroundRadiusX,
    -(Obj.FPosition.Z + NorthY / RadiusY * GroundRadiusY));
  NorthHeight := gProject.GetTerrain.RayCastIntersect2(X, Y);
  IntPoint(X, Y, Obj.FPosition.X, -Obj.FPosition.Z,
    Obj.FPosition.X + EastX / RadiusX * GroundRadiusX,
    -(Obj.FPosition.Z + EastY / RadiusY * GroundRadiusY));
  EastHeight := gProject.GetTerrain.RayCastIntersect2(X, Y);
  IntPoint(X, Y, Obj.FPosition.X, -Obj.FPosition.Z,
    Obj.FPosition.X + SouthX / RadiusX * GroundRadiusX,
    -(Obj.FPosition.Z + SouthY / RadiusY * GroundRadiusY));
  SouthHeight := gProject.GetTerrain.RayCastIntersect2(X, Y);
  for I := -Segments to Segments do
  begin
    Across := Sin(I * Step) * RadiusX;
    Along := Cos(I * Step) * RadiusY;
    IntPoint(X, Y, Obj.FPosition.X, -Obj.FPosition.Z,
      Obj.FPosition.X + Across / RadiusX * GroundRadiusX,
      -(Obj.FPosition.Z + Along / RadiusY * GroundRadiusY));
    if FollowTerrain then
    begin
      if Along > 0 then
      begin
        if I <= Midpoint then GroundHeight := WestHeight + (NorthHeight - WestHeight) / (Segments + Midpoint) * (2 * I + Segments)
        else GroundHeight := NorthHeight + (EastHeight - NorthHeight) / (Segments - Midpoint) * (2 * I - Midpoint);
      end
      else if I <= Midpoint then GroundHeight := WestHeight + (SouthHeight - WestHeight) / (Segments + Midpoint) * (2 * (-I - Segments) + Segments)
      else GroundHeight := SouthHeight + (EastHeight - SouthHeight) / (Segments - Midpoint) * (2 * (Segments - I) - Midpoint);
    end
    else GroundHeight := Obj.FPosition.Y;
    GroundHeight := GroundHeight / Obj.FScale.Y - Obj.FPosition.Y / Obj.FScale.Y + 0.5;
    SetVector(Vertex, Along, -Across, 0);
    Vertex := VectorRotateAroundZ(Vertex, Angle);
    Across := Vertex[0];
    Along := Vertex[1];
    glVertex3f(Along, Across, GroundHeight + Height);
  end;
  glEnd;
end;

procedure TXEditorBrush.BuildListRectangle(Obj: TOSWBaseSceneObject; OffsetX, OffsetZ, RadiusX, RadiusZ, Height: Single; FollowTerrain: Boolean);
var
  GroundHeight: Single;
  Matrix: TMatrix;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  Matrix := Obj.MatrixAsAddress^;
  InvertMatrix(Matrix);
  glMultMatrixf(@Matrix);
  RadiusX := RadiusX * Obj.FScale.X;
  RadiusZ := RadiusZ * Obj.FScale.Z;
  Height := Height * Obj.FScale.Y;
  glBegin(GL_TRIANGLE_FAN);
  if FollowTerrain then
  begin
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + Obj.FPosition.X, -(OffsetZ + Obj.FPosition.Z));
    glTexCoord2f(0.5, 0.5);
    glVertex3f(OffsetX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + RadiusX + Obj.FPosition.X, -(OffsetZ + RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(1, 1);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + RadiusX + Obj.FPosition.X, -(OffsetZ + Obj.FPosition.Z));
    glTexCoord2f(1, 0.5);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + RadiusX + Obj.FPosition.X, -(OffsetZ - RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(1, 0);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ - RadiusZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + Obj.FPosition.X, -(OffsetZ - RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(0.5, 0);
    glVertex3f(OffsetX + Obj.FPosition.X, GroundHeight + Height, OffsetZ - RadiusZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX - RadiusX + Obj.FPosition.X, -(OffsetZ - RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(0, 0);
    glVertex3f(OffsetX - RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ - RadiusZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX - RadiusX + Obj.FPosition.X, -(OffsetZ + Obj.FPosition.Z));
    glTexCoord2f(0, 0.5);
    glVertex3f(OffsetX - RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX - RadiusX + Obj.FPosition.X, -(OffsetZ + RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(0, 1);
    glVertex3f(OffsetX - RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + Obj.FPosition.X, -(OffsetZ + RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(0.5, 1);
    glVertex3f(OffsetX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
    GroundHeight := gProject.GetTerrain.RayCastIntersect2(OffsetX + RadiusX + Obj.FPosition.X, -(OffsetZ + RadiusZ + Obj.FPosition.Z));
    glTexCoord2f(1, 1);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, GroundHeight + Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
  end
  else
  begin
    glTexCoord2f(0.5, 0.5);
    glVertex3f(OffsetX + Obj.FPosition.X, Height, OffsetZ + Obj.FPosition.Z);
    glTexCoord2f(1, 1);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
    glTexCoord2f(1, 0.5);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, Height, OffsetZ + Obj.FPosition.Z);
    glTexCoord2f(1, 0);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, Height, OffsetZ - RadiusZ + Obj.FPosition.Z);
    glTexCoord2f(0.5, 0);
    glVertex3f(OffsetX + Obj.FPosition.X, Height, OffsetZ - RadiusZ + Obj.FPosition.Z);
    glTexCoord2f(0, 0);
    glVertex3f(OffsetX - RadiusX + Obj.FPosition.X, Height, OffsetZ - RadiusZ + Obj.FPosition.Z);
    glTexCoord2f(0, 0.5);
    glVertex3f(OffsetX - RadiusX + Obj.FPosition.X, Height, OffsetZ + Obj.FPosition.Z);
    glTexCoord2f(0, 1);
    glVertex3f(OffsetX - RadiusX + Obj.FPosition.X, Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
    glTexCoord2f(0.5, 1);
    glVertex3f(OffsetX + Obj.FPosition.X, Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
    glTexCoord2f(1, 1);
    glVertex3f(OffsetX + RadiusX + Obj.FPosition.X, Height, OffsetZ + RadiusZ + Obj.FPosition.Z);
  end;
  glEnd;
  glPopMatrix;
end;

procedure TXEditorBrush.BuildListPicked(Obj: TOSWBaseSceneObject; var RCI: TRenderContextInfo);
var
  Radius, ScaledRadius: Single;
  Color: TVector;
begin
  with TXGameObject(Obj) do
    if Assigned(FObjectData) and FObjectData.GetPropertyEnabled(FObjectData.SelectionProperty) then
      if FObjectData.SelectionProperty.SelectionOption = stoCircle then
      begin
        RCI.States.Disable(stLighting);
        RCI.States.SetLineWidth(FObjectData.SelectionProperty.SelectionWidth);
        RCI.States.Enable(stBlend);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        SetVector(Color, FObjectData.SelectionProperty.SelectionColor.Channels);
        glColor4fv(@Color);
        Radius := FObjectData.SelectionProperty.SelectionSize;
        if FObjectData.SelectionProperty.SelectionAutoScale then ScaledRadius := Radius * Obj.FScale.X
        else ScaledRadius := Radius;
        BuildListEllipse(Obj, RCI, 0, 0, Radius, Radius, ScaledRadius, ScaledRadius,
          FObjectData.SelectionProperty.SelectionOffsetY, FObjectData.SelectionProperty.SelectionTerrainCollide);
        glColor4fv(@clrWhite);
      end
      else if FObjectData.SelectionProperty.SelectionOption = stoTexture then
      begin
        FObjectData.SelectionProperty.Material.Apply(RCI);
        repeat
          BuildListRectangle(Obj, 0, 0, FObjectData.SelectionProperty.SelectionSize, FObjectData.SelectionProperty.SelectionSize,
            FObjectData.SelectionProperty.SelectionOffsetY, FObjectData.SelectionProperty.SelectionTerrainCollide);
        until not FObjectData.SelectionProperty.Material.UnApply(RCI);
      end;
end;

procedure TXEditorBrush.BuildListTrackPoint(Obj: TOSWBaseSceneObject; var RCI: TRenderContextInfo);
var
  Matrix: TMatrix;
  OldSize: Single;
  OldColor: TVector;
  GameObject: TXGameObject;
  Group: TXGroup;
  Lighting, ColorMaterial, Texture2D: Boolean;
  I: Integer;
begin
  ColorMaterial := stColorMaterial in RCI.States.EnabledStates;
  Texture2D := stTexture2D in RCI.States.EnabledStates;
  Lighting := stLighting in RCI.States.EnabledStates;
  OldSize := RCI.States.FPointSize;
  glGetFloatv(GL_CURRENT_COLOR, @OldColor);
  RCI.States.Enable(stColorMaterial);
  RCI.States.Disable(stTexture2D);
  RCI.States.Disable(stLighting);
  RCI.States.SetPointSize(4);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  with TXGameObject(Obj) do
  begin
    Matrix := MatrixAsAddress^;
    InvertMatrix(Matrix);
    glMultMatrixf(@Matrix);
    glBegin(GL_POINTS);
    glColor3f(1, 0, 0);
    if (Integer(FMoveData.FCurrentIndex) >= 0) and (Integer(FMoveData.FCurrentIndex) < FMoveData.GetPointCount) then
    begin
      glVertex3f(FMoveData.GetPointsInfo(Integer(FMoveData.FCurrentIndex)).Position[0],
        gProject.GetTerrain.RayCastIntersect(FMoveData.GetPointsInfo(Integer(FMoveData.FCurrentIndex)).Position[0],
          -FMoveData.GetPointsInfo(Integer(FMoveData.FCurrentIndex)).Position[2]) + 0.102,
        FMoveData.GetPointsInfo(Integer(FMoveData.FCurrentIndex)).Position[2]);
    end;
    glColor3f(1, 1, 1);
    for I := 0 to FMoveData.GetPointCount - 1 do
    begin
      if FMoveData.GetPointsInfo(I).GroupStep = 0 then
        if Integer(FMoveData.FCurrentIndex) <> I then
        begin
          glVertex3f(FMoveData.GetPointsInfo(I).Position[0],
            gProject.GetTerrain.RayCastIntersect(FMoveData.GetPointsInfo(I).Position[0],
              -FMoveData.GetPointsInfo(I).Position[2]) + 0.1,
            FMoveData.GetPointsInfo(I).Position[2]);
        end;
    end;
    glEnd;
    glColor3f(1, 1, 1);
    glBegin(GL_LINE_STRIP);
    for I := 0 to FMoveData.GetPointCount - 1 do
    begin
      glVertex3f(FMoveData.GetPointsInfo(I).Position[0],
        gProject.GetTerrain.RayCastIntersect(FMoveData.GetPointsInfo(I).Position[0],
          -FMoveData.GetPointsInfo(I).Position[2]) + 0.1,
        FMoveData.GetPointsInfo(I).Position[2]);
    end;
    glEnd;
    if (Integer(FMoveData.FCurrentIndex) >= 0) and (Integer(FMoveData.FCurrentIndex) < FMoveData.GetPointCount) then
    begin
      glColor3f(1, 0, 0);
      glBegin(GL_LINE_STRIP);
      glVertex3f(FMoveData.FTargetPosition[0],
        gProject.GetTerrain.RayCastIntersect(FMoveData.FTargetPosition[0],
          -FMoveData.FTargetPosition[2]) + 0.102,
        FMoveData.FTargetPosition[2]);
      glVertex3f(FPosition.X, FPosition.Y + 0.1, FPosition.Z);
      glEnd;
    end;
    glBegin(GL_POINTS);
    glColor3f(0, 1, 0);
    for I := 0 to FMoveData.GetPointCount - 1 do
    begin
      if FMoveData.GetPointsInfo(I).GroupStep > 0 then
      begin
        glVertex3f(FMoveData.GetPointsInfo(I).Position[0],
          gProject.GetTerrain.RayCastIntersect(FMoveData.GetPointsInfo(I).Position[0],
            -FMoveData.GetPointsInfo(I).Position[2]) + 0.101,
          FMoveData.GetPointsInfo(I).Position[2]);
      end;
    end;
    glEnd;
    GameObject := TXGameObject(Obj);
    Group := TXGroup(GameObject.FGroup);
    if Assigned(Group) and (GameObject = Group.Flagman) then
    begin
      RCI.States.SetPointSize(10);
      glBegin(GL_POINTS);
      glColor3f(0, 0, 1);
      for I := 0 to GameObject.FMoveData.GetPointCount - 1 do
      begin
        if FMoveData.GetPointsInfo(I).GroupStep = TXGroup(FGroup).CollectingIndex then
        begin
          glVertex3f(FMoveData.GetPointsInfo(I).Position[0],
            gProject.GetTerrain.RayCastIntersect(FMoveData.GetPointsInfo(I).Position[0],
              -FMoveData.GetPointsInfo(I).Position[2]) + 0.101,
            FMoveData.GetPointsInfo(I).Position[2]);
          Break;
        end;
      end;
      glEnd;
    end;
  end;
  glPopMatrix;
  glColor4fv(@OldColor);
  RCI.States.SetPointSize(OldSize);
  RCI.States.SetGLState(stLighting, Lighting);
  RCI.States.SetGLState(stTexture2D, Texture2D);
  RCI.States.SetGLState(stColorMaterial, ColorMaterial);
end;

{ @routine $742E9C TXEditorBrush_BuildList }
procedure TXEditorBrush.BuildList(var RCI: TRenderContextInfo);
var
  { The Linux game reserves 208 bytes for the editor's floats, vectors, bounds and color. }
  X, Y: Single;
  I: Integer;
  Width, Size: Single;
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  OldDepthFunc: TComparisonFunction;
  Lighting, DepthWrite, DepthTest, Blend, ColorMaterial, Texture2D: Boolean;
  XAxis, YAxis, ZAxis, Origin: TAffineVector;
  Bounds: TBoundingBox;
  Color: TVector;
  Target: TXBrushSceneObject;
begin
  {$IFDEF EDITOR}
  if RCI.IgnoreMaterials then Exit;
  if not TXProject(FProject).IsEditMode and
     (not FShowTrackPoints or (GetTargetsCount = 0)) then Exit;
  if (GetTargetsCount = 0) and not FShowTerrainBrush then Exit;
  if (FMode = ebmNone) and not FShowBoundingBox and not FShowTerrainBrush then Exit;

  with RCI.States do
  begin
    Lighting := stLighting in EnabledStates;
    DepthWrite := DepthWriteMask;
    OldDepthFunc := DepthFunc;
    DepthTest := stDepthTest in RCI.States.EnabledStates;
    Width := LineWidth;
    Source := BlendSourceAlpha;
    Destination := BlendDestinationAlpha;
    Blend := stBlend in RCI.States.EnabledStates;
    glGetFloatv(GL_CURRENT_COLOR, @Color);
    ColorMaterial := stColorMaterial in EnabledStates;
    Texture2D := stTexture2D in RCI.States.EnabledStates;
    Size := FPointSize;
    Disable(stLighting);
  end;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  RCI.States.SetDepthWriteMask(True);
  RCI.States.SetDepthFunc(cfLess);
  RCI.States.Enable(stDepthTest);
  for I := 0 to GetTargetsCount - 1 do
  begin
    Target := GetTargetObjectByIndex(I);
    if Target.SceneObject is TXGameObject then
    begin
      glLoadMatrixf(RCI.ViewMatrix);
      glMultMatrixf(Target.SceneObject.AbsoluteMatrixAsAddress);
      if TXProject(FProject).IsEditMode then BuildListPicked(Target.SceneObject, RCI);
      if FShowTrackPoints and TXGameObject(Target.SceneObject).FMoveData.FMoveFlag then
        BuildListTrackPoint(Target.SceneObject, RCI);
    end;
  end;
  RCI.States.SetDepthWriteMask(False);
  glLoadMatrixf(RCI.ViewMatrix);
  if (GetTargetsCount > 0) and TXProject(FProject).IsEditMode then
  begin
    I := 0;
    if FShowGroupTransform then
    begin
      CalcManipulator(I, Bounds, Origin, XAxis, YAxis, ZAxis);
      DrawManipulator(RCI, nil, Bounds, Origin, XAxis, YAxis, ZAxis);
    end
    else
      while CalcManipulator(I, Bounds, Origin, XAxis, YAxis, ZAxis) do
        DrawManipulator(RCI, GetTargetObjectByIndex(I - 1), Bounds, Origin, XAxis, YAxis, ZAxis);
  end;
  if FShowTerrainBrush and (TXProject(FProject).EditManager.FEditMode <> mbtNone)
     and TXProject(FProject).IsEditMode then
  begin
    with TXProject(FProject) do
    begin
      X := FMouseTerrainPosition[0];
      Y := FMouseTerrainPosition[1];
      glMultMatrixf(Terrain.HeightField.AbsoluteMatrixAsAddress);
    end;
    case TXProject(FProject).EditManager.FEditMode of
      mbtHeight, mbtTexture, mbtCliff, mbtColor:
        DrawTerrainBrush(RCI, X, Y, TXProject(FProject).EditManager.GetTerrainBrushSize,
          TXProject(FProject).EditManager.GetTerrainBrushSize, 0, True,
          TXProject(FProject).EditManager.GetTerrainBrushRound,
          not TXProject(FProject).EditManager.GetTerrainBrushRound, False);
      mbtCollision:
        DrawTerrainBrush(RCI, X, Y, TXProject(FProject).EditManager.GetEventCollisionChangeSize * 0.5,
          TXProject(FProject).EditManager.GetEventCollisionChangeSize * 0.5, 0, True,
          TXProject(FProject).EditManager.GetEventCollisionChangeRound,
          not TXProject(FProject).EditManager.GetEventCollisionChangeRound, False);
      mbtPatternMask:
        DrawTerrainBrush(RCI, X, Y, TXProject(FProject).EditManager.GetEventPatternMaskChangeSize,
          TXProject(FProject).EditManager.GetEventPatternMaskChangeSize, 0, True,
          TXProject(FProject).EditManager.GetEventPatternMaskChangeRound,
          not TXProject(FProject).EditManager.GetEventPatternMaskChangeRound, False);
      mbtDecal:
        DrawTerrainBrush(RCI, X, Y, TXProject(FProject).EditManager.FDecalPlacement.Scale,
          TXProject(FProject).EditManager.FDecalPlacement.Height, 0, True, False, True, False);
      mbtConstructor, mbtPattern:
        DrawTerrainBrush(RCI, X, Y, 0, 0, 0, True, False, False, True);
      mbtGameObject:
        if TXProject(FProject).EditManager.FPlacementSpread > 1 then
          DrawTerrainBrush(RCI, X, Y, TXProject(FProject).EditManager.FPlacementSpread * 0.5,
            TXProject(FProject).EditManager.FPlacementSpread * 0.5, 0, True, True, False, True)
        else
          DrawTerrainBrush(RCI, X, Y, 0, 0, 0, True, False, False, True);
    end;
  end;
  glPopMatrix;
  RCI.States.SetPointSize(Size);
  RCI.States.SetGLState(stTexture2D, Texture2D);
  RCI.States.SetGLState(stColorMaterial, ColorMaterial);
  glColor4fv(@Color);
  RCI.States.SetGLState(stBlend, Blend);
  RCI.States.SetBlendFunc(Source, Destination);
  RCI.States.SetLineWidth(Width);
  RCI.States.SetGLState(stDepthTest, DepthTest);
  RCI.States.SetDepthFunc(OldDepthFunc);
  RCI.States.SetDepthWriteMask(DepthWrite);
  RCI.States.SetGLState(stLighting, Lighting);
  {$ENDIF}
end;
{ @end $742E9C }

procedure TXEditorBrush.DrawTerrainBrush(var RCI: TRenderContextInfo; X, Y, RadiusX, RadiusY, Height: Single; FollowTerrain, Ellipse, Rectangle, Cross: Boolean);
const
  MinBrushRadius = 0.5;
var
  I: Integer;
  PX, PY, AngleStep, Z: Single;

  procedure DrawTerrainLine(X1, Y1, X2, Y2, Step, Interval: Single);
  var
    J, Count: Integer;
    LX, LY, LZ, Distance, Factor: Single;
  begin
    glBegin(GL_LINE_STRIP);
    Distance := Interval;
    Count := MaxInteger(OSWGeometry.Round(Abs(X1 - X2)), OSWGeometry.Round(Abs(Y1 - Y2)));
    for J := 0 to Count do
    begin
      Distance := Distance + Step;
      if (Distance > Interval) or (J = Count) then
      begin
        Factor := J / Count;
        LX := X1 + (X2 - X1) * Factor;
        LY := Y1 + (Y2 - Y1) * Factor;
        if FollowTerrain then LZ := TXProject(FProject).GetTerrain.RayCastIntersect2(LX, LY)
        else LZ := 0;
        glVertex3f(LX, LY, LZ + Height);
        Distance := 0;
      end;
    end;
    glEnd;
  end;

begin
  RCI.States.Enable(stBlend);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  glColor4fv(@BoundingBoxColor);
  RCI.States.SetLineWidth(2);
  if Ellipse then
  begin
    AngleStep := Pi / 32;
    glBegin(GL_LINE_STRIP);
    for I := -32 to 32 do
    begin
      PX := MaxFloat(RadiusX, MinBrushRadius) * Sin(I * AngleStep);
      PY := MaxFloat(RadiusY, MinBrushRadius) * Cos(I * AngleStep);
      if FollowTerrain then Z := TXProject(FProject).GetTerrain.RayCastIntersect2(X + PY, Y - PX)
      else Z := 0;
      glVertex3f(X + PY, Y - PX, Z + Height);
    end;
    glEnd;
  end;
  if Rectangle then
  begin
    glBegin(GL_LINE_STRIP);
    for I := 0 to OSWGeometry.Floor(MaxFloat(RadiusX, MinBrushRadius) * 2) do
    begin
      PX := -MaxFloat(RadiusX, MinBrushRadius) + I;
      PY := MaxFloat(RadiusY, MinBrushRadius);
      if FollowTerrain then Z := TXProject(FProject).GetTerrain.RayCastIntersect2(X + PX, Y + PY)
      else Z := 0;
      glVertex3f(X + PX, Y + PY, Z + Height);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to OSWGeometry.Floor(MaxFloat(RadiusX, MinBrushRadius) * 2) do
    begin
      PX := -MaxFloat(RadiusX, MinBrushRadius) + I;
      PY := -MaxFloat(RadiusY, MinBrushRadius);
      if FollowTerrain then Z := TXProject(FProject).GetTerrain.RayCastIntersect2(X + PX, Y + PY)
      else Z := 0;
      glVertex3f(X + PX, Y + PY, Z + Height);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to OSWGeometry.Floor(MaxFloat(RadiusY, MinBrushRadius) * 2) do
    begin
      PX := MaxFloat(RadiusX, MinBrushRadius);
      PY := -MaxFloat(RadiusY, MinBrushRadius) + I;
      if FollowTerrain then Z := TXProject(FProject).GetTerrain.RayCastIntersect2(X + PX, Y + PY)
      else Z := 0;
      glVertex3f(X + PX, Y + PY, Z + Height);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to OSWGeometry.Floor(MaxFloat(RadiusY, MinBrushRadius) * 2) do
    begin
      PX := -MaxFloat(RadiusX, MinBrushRadius);
      PY := -MaxFloat(RadiusY, MinBrushRadius) + I;
      if FollowTerrain then Z := TXProject(FProject).GetTerrain.RayCastIntersect2(X + PX, Y + PY)
      else Z := 0;
      glVertex3f(X + PX, Y + PY, Z + Height);
    end;
    glEnd;
  end;
  if Cross then
  begin
    DrawTerrainLine(X - MaxFloat(RadiusX, MinBrushRadius), Y - MaxFloat(RadiusY, MinBrushRadius),
      X + MaxFloat(RadiusX, MinBrushRadius), Y + MaxFloat(RadiusY, MinBrushRadius), 0.5, 1);
    DrawTerrainLine(X + MaxFloat(RadiusX, MinBrushRadius), Y - MaxFloat(RadiusY, MinBrushRadius),
      X - MaxFloat(RadiusX, MinBrushRadius), Y + MaxFloat(RadiusY, MinBrushRadius), 0.5, 1);
  end;
  RCI.States.Disable(stBlend);
end;

procedure TXEditorBrush.DrawManipulator(var RCI: TRenderContextInfo; Target: TXBrushSceneObject; const Bounds: THmgBoundingBox; const Origin, XAxis, YAxis, ZAxis: TAffineVector);
var Pass: Integer;
begin
  RCI.States.Disable(stBlend);
  RCI.States.Enable(stDepthTest);
  RCI.States.SetDepthWriteMask(True);
  RCI.States.SetDepthFunc(cfGEqual);
  for Pass := 0 to 1 do
  begin
    if FShowBoundingBox then DrawBoundingBox(RCI, Bounds);
    if FMode <> ebmNone then
    begin
      DrawAxesSide(RCI, ebivXVector, ebivYVector, Target, Origin, XAxis, YAxis, XYColor, XAxisColor, YAxisColor);
      DrawAxesSide(RCI, ebivYVector, ebivZVector, Target, Origin, YAxis, ZAxis, YZColor, YAxisColor, ZAxisColor);
      DrawAxesSide(RCI, ebivZVector, ebivXVector, Target, Origin, ZAxis, XAxis, ZXColor, ZAxisColor, XAxisColor);
    end;
    if FMode = ebmMove then
    begin
      DrawMove(RCI, ebivXVector, Target, Origin, XAxis, clrRed);
      DrawMove(RCI, ebivYVector, Target, Origin, YAxis, clrGreen);
      DrawMove(RCI, ebivZVector, Target, Origin, ZAxis, clrBlue);
    end;
    if FMode = ebmScale then
    begin
      DrawScale(RCI, ebivXVector, Target, Origin, XAxis, clrRed);
      DrawScale(RCI, ebivYVector, Target, Origin, YAxis, clrGreen);
      DrawScale(RCI, ebivZVector, Target, Origin, ZAxis, clrBlue);
    end;
    if FMode = ebmRotate then
    begin
      DrawRotate(RCI, ebivXVector, Target, Origin, XAxis, clrRed);
      DrawRotate(RCI, ebivYVector, Target, Origin, YAxis, clrGreen);
      DrawRotate(RCI, ebivZVector, Target, Origin, ZAxis, clrBlue);
    end;
    RCI.States.SetDepthFunc(cfLess);
  end;
end;

procedure TXEditorBrush.DrawMove(var RCI: TRenderContextInfo; AxisID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis: TAffineVector; Color: TVector);
var
  I: Integer;
  Shade: TVector;
  Tangent, Tip, Point: TAffineVector;
begin
  RCI.States.Disable(stBlend);
  Tip := GetMovePosition(Origin, Axis);
  if (SelectedTransform.Mode = ebmMove) and (AxisID in SelectedTransform.Axes) and
     (SelectedTransform.Target = Target) then
  begin
    RCI.States.SetLineWidth(2);
    Color := VectorScale(Color, 0.5);
  end
  else RCI.States.SetLineWidth(1);
  glColor3fv(@Color);
  glBegin(GL_TRIANGLE_FAN);
  glColor3fv(@clrBlack);
  glVertex3fv(@Tip);
  Tangent := GetRotationRay(Axis);
  glColor3fv(@Color);
  for I := 16 downto 0 do
  begin
    Point := VectorRotate(Tangent, Axis, c2PI / 16 * I);
    Point := VectorScale(Point, ArrowRadius);
    Point := VectorSubtract(Point, VectorScale(Axis, ArrowLength));
    Point := VectorAdd(Point, Tip);
    glVertex3fv(@Point);
  end;
  glEnd;
  glBegin(GL_TRIANGLE_FAN);
  Point := VectorSubtract(Tip, VectorScale(Axis, ArrowLength - ArrowBottom));
  glColor3fv(@clrBlack);
  glVertex3fv(@Point);
  glColor3fv(@Color);
  for I := 16 downto 0 do
  begin
    Point := VectorRotate(Tangent, Axis, c2PI / 16 * I);
    Point := VectorScale(Point, ArrowRadius);
    Point := VectorSubtract(Point, VectorScale(Axis, ArrowLength));
    Point := VectorAdd(Point, Tip);
    glVertex3fv(@Point);
  end;
  glEnd;
  glBegin(GL_LINES);
  Shade := VectorScale(Color, 0.5);
  glColor3fv(@Shade);
  for I := 16 downto 0 do
  begin
    Point := VectorRotate(Tangent, Axis, c2PI / 16 * I);
    Point := VectorScale(Point, ArrowRadius);
    Point := VectorSubtract(Point, VectorScale(Axis, ArrowLength));
    Point := VectorAdd(Point, Tip);
    glVertex3fv(@Point);
  end;
  glEnd;
end;

procedure TXEditorBrush.DrawAxesSide(var RCI: TRenderContextInfo; Axis1ID, Axis2ID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis1, Axis2: TAffineVector; SideColor, Color1, Color2: TVector);
var
  AxisEnd, P1, Corner, P2: TAffineVector;
begin
  RCI.States.Enable(stBlend);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  AxisEnd := VectorAdd(Origin, VectorScale(Axis1, AxisLength - 0.01));
  P1 := VectorAdd(Origin, VectorScale(Axis1, PlaneSize));
  Corner := VectorAdd(P1, VectorScale(Axis2, PlaneSize));
  P2 := VectorAdd(Origin, VectorScale(Axis2, PlaneSize));
  if (SelectedTransform.Mode <> ebmNone) and (Axis1ID in SelectedTransform.Axes) and
     (Axis2ID in SelectedTransform.Axes) and (SelectedTransform.Target = Target) then
  begin
    glColor4fv(@SideColor);
    glBegin(GL_TRIANGLE_FAN);
    glVertex3fv(@Origin);
    glVertex3fv(@P1);
    glVertex3fv(@Corner);
    glVertex3fv(@P2);
    glEnd;
  end;
  RCI.States.Disable(stBlend);
  if (SelectedTransform.Mode <> ebmNone) and (Axis1ID in SelectedTransform.Axes) and
     (SelectedTransform.Target = Target) then
  begin
    RCI.States.SetLineWidth(2);
    Color1 := VectorScale(Color1, 0.5);
  end
  else RCI.States.SetLineWidth(1);
  glBegin(GL_LINES);
  glColor3fv(@Color1);
  glVertex3fv(@Origin);
  glVertex3fv(@AxisEnd);
  glVertex3fv(@P1);
  glVertex3fv(@Corner);
  glEnd;
  if (SelectedTransform.Mode <> ebmNone) and (Axis2ID in SelectedTransform.Axes) and
     (SelectedTransform.Target = Target) then
  begin
    RCI.States.SetLineWidth(2);
    Color2 := VectorScale(Color2, 0.5);
  end
  else RCI.States.SetLineWidth(1);
  glBegin(GL_LINES);
  glColor3fv(@Color2);
  glVertex3fv(@Corner);
  glVertex3fv(@P2);
  glEnd;
  RCI.States.Disable(stBlend);
end;

procedure TXEditorBrush.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    XYColor := Node.ReadAsColor('AxesSide.XYColor', XYColor, 4);
    YZColor := Node.ReadAsColor('AxesSide.YZColor', YZColor, 4);
    ZXColor := Node.ReadAsColor('AxesSide.ZXColor', ZXColor, 4);
    PlaneSize := Node.ReadAsSingle('AxesSide.Size', PlaneSize);
    XAxisColor := Node.ReadAsColor('Axis.XColor', XAxisColor, 4);
    YAxisColor := Node.ReadAsColor('Axis.YColor', YAxisColor, 4);
    ZAxisColor := Node.ReadAsColor('Axis.ZColor', ZAxisColor, 4);
    AxisLength := Node.ReadAsSingle('Axis.Length', AxisLength);
    ArrowLength := Node.ReadAsSingle('Axis.Move.Arrow.Length', ArrowLength);
    ArrowRadius := Node.ReadAsSingle('Axis.Move.Arrow.Radius', ArrowRadius);
    ArrowBottom := Node.ReadAsSingle('Axis.Move.Arrow.Bottom', ArrowBottom);
    ScaleBoxSize := Node.ReadAsSingle('Axis.Scale.Box.Size', ScaleBoxSize);
    BoundingBoxColor := Node.ReadAsColor('BoundBoxColor', BoundingBoxColor, 4);
  end;
end;

procedure TXEditorBrush.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsColor('AxesSide.XYColor', XYColor, 4);
    Node.WriteAsColor('AxesSide.YZColor', YZColor, 4);
    Node.WriteAsColor('AxesSide.ZXColor', ZXColor, 4);
    Node.WriteAsSingle('AxesSide.Size', PlaneSize);
    Node.WriteAsSingle('AxesTriSideSize', CenterHitRadius);
    Node.WriteAsColor('Axis.XColor', XAxisColor, 4);
    Node.WriteAsColor('Axis.YColor', YAxisColor, 4);
    Node.WriteAsColor('Axis.ZColor', ZAxisColor, 4);
    Node.WriteAsSingle('Axis.Length', AxisLength);
    Node.WriteAsSingle('Axis.Move.Arrow.Length', ArrowLength);
    Node.WriteAsSingle('Axis.Move.Arrow.Radius', ArrowRadius);
    Node.WriteAsSingle('Axis.Move.Arrow.Bottom', ArrowBottom);
    Node.WriteAsSingle('Axis.Scale.Box.Size', ScaleBoxSize);
    Node.WriteAsColor('BoundBoxColor', BoundingBoxColor, 4);
  end;
end;

{ @routine $742EA0 TXEditorBrush_MouseMove }
function TXEditorBrush.MouseMove(X, Y: Integer): Boolean;
begin
  Result := False;
  if FMode <> ebmNone then
  begin
    UpdateMouseRay(X, Y);
    UpdateIntersection;
    Result := SelectedTransform.Mode <> ebmNone;
  end;
end;
{ @end $742EA0 }

{ @routine $742EC8 TXEditorBrush_UpdateIntersection }
procedure TXEditorBrush.UpdateIntersection;
var
  Origin, XAxis, YAxis, ZAxis, Hit: TAffineVector;
  Bounds: TBoundingBox;
  Index: Integer;
  Distance, BestDistance: Single;
begin
  SelectedTransform.Mode := ebmNone;
  SelectedTransform.Axes := [];
  SelectedTransform.Target := nil;
  BestDistance := 3.4E38;
  Index := 0;
  while CalcManipulator(Index, Bounds, Origin, XAxis, YAxis, ZAxis) do
  begin
    if PointLineDistance(Origin, RayOrigin, RayDirection) > 1.01 * AxisLength then Continue;
    if FMode = ebmScale then
    begin
      if IsIntersectScale(GetScalePosition(Origin, XAxis), Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmScale;
          SelectedTransform.Axes := [ebivXVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectScale(GetScalePosition(Origin, YAxis), Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmScale;
          SelectedTransform.Axes := [ebivYVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectScale(GetScalePosition(Origin, ZAxis), Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmScale;
          SelectedTransform.Axes := [ebivZVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
    end
    else if FMode = ebmMove then
    begin
      if IsIntersectMove(GetMovePosition(Origin, XAxis), Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivXVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectMove(GetMovePosition(Origin, YAxis), Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivYVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectMove(GetMovePosition(Origin, ZAxis), Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivZVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectSide(Origin, XAxis, YAxis, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivXVector, ebivYVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectSide(Origin, YAxis, ZAxis, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivYVector, ebivZVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectSide(Origin, ZAxis, XAxis, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivZVector, ebivXVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectTriSide(Origin, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmMove;
          SelectedTransform.Axes := [ebivXVector, ebivYVector, ebivZVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
    end
    else if FMode = ebmRotate then
    begin
      if IsIntersectRotation(GetRotationRay(XAxis), XAxis, Origin, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmRotate;
          SelectedTransform.Axes := [ebivXVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectRotation(GetRotationRay(YAxis), YAxis, Origin, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmRotate;
          SelectedTransform.Axes := [ebivYVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
      if IsIntersectRotation(GetRotationRay(ZAxis), ZAxis, Origin, Hit) then
      begin
        Distance := VectorDistance2(Origin, Hit);
        if BestDistance > Distance then
        begin
          BestDistance := Distance;
          SelectedTransform.Target := GetTargetObjectByIndex(Index - 1);
          SelectedTransform.Mode := ebmRotate;
          SelectedTransform.Axes := [ebivZVector];
          SelectedTransform.Bounds := Bounds;
          SelectedTransform.Origin := Origin;
          SelectedTransform.XAxis := XAxis;
          SelectedTransform.YAxis := YAxis;
          SelectedTransform.ZAxis := ZAxis;
          SelectedTransform.Hit := Hit;
        end;
      end;
    end;
  end;
  if FShowGroupTransform then SelectedTransform.Target := nil;
end;
{ @end $742EC8 }

{ @routine $743D9C TXEditorBrush_ClearTargetObjects }
procedure TXEditorBrush.ClearTargetObjects;
begin
  Targets.Clean;
end;
{ @end $743D9C }

{ @routine $743DA8 TXEditorBrush_AddTargetObject }
procedure TXEditorBrush.AddTargetObject(Target: TOSWBaseSceneObject);
var
  Item: TXBrushSceneObject;
begin
  if Assigned(Target) and (IndexOfTargetObject(Target) < 0) then
  begin
    Target.FreeNotification(Self);
    Item := TXBrushSceneObject.Create;
    Item.SceneObject := Target;
    Targets.Add(Item);
  end;
end;
{ @end $743DA8 }

{ @routine $743DE8 TXEditorBrush_IndexOfTargetObject }
function TXEditorBrush.IndexOfTargetObject(Target: TOSWBaseSceneObject): Integer;
begin
  for Result := 0 to GetTargetsCount - 1 do
    if TXBrushSceneObject(Targets[Result]).SceneObject = Target then Exit;
  Result := -1;
end;
{ @end $743DE8 }

{ @routine $743E24 TXEditorBrush_GetTargetObjectByIndex }
function TXEditorBrush.GetTargetObjectByIndex(Index: Integer): TXBrushSceneObject;
begin
  if Cardinal(Index) < Targets.Count then Result := TXBrushSceneObject(Targets[Index])
  else Result := nil;
end;
{ @end $743E24 }

{ @routine $743E60 TXEditorBrush_GetTargetsCount }
function TXEditorBrush.GetTargetsCount: Integer;
begin
  Result := Targets.Count;
end;
{ @end $743E60 }

{ @routine $743E6C TXEditorBrush_RemoveTargetObject }
procedure TXEditorBrush.RemoveTargetObject(Target: TOSWBaseSceneObject);
var
  Index: Integer;
begin
  Index := IndexOfTargetObject(Target);
  if Index >= 0 then
  begin
    GetTargetObjectByIndex(Index).SceneObject.RemoveFreeNotification(Self);
    Targets.DeleteAndFree(Index);
  end;
end;
{ @end $743E6C }

{ @routine $743EA0 TXEditorBrush_Notification }
procedure TXEditorBrush.Notification(AComponent: TComponent; Operation: TOperation);
var
  Index: Integer;
begin
  if Operation = opRemove then
  begin
    Index := IndexOfTargetObject(TOSWBaseSceneObject(AComponent));
    if Index >= 0 then Targets.DeleteAndFree(Index);
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $743EA0 }

procedure TXEditorBrush.DrawBoundingBox(var RCI: TRenderContextInfo; Bounds: THmgBoundingBox);
begin
  RCI.States.Enable(stBlend);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  glColor4fv(@BoundingBoxColor);
  RCI.States.SetLineWidth(1);
  glBegin(GL_LINES);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[1]);
  glVertex3fv(@Bounds[1]); glVertex3fv(@Bounds[2]);
  glVertex3fv(@Bounds[2]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[3]); glVertex3fv(@Bounds[0]);
  glVertex3fv(@Bounds[4]); glVertex3fv(@Bounds[5]);
  glVertex3fv(@Bounds[5]); glVertex3fv(@Bounds[6]);
  glVertex3fv(@Bounds[6]); glVertex3fv(@Bounds[7]);
  glVertex3fv(@Bounds[7]); glVertex3fv(@Bounds[4]);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[4]);
  glVertex3fv(@Bounds[7]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[1]); glVertex3fv(@Bounds[5]);
  glVertex3fv(@Bounds[2]); glVertex3fv(@Bounds[6]);
  glEnd;
  RCI.States.Disable(stBlend);
end;

procedure TXEditorBrush.DrawScale(var RCI: TRenderContextInfo; AxisID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis: TAffineVector; Color: TVector);
var
  I: Integer;
  Bounds: THmgBoundingBox;
  Center: TVector;
begin
  RCI.States.Disable(stBlend);
  PAffineVector(@Center)^ := GetScalePosition(Origin, Axis);
  Center[3] := 0;
  if (SelectedTransform.Mode = ebmScale) and (AxisID in SelectedTransform.Axes) and
     (SelectedTransform.Target = Target) then
  begin
    Color := VectorScale(Color, 0.5);
    RCI.States.SetLineWidth(2);
  end
  else RCI.States.SetLineWidth(1);
  SetBB(Bounds, VectorScale(XYZHmgVector, ScaleBoxSize / 2));
  for I := 0 to 7 do AddVector(Bounds[I], Center);
  glColor4fv(@Color);
  glBegin(GL_QUADS);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[1]);
  glVertex3fv(@Bounds[2]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[4]); glVertex3fv(@Bounds[5]);
  glVertex3fv(@Bounds[6]); glVertex3fv(@Bounds[7]);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[1]);
  glVertex3fv(@Bounds[5]); glVertex3fv(@Bounds[4]);
  glVertex3fv(@Bounds[2]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[7]); glVertex3fv(@Bounds[6]);
  glVertex3fv(@Bounds[1]); glVertex3fv(@Bounds[2]);
  glVertex3fv(@Bounds[6]); glVertex3fv(@Bounds[5]);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[7]); glVertex3fv(@Bounds[4]);
  glEnd;
  Center := VectorScale(Color, 0.7);
  glColor4fv(@Center);
  glBegin(GL_LINES);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[1]);
  glVertex3fv(@Bounds[1]); glVertex3fv(@Bounds[2]);
  glVertex3fv(@Bounds[2]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[3]); glVertex3fv(@Bounds[0]);
  glVertex3fv(@Bounds[4]); glVertex3fv(@Bounds[5]);
  glVertex3fv(@Bounds[5]); glVertex3fv(@Bounds[6]);
  glVertex3fv(@Bounds[6]); glVertex3fv(@Bounds[7]);
  glVertex3fv(@Bounds[7]); glVertex3fv(@Bounds[4]);
  glVertex3fv(@Bounds[0]); glVertex3fv(@Bounds[4]);
  glVertex3fv(@Bounds[7]); glVertex3fv(@Bounds[3]);
  glVertex3fv(@Bounds[1]); glVertex3fv(@Bounds[5]);
  glVertex3fv(@Bounds[2]); glVertex3fv(@Bounds[6]);
  glEnd;
end;

procedure TXEditorBrush.DrawRotate(var RCI: TRenderContextInfo; AxisID: TXEditorBrushIntersectionVector; Target: TXBrushSceneObject; const Origin, Axis: TAffineVector; Color: TVector);
var
  I: Integer;
  Point, Tangent: TAffineVector;
begin
  RCI.States.Disable(stBlend);
  Tangent := GetRotationRay(Axis);
  if (SelectedTransform.Mode = ebmRotate) and (AxisID in SelectedTransform.Axes) and
     (SelectedTransform.Target = Target) then
  begin
    RCI.States.SetLineWidth(2);
    Color := VectorScale(Color, 0.5);
  end
  else RCI.States.SetLineWidth(1);
  glColor4fv(@Color);
  glBegin(GL_LINE_STRIP);
  for I := 32 downto 0 do
  begin
    Point := VectorRotate(Tangent, Axis, c2PI / 32 * I);
    Point := VectorScale(Point, AxisLength);
    Point := VectorAdd(Point, Origin);
    glVertex3fv(@Point);
  end;
  glEnd;
end;

{ @routine $743ED8 TXEditorBrush_CalcManipulator }
function TXEditorBrush.CalcManipulator(var Index: Integer; var Bounds: TBoundingBox; var Origin, XAxis, YAxis, ZAxis: TAffineVector): Boolean;
var
  I, J: Integer;
  Target: TXBrushSceneObject;
  GroupBounds: TBoundingBox;
  GroupAABB: TAABB;
  UnusedAABB: TAABB;
begin
  if FShowGroupTransform then
  begin
    Result := Index = 0;
    Index := Index + 1;
    if Result then
    begin
      SetBB(GroupBounds, NullHmgVector);
      XAxis := NullVector;
      YAxis := NullVector;
      ZAxis := NullVector;
      Origin := NullVector;
      for I := GetTargetsCount - 1 downto 0 do
      begin
        Target := GetTargetObjectByIndex(I);
        if FShowCustAABBinSP and (Target.SceneObject is TXGameObject)
          and (Target.SceneObject.FSpatialData is TXSpaceChild)
          and TXSpaceChild(Target.SceneObject.FSpatialData).GetCustAABBforSP then
          Bounds := TXSpaceChild(Target.SceneObject.FSpatialData).BoundingBoxTransformed
        else
        begin
          Bounds := Target.SceneObject.BoundingBoxUnscaled;
          for J := 0 to 7 do
            Bounds[J] := VectorTransform(Bounds[J], Target.SceneObject.AbsoluteMatrix);
        end;
        if I = Targets.Count - 1 then GroupBounds := Bounds
        else
        begin
          GroupAABB := BBToAABB(GroupBounds);
          AddAABB(GroupAABB, BBToAABB(Bounds));
          GroupBounds := AABBToBB(GroupAABB);
        end;
        AddVector(XAxis, Target.SceneObject.FUp.AsVector);
        AddVector(YAxis, Target.SceneObject.FDirection.AsVector);
        AddVector(ZAxis, Target.SceneObject.Right);
        AddVector(Origin, Target.SceneObject.GetAbsolutePosition);
      end;
      Origin := VectorScale(Origin, 1 / Targets.Count);
      XAxis := VectorScale(XAxis, 1 / Targets.Count);
      YAxis := VectorScale(YAxis, 1 / Targets.Count);
      ZAxis := VectorScale(ZAxis, 1 / Targets.Count);
      if FShowWorldTransform or (Targets.Count <> 1) then
      begin
        XAxis := XVector;
        YAxis := YVector;
        ZAxis := ZVector;
      end;
      Bounds := GroupBounds;
    end;
  end
  else
  begin
    Result := False;
    if Cardinal(Index) >= Targets.Count then Exit;
    Target := GetTargetObjectByIndex(Index);
    Bounds := Target.SceneObject.BoundingBoxUnscaled;
    for J := 0 to 7 do
      Bounds[J] := VectorTransform(Bounds[J], Target.SceneObject.AbsoluteMatrix);
    if FShowWorldTransform then
    begin
      XAxis := XVector;
      YAxis := YVector;
      ZAxis := ZVector;
    end
    else
    begin
      XAxis := Target.SceneObject.FUp.AsAffineVector;
      YAxis := Target.SceneObject.FDirection.AsAffineVector;
      ZAxis := AffineVectorMake(Target.SceneObject.Right);
    end;
    Origin := AffineVectorMake(Target.SceneObject.GetAbsolutePosition);
    Index := Index + 1;
    Result := Cardinal(Index) <= Targets.Count;
  end;
end;
{ @end $743ED8 }

{ @routine $7444F4 TXEditorBrush_GetScalePosition }
function TXEditorBrush.GetScalePosition(const Origin, Axis: TAffineVector): TAffineVector;
begin
  Result := VectorAdd(Origin, VectorScale(Axis, AxisLength));
end;
{ @end $7444F4 }

{ @routine $74452C TXEditorBrush_GetMovePosition }
function TXEditorBrush.GetMovePosition(const Origin, Axis: TAffineVector): TAffineVector;
begin
  Result := VectorAdd(Origin, VectorScale(Axis, AxisLength));
end;
{ @end $74452C }

{ @routine $744564 TXEditorBrush_GetRotationRay }
function TXEditorBrush.GetRotationRay(Axis: TAffineVector): TAffineVector;
begin
  Result := VectorCrossProduct(Axis, XVector);
  if VectorNorm(Result) < 0.1 then
    Result := VectorCrossProduct(Axis, YVector)
  else if VectorNorm(Result) < 0.1 then
    Result := VectorCrossProduct(Axis, ZVector);
  NormalizeVector(Result);
end;
{ @end $744564 }

{ @routine $7445E8 TXEditorBrush_UpdateMouseRay }
procedure TXEditorBrush.UpdateMouseRay(X, Y: Integer);
begin
  if Assigned(Scene) and Assigned(Scene.CurrentBuffer) then
  begin
    RayDirection := AffineVectorMake(Scene.CurrentBuffer.ScreenToWorld(
      VectorMake(X, Scene.CurrentBuffer.Height - Y, 0, 0)));
    RayOrigin := AffineVectorMake(Scene.CurrentBuffer.CameraPosition);
    RayDirection := VectorNormalize(VectorSubtract(RayDirection, RayOrigin));
  end;
end;
{ @end $7445E8 }

{ @routine $7446FC TXEditorBrush_IsIntersectScale }
function TXEditorBrush.IsIntersectScale(const Point: TAffineVector; var Hit: TAffineVector): Boolean;
var
  Distance: Single;
begin
  Hit := PointLineClosestPoint(Point, RayOrigin, RayDirection);
  Distance := VectorDistance(Point, Hit);
  Result := Distance <= 1.1 * ScaleBoxSize;
end;
{ @end $7446FC }

{ @routine $74476C TXEditorBrush_IsIntersectMove }
function TXEditorBrush.IsIntersectMove(const Point: TAffineVector; var Hit: TAffineVector): Boolean;
var
  Distance: Single;
begin
  Hit := PointLineClosestPoint(Point, RayOrigin, RayDirection);
  Distance := VectorDistance(Point, Hit);
  Result := Distance <= ArrowLength;
end;
{ @end $74476C }

{ @routine $7447C8 TXEditorBrush_IsIntersectRotation }
function TXEditorBrush.IsIntersectRotation(const Tangent, Axis, Origin: TAffineVector; var Hit: TAffineVector): Boolean;
var
  I: Integer;
  Distance: Single;
  Previous, Point, OnRing, OnRay, RayEnd: TAffineVector;
begin
  Result := False;
  RayEnd := VectorAdd(RayOrigin, VectorScale(RayDirection, 10000));
  for I := 32 downto 0 do
  begin
    Point := VectorRotate(Tangent, Axis, c2PI / 32 * I);
    Point := VectorScale(Point, AxisLength);
    Point := VectorAdd(Point, Origin);
    if I <> 32 then
    begin
      SegmentSegmentClosestPoint(Previous, Point, RayOrigin, RayEnd, OnRing, OnRay);
      Distance := VectorDistance(OnRing, OnRay);
      if Distance < 0.02 then
      begin
        Result := True;
        Hit := OnRing;
        Break;
      end;
    end;
    Previous := Point;
  end;
end;
{ @end $7447C8 }

{ @routine $744904 TXEditorBrush_IsIntersectSide }
function TXEditorBrush.IsIntersectSide(const Origin, First, Second: TAffineVector; var Hit: TAffineVector): Boolean;
var
  Plane: TVector;
  A, B: TAffineVector;
begin
  Result := False;
  A := VectorCombine(Origin, First, PlaneSize);
  B := VectorCombine(Origin, Second, PlaneSize);
  Plane := PlaneMake(Origin, A, B);
  if IntersectLinePlane(RayOrigin, RayDirection, Plane, @Hit) = 1 then
    Result := VectorDotProduct(VectorDirection(Hit, A), VectorDirection(Hit, B)) <= 0;
end;
{ @end $744904 }

{ @routine $7449B0 TXEditorBrush_IsIntersectTriSide }
function TXEditorBrush.IsIntersectTriSide(const Point: TAffineVector; var Hit: TAffineVector): Boolean;
var
  Distance: Single;
begin
  Hit := PointLineClosestPoint(Point, RayOrigin, RayDirection);
  Distance := VectorDistance(Point, Hit);
  Result := Distance <= CenterHitRadius;
end;
{ @end $7449B0 }

{ @routine $744A0C TXEditorBrush_BeginTransform }
procedure TXEditorBrush.BeginTransform(const Intersection: TXEditorBrushIntersection);
var
  I: Integer;
  Target: TXBrushSceneObject;
begin
  for I := 0 to GetTargetsCount - 1 do
  begin
    Target := GetTargetObjectByIndex(I);
    Target.OriginalPosition := Target.SceneObject.LocalToAbsolute(NullVector);
    Target.OriginalDirection := AffineVectorMake(Target.SceneObject.GetAbsoluteDirection);
    Target.OriginalUp := AffineVectorMake(Target.SceneObject.GetAbsoluteUp);
    Target.OriginOffset := VectorSubtract(Target.OriginalPosition, Intersection.Origin);
  end;
end;
{ @end $744A0C }

{ @routine $744AF8 TXEditorBrush_EndTransform }
procedure TXEditorBrush.EndTransform(const Intersection: TXEditorBrushIntersection);
begin
end;
{ @end $744AF8 }

{ @routine $744B50 TXEditorBrush_TransformMoveObjects }
procedure TXEditorBrush.TransformMoveObjects(const Intersection: TXEditorBrushIntersection; Position: TAffineVector);
var
  I: Integer;

  // @nested $744AFC Transform
  procedure Transform(Target: TXBrushSceneObject); // @addr $744AFC
  var
    NewPosition: TAffineVector;
  begin
    NewPosition := VectorAdd(Position, Target.OriginOffset);
    if Target.SceneObject.FParent = nil then Target.SceneObject.FPosition.SetAsAffineVector(NewPosition)
    else Target.SceneObject.FPosition.SetAsAffineVector(Target.SceneObject.FParent.AbsoluteToLocal(NewPosition));
  end;

begin
  if Intersection.Target <> nil then Transform(Intersection.Target)
  else
    for I := 0 to GetTargetsCount - 1 do
      Transform(GetTargetObjectByIndex(I));
end;
{ @end $744B50 }

{ @routine $744BFC TXEditorBrush_TransformRotateObjects }
procedure TXEditorBrush.TransformRotateObjects(const Intersection: TXEditorBrushIntersection; Axis: TAffineVector; Angle: Single);
var
  I: Integer;

  // @nested $744BA0 Transform
  procedure Transform(Target: TXBrushSceneObject); // @addr $744BA0
  var
    Rotation: TMatrix;
  begin
    Rotation := CreateRotationMatrix(Axis, Angle);
    Target.SceneObject.FUp.SetDirectAffine(VectorTransform(Target.OriginalUp, Rotation));
    Target.SceneObject.FDirection.SetAsAffineVector(VectorTransform(Target.OriginalDirection, Rotation));
  end;

begin
  if Intersection.Target <> nil then Transform(Intersection.Target)
  else
    for I := 0 to GetTargetsCount - 1 do
      Transform(GetTargetObjectByIndex(I));
end;
{ @end $744BFC }

// @unit-initialization $744C80
// @unit-finalization $744C50
initialization
end.
