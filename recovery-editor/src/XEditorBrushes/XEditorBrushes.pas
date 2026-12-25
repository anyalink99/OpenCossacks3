unit XEditorBrushes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWGeometryBB, OSWScene;

type
  TXBrushSceneObject = class;
  TXEditorBrush = class;
  TXEditorBrushMode = (ebmNone, ebmMove, ebmRotate, ebmScale);
  TXEditorBrushIntersectionVector = (ebivXVector, ebivYVector, ebivZVector);
  TXEditorBrushIntersectionVectors = set of TXEditorBrushIntersectionVector;
  TXEditorBrushIntersection = record
    Mode: TXEditorBrushMode;
    Vectors: TXEditorBrushIntersectionVectors;
    Item: TXBrushSceneObject;
    Field3: THmgBoundingBox;
    Field4: TAffineVector;
    Field5: TAffineVector;
    Field6: TAffineVector;
    Field7: TAffineVector;
    Field8: TAffineVector;
  end;

  TXBrushSceneObject = class(TObject)
  public
    FObject: TOSWBaseSceneObject;
    Offset: TAffineVector;
    AbsPosition: TAffineVector;
    AbsDirection: TAffineVector;
    AbsUp: TAffineVector;
  end;

  TXEditorBrush = class(TOSWBaseSceneObject)
  public
    FTargets: TPersistentObjectList;
    PlaneColor1: TVector;
    PlaneColor2: TVector;
    PlaneColor3: TVector;
    FPlaneSize: Single;
    FCenterSize: Single;
    AxisColorB: TVector;
    AxisColorC: TVector;
    AxisColorD: TVector;
    FAxisLength: Single;
    FMoveTolerance: Single;
    F114: Single;
    F118: Single;
    FScaleBoxSize: Single;
    SelectedColor: TVector;
    FMode: TXEditorBrushMode;
    FShowGroupTransform: Boolean;
    FShowWorldTransform: Boolean;
    RayStart: TAffineVector;
    RayDirection: TAffineVector;
    Intersection: TXEditorBrushIntersection;
    FShowBoundingBox: Boolean;
    FShowCustAABBinSP: Boolean;
    FProject: TObject;
    FShowTerrainBrush: Boolean;
    FShowTrackPoints: Boolean;
    constructor Create(AOwner: TComponent); override; // @008AE68C
    destructor Destroy; override; // @008AE85C
    procedure BuildListEllipse(ABaseSceneObject: TOSWBaseSceneObject; var rci: TRenderContextInfo; X, Z, HalfAxisX, RadiusZ, SizeX, SizeZ, OffsetY: Single; ATerrainCollide: Boolean); // @008AE8B4
    procedure BuildListRectangle(ABaseSceneObject: TOSWBaseSceneObject; X, Z, SizeX, SizeZ, OffsetY: Single; ATerrainCollide: Boolean); // @008AEEA4
    procedure DrawTerrainBrush(var rci: TRenderContextInfo; ATerrainCollide: Boolean; X, Z, SizeX, SizeZ, OffsetY: Single; ARound, ASquare, ACross: Boolean); // @008B0494
    procedure DrawManipulator(var rci: TRenderContextInfo; Item: TXBrushSceneObject; const Box: THmgBoundingBox; const Center, AxisB, AxisC, AxisD: TAffineVector); // @008B0AE0
    procedure DrawMove(var rci: TRenderContextInfo; Vector: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis: TAffineVector; Color: TVector); // @008B0CEC
    procedure DrawAxesSide(var rci: TRenderContextInfo; Vector1, Vector2: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis1, Axis2: TAffineVector; PlaneColor, Color1, Color2: TVector); // @008B1064
    procedure DrawScale(var rci: TRenderContextInfo; Vector: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis: TAffineVector; Color: TVector); // @008B2458
    procedure DrawRotate(var rci: TRenderContextInfo; Vector: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis: TAffineVector; Color: TVector); // @008B2760
    function CalcManipulator(var Index: Integer; out Box: THmgBoundingBox; out Center, AxisB, AxisC, AxisD: TAffineVector): Boolean; // @008B2898
    procedure BuildListPicked(ABaseSceneObject: TOSWBaseSceneObject; var rci: TRenderContextInfo); // @008AF620
    procedure BuildListTrackPoint(ABaseSceneObject: TOSWBaseSceneObject; var rci: TRenderContextInfo); // @008AF770
    procedure BuildList(var rci: TRenderContextInfo); override; // @008AFD48
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    function MouseMove(Index, Index2: Integer): Boolean; // @008B12E8
    procedure UpdateIntersection; // @008B1310
    procedure ClearTargetObjects; // @008B21E4
    procedure AddTargetObject(Obj: TOSWBaseSceneObject); // @008B21F0
    function IndexOfTargetObject(Obj: TOSWBaseSceneObject): Integer; // @008B2230
    function GetTargetObjectByIndex(Index: Integer): TXBrushSceneObject; // @008B226C
    function GetTargetsCount: Integer; // @008B22A8
    procedure RemoveTargetObject(Obj: TOSWBaseSceneObject); // @008B22B4
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @008B22E8
    procedure DrawBoundingBox(var rci: TRenderContextInfo; Box: THmgBoundingBox); // @008B2320
    function GetScalePosition(const V, Axis: TAffineVector): TAffineVector; // @008B2EB4
    function GetMovePosition(const V, Axis: TAffineVector): TAffineVector; // @008B2EEC
    function GetRotationRay(const V: TAffineVector): TAffineVector; // @008B2F24
    procedure UpdateMouseRay(Index, Index2: Integer); // @008B2FA8
    function IsIntersectScale(const V: TAffineVector; var Hit: TAffineVector): Boolean; // @008B30BC
    function IsIntersectMove(const V: TAffineVector; var Hit: TAffineVector): Boolean; // @008B312C
    function IsIntersectRotation(const Perp, Axis, Center: TAffineVector; var Hit: TAffineVector): Boolean; // @008B3188
    function IsIntersectSide(const Center, AxisA, AxisB: TAffineVector; var Hit: TAffineVector): Boolean; // @008B32C4
    function IsIntersectTriSide(const V: TAffineVector; var Hit: TAffineVector): Boolean; // @008B3370
    procedure BeginTransform(const AEditorBrushIntersection: TXEditorBrushIntersection); // @008B33CC
    procedure EndTransform(const AEditorBrushIntersection: TXEditorBrushIntersection); // @008B34B8
    procedure TransformMoveObjects(const AEditorBrushIntersection: TXEditorBrushIntersection; const ADelta: TAffineVector); // @008B3510
    procedure TransformRotateObjects(const AHit: TXEditorBrushIntersection; const AAxis: TAffineVector; Angle: Single); // @008B35BC
    property TargetObjectByIndex[Index: Integer]: TXBrushSceneObject read GetTargetObjectByIndex;
    property TargetsCount: Integer read GetTargetsCount;
    property RotationRay[const V: TAffineVector]: TAffineVector read GetRotationRay;
    property AxisLength: Single read FAxisLength write FAxisLength;
    property CenterSize: Single read FCenterSize write FCenterSize;
    property Mode: TXEditorBrushMode read FMode write FMode;
    property MoveTolerance: Single read FMoveTolerance write FMoveTolerance;
    property PlaneSize: Single read FPlaneSize write FPlaneSize;
    property ScaleBoxSize: Single read FScaleBoxSize write FScaleBoxSize;
    property ShowBoundingBox: Boolean read FShowBoundingBox write FShowBoundingBox;
    property ShowCustAABBinSP: Boolean read FShowCustAABBinSP write FShowCustAABBinSP;
    property ShowGroupTransform: Boolean read FShowGroupTransform write FShowGroupTransform;
    property ShowTerrainBrush: Boolean read FShowTerrainBrush write FShowTerrainBrush;
    property ShowTrackPoints: Boolean read FShowTrackPoints write FShowTrackPoints;
    property ShowWorldTransform: Boolean read FShowWorldTransform write FShowWorldTransform;
    property Targets: TPersistentObjectList read FTargets write FTargets;
  end;

implementation

uses
  XTypes, OSWGeometry, OSWMisc, OSWOpenGL, OSWState, XBrush, XGameObject, XGroup, XManager, XProject, XProperty, XTerrain, XTrackPoint, XMath, XSpacePartition;

constructor TXEditorBrush.Create(AOwner: TComponent); {@008AE68C}
begin
end;

destructor TXEditorBrush.Destroy; {@008AE85C}
begin
end;

procedure SymmetricPoint(var X, Z: Single; CenterX, CenterZ, PointX, PointZ: Single);
begin
  X := CenterX - (CenterX - PointX);
  Z := CenterZ - (CenterZ - PointZ);
end;

procedure TXEditorBrush.BuildListEllipse(ABaseSceneObject: TOSWBaseSceneObject; var rci: TRenderContextInfo; X, Z, HalfAxisX, RadiusZ, SizeX, SizeZ, OffsetY: Single; ATerrainCollide: Boolean);
var
  I, Count: Integer;
  X1, X2, X3, X4, Z1, Z2, Z3, Z4, H1, H2, H3, H4, H: Single;
  PX, PZ, Distance, Angle, Step, Near, Far: Single;
  Up, Direction: TAffineVector;
  V: TVector;
begin
  V := VectorSubtract(rci.cameraPosition, ABaseSceneObject.FPosition.FCoords);
  V[3] := 0;
  Distance := VectorNorm(V);
  Far := 0.65 * FScene.FCurrentGLCamera.FDepthOfView;
  if Sqr(Far) < Distance then
    Count := 2
  else
  begin
    Near := 0.2 * FScene.FCurrentGLCamera.FDepthOfView;
    if Sqr(Near) < Distance then
      Count := 4
    else
      Count := 8;
  end;
  Step := Pi / Count;
  SetVector(Direction, ABaseSceneObject.FUp.X, ABaseSceneObject.FUp.Y, ABaseSceneObject.FUp.Z);
  if Abs(Direction[0]) > 0.000001 then
    Angle := (Sign(Direction[0]) + 1) * (Pi / 2) + ArcTan(Direction[2] / Direction[0])
  else
    Angle := Sign(Direction[2]) * (-Pi / 2);
  Angle := Pi / 2 + Angle;
  glBegin(GL_LINE_STRIP);
  X1 := -HalfAxisX;
  X2 := 0;
  X3 := HalfAxisX;
  X4 := 0;
  Z1 := Sqrt(1 - Sqr(X1 / HalfAxisX)) * RadiusZ;
  Z2 := Sqrt(1 - Sqr(X2 / HalfAxisX)) * RadiusZ;
  Z3 := Sqrt(1 - Sqr(X3 / HalfAxisX)) * RadiusZ;
  Z4 := Sqrt(1 - Sqr(X4 / HalfAxisX)) * -RadiusZ;
  SymmetricPoint(X, Z, ABaseSceneObject.FPosition.X, -ABaseSceneObject.FPosition.Z,
    X1 / HalfAxisX * SizeX + ABaseSceneObject.FPosition.X, -(Z1 / RadiusZ * SizeZ + ABaseSceneObject.FPosition.Z));
  H1 := gProject.Terrain.RaycastIntersect2(X, Z);
  SymmetricPoint(X, Z, ABaseSceneObject.FPosition.X, -ABaseSceneObject.FPosition.Z,
    X2 / HalfAxisX * SizeX + ABaseSceneObject.FPosition.X, -(Z2 / RadiusZ * SizeZ + ABaseSceneObject.FPosition.Z));
  H2 := gProject.Terrain.RaycastIntersect2(X, Z);
  SymmetricPoint(X, Z, ABaseSceneObject.FPosition.X, -ABaseSceneObject.FPosition.Z,
    X3 / HalfAxisX * SizeX + ABaseSceneObject.FPosition.X, -(Z3 / RadiusZ * SizeZ + ABaseSceneObject.FPosition.Z));
  H3 := gProject.Terrain.RaycastIntersect2(X, Z);
  SymmetricPoint(X, Z, ABaseSceneObject.FPosition.X, -ABaseSceneObject.FPosition.Z,
    X4 / HalfAxisX * SizeX + ABaseSceneObject.FPosition.X, -(Z4 / RadiusZ * SizeZ + ABaseSceneObject.FPosition.Z));
  H4 := gProject.Terrain.RaycastIntersect2(X, Z);
  for I := -Count to Count do
  begin
    PX := Sin(I * Step) * HalfAxisX;
    PZ := Cos(I * Step) * RadiusZ;
    SymmetricPoint(X, Z, ABaseSceneObject.FPosition.X, -ABaseSceneObject.FPosition.Z,
      PX / HalfAxisX * SizeX + ABaseSceneObject.FPosition.X, -(PZ / RadiusZ * SizeZ + ABaseSceneObject.FPosition.Z));
    if ATerrainCollide then
    begin
      if PZ > 0 then
      begin
        if I <= 0 then
          H := (H2 - H1) / (0 + Count) * (I * 2 + Count) + H1
        else
          H := (H3 - H2) / (Count - 0) * (I * 2 - 0) + H2;
      end
      else if I <= 0 then
        H := (H4 - H1) / (0 + Count) * ((-I - Count) * 2 + Count) + H1
      else
        H := (H3 - H4) / (Count - 0) * ((Count - I) * 2 - 0) + H4;
    end
    else
      H := ABaseSceneObject.FPosition.Y;
    H := H / ABaseSceneObject.FScale.Y - ABaseSceneObject.FPosition.Y / ABaseSceneObject.FScale.Y + 0.5;
    SetVector(Direction, PZ, -PX, 0);
    Direction := VectorRotateAroundZ(Direction, Angle);
    PX := Direction[0];
    PZ := Direction[1];
    glVertex3f(PZ, PX, H + OffsetY);
  end;
  glEnd;
end;

procedure TXEditorBrush.BuildListRectangle(ABaseSceneObject: TOSWBaseSceneObject; X, Z, SizeX, SizeZ, OffsetY: Single; ATerrainCollide: Boolean);
var
  Height: Single;
  M: TMatrix;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  M := ABaseSceneObject.MatrixAsAddress^;
  InvertMatrix(M);
  glMultMatrixf(@M);
  SizeX := SizeX * ABaseSceneObject.FScale.X;
  SizeZ := SizeZ * ABaseSceneObject.FScale.Z;
  OffsetY := OffsetY * ABaseSceneObject.FScale.Y;
  glBegin(GL_TRIANGLE_FAN);
  if ATerrainCollide then
  begin
    Height := gProject.Terrain.RaycastIntersect2(X + ABaseSceneObject.FPosition.X, -(Z + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(0.5, 0.5);
    glVertex3f(X + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X + SizeX + ABaseSceneObject.FPosition.X, -(Z + SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(1, 1);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X + SizeX + ABaseSceneObject.FPosition.X, -(Z + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(1, 0.5);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X + SizeX + ABaseSceneObject.FPosition.X, -(Z - SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(1, 0);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z - SizeZ + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X + ABaseSceneObject.FPosition.X, -(Z - SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(0.5, 0);
    glVertex3f(X + ABaseSceneObject.FPosition.X, Height + OffsetY, Z - SizeZ + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X - SizeX + ABaseSceneObject.FPosition.X, -(Z - SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(0, 0);
    glVertex3f(X - SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z - SizeZ + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X - SizeX + ABaseSceneObject.FPosition.X, -(Z + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(0, 0.5);
    glVertex3f(X - SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X - SizeX + ABaseSceneObject.FPosition.X, -(Z + SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(0, 1);
    glVertex3f(X - SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X + ABaseSceneObject.FPosition.X, -(Z + SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(0.5, 1);
    glVertex3f(X + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
    Height := gProject.Terrain.RaycastIntersect2(X + SizeX + ABaseSceneObject.FPosition.X, -(Z + SizeZ + ABaseSceneObject.FPosition.Z));
    glTexCoord2f(1, 1);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, Height + OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
  end
  else
  begin
    glTexCoord2f(0.5, 0.5);
    glVertex3f(X + ABaseSceneObject.FPosition.X, OffsetY, Z + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(1, 1);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(1, 0.5);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(1, 0);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z - SizeZ + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(0.5, 0);
    glVertex3f(X + ABaseSceneObject.FPosition.X, OffsetY, Z - SizeZ + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(0, 0);
    glVertex3f(X - SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z - SizeZ + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(0, 0.5);
    glVertex3f(X - SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(0, 1);
    glVertex3f(X - SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(0.5, 1);
    glVertex3f(X + ABaseSceneObject.FPosition.X, OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
    glTexCoord2f(1, 1);
    glVertex3f(X + SizeX + ABaseSceneObject.FPosition.X, OffsetY, Z + SizeZ + ABaseSceneObject.FPosition.Z);
  end;
  glEnd;
  glPopMatrix;
end;

procedure TXEditorBrush.BuildListPicked(ABaseSceneObject: TOSWBaseSceneObject; var rci: TRenderContextInfo);
var
  Radius, Size: Single;
  Color: TVector;
begin
  if (TXGameObject(ABaseSceneObject).FObjectData <> nil) and
    TXGameObject(ABaseSceneObject).FObjectData.GetPropertyEnabled(TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty) then
  begin
    if TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionOption = stoCircle then
        begin
          rci.GLStates.Disable(stLighting);
          rci.GLStates.SetLineWidth(TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionWidth);
          rci.GLStates.Enable(stBlend);
          rci.GLStates.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
          SetVector(Color, TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionColor.FColor);
          glColor4fv(@Color);
          Radius := TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionSize;
          if TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionAutoScale then
            Size := Radius * ABaseSceneObject.FScale.X
          else
            Size := Radius;
          BuildListEllipse(ABaseSceneObject, rci, 0, 0, Radius, Radius, Size, Size,
            TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionOffsetY, TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionTerrainCollide);
          glColor4fv(@clrWhite);
        end
    else if TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionOption = stoTexture then
        begin
          TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FMaterial.Apply(rci);
          repeat
            BuildListRectangle(ABaseSceneObject, 0, 0, TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionSize, TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionSize,
              TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionOffsetY, TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FSelectionTerrainCollide);
          until not TXGameObject(ABaseSceneObject).FObjectData.FSelectionProperty.FMaterial.UnApply(rci);
        end;
    end;
end;

procedure TXEditorBrush.BuildListTrackPoint(ABaseSceneObject: TOSWBaseSceneObject; var rci: TRenderContextInfo);
var
  I: Integer;
  PointSize: Single;
  Lighting, ColorMatOn, Texture2D: Boolean;
  M: TMatrix;
  Color: TVector;
begin
  ColorMatOn := stColorMaterial in rci.GLStates.FStates;
  Texture2D := stTexture2D in rci.GLStates.FStates;
  Lighting := stLighting in rci.GLStates.FStates;
  PointSize := rci.GLStates.FPointSize;
  glGetFloatv(GL_CURRENT_COLOR, @Color);
  rci.GLStates.Enable(stColorMaterial);
  rci.GLStates.Disable(stTexture2D);
  rci.GLStates.Disable(stLighting);
  rci.GLStates.SetPointSize(4);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  M := ABaseSceneObject.MatrixAsAddress^;
  InvertMatrix(M);
  glMultMatrixf(@M);
  glBegin(GL_POINTS);
  glColor3f(1, 0, 0);
  if (TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44 >= 0) and (TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44 < TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointCount) then
    glVertex3f(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44].Position[0],
  gProject.Terrain.RayCastIntersect(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44].Position[0], -TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44].Position[2]) + 0.102, TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44].Position[2]);
  glColor3f(1, 1, 1);
  for I := 0 to TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointCount - 1 do
    if TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].F10 = 0 then
      if I <> TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44 then
        glVertex3f(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0],
  gProject.Terrain.RayCastIntersect(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0], -TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]) + 0.1, TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]);
  glEnd;
  glColor3f(1, 1, 1);
  glBegin(GL_LINE_STRIP);
  for I := 0 to TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointCount - 1 do
    glVertex3f(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0],
  gProject.Terrain.RayCastIntersect(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0], -TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]) + 0.1, TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]);
  glEnd;
  if (TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44 >= 0) and (TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F44 < TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointCount) then
  begin
    glColor3f(1, 0, 0);
    glBegin(GL_LINE_STRIP);
    glVertex3f(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F20[0],
  gProject.Terrain.RayCastIntersect(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F20[0], -TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F20[2]) + 0.102, TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).F20[2]);
    glVertex3f(ABaseSceneObject.FPosition.X, ABaseSceneObject.FPosition.Y + 0.1, ABaseSceneObject.FPosition.Z);
    glEnd;
  end;
  glBegin(GL_POINTS);
  glColor3f(0, 1, 0);
  for I := 0 to TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointCount - 1 do
    if TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].F10 > 0 then
      glVertex3f(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0],
  gProject.Terrain.RayCastIntersect(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0], -TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]) + 0.101, TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]);
  glEnd;
  if (TXGroup(TXGameObject(ABaseSceneObject).FGroup) <> nil) and (TXGameObject(ABaseSceneObject) = TXGroup(TXGameObject(ABaseSceneObject).FGroup).FFlagman) then
  begin
    rci.GLStates.SetPointSize(10);
    glBegin(GL_POINTS);
    glColor3f(0, 0, 1);
    for I := 0 to TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointCount - 1 do
      if TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].F10 = TXGroup(TXGameObject(ABaseSceneObject).FGroup).FCollectingIndex then
      begin
        glVertex3f(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0],
  gProject.Terrain.RayCastIntersect(TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[0], -TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]) + 0.101, TXTrackPoint(TXGameObject(ABaseSceneObject).FField0495).PointsInfo[I].Position[2]);
        Break;
      end;
    glEnd;
  end;
  glPopMatrix;
  glColor4fv(@Color);
  rci.GLStates.SetPointSize(PointSize);
  rci.GLStates.SetGLState(stLighting, Lighting);
  rci.GLStates.SetGLState(stTexture2D, Texture2D);
  rci.GLStates.SetGLState(stColorMaterial, ColorMatOn);
end;

procedure TXEditorBrush.BuildList(var rci: TRenderContextInfo);
var
  X, Z: Single;
  I: Integer;
  LineWidth, PointSize: Single;
  BlendSrc, BlendDst: TBlendFunction;
  DepthFunc: TComparisonFunction;
  Lighting, DepthWriteMask, DepthTest, Blend, ColorMatOn, Texture2D: Boolean;
  AxisB, AxisC, AxisD, Center: TAffineVector;
  Box: THmgBoundingBox;
  Color: TVector;
  Item: TXBrushSceneObject;
begin
  if rci.ignoreMaterials then
    Exit;
  if not TXProject(FProject).IsEditMode and (not FShowTrackPoints or (TargetsCount = 0)) then
    Exit;
  if (TargetsCount = 0) and not FShowTerrainBrush then
    Exit;
  if (FMode = ebmNone) and not FShowBoundingBox and not FShowTerrainBrush then
    Exit;
  Lighting := stLighting in rci.GLStates.FStates;
  DepthWriteMask := rci.GLStates.FDepthWriteMask;
  DepthFunc := rci.GLStates.FDepthFunc;
  DepthTest := stDepthTest in rci.GLStates.FStates;
  LineWidth := rci.GLStates.FLineWidth;
  BlendSrc := rci.GLStates.FBlendSrcAlpha;
  BlendDst := rci.GLStates.FBlendDstAlpha;
  Blend := stBlend in rci.GLStates.FStates;
  glGetFloatv(GL_CURRENT_COLOR, @Color);
  ColorMatOn := stColorMaterial in rci.GLStates.FStates;
  Texture2D := stTexture2D in rci.GLStates.FStates;
  PointSize := rci.GLStates.FPointSize;
  rci.GLStates.Disable(stLighting);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  rci.GLStates.SetDepthWriteMask(True);
  rci.GLStates.SetDepthFunc(cfLess);
  rci.GLStates.Enable(stDepthTest);
  for I := 0 to TargetsCount - 1 do
  begin
    Item := TargetObjectByIndex[I];
    if Item.FObject is TXGameObject then
    begin
      glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
      glMultMatrixf(PGLfloat(Item.FObject.AbsoluteMatrixAsAddress));
      if TXProject(FProject).IsEditMode then
        BuildListPicked(Item.FObject, rci);
      if FShowTrackPoints and TXTrackPoint(TXGameObject(Item.FObject).FField0495).F4 then
        BuildListTrackPoint(Item.FObject, rci);
    end;
  end;
  rci.GLStates.SetDepthWriteMask(False);
  glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
  if (TargetsCount > 0) and TXProject(FProject).IsEditMode then
  begin
    I := 0;
    if FShowGroupTransform then
    begin
      CalcManipulator(I, Box, Center, AxisB, AxisC, AxisD);
      DrawManipulator(rci, nil, Box, Center, AxisB, AxisC, AxisD);
    end
    else
      while CalcManipulator(I, Box, Center, AxisB, AxisC, AxisD) do
        DrawManipulator(rci, TargetObjectByIndex[I - 1], Box, Center, AxisB, AxisC, AxisD);
  end;
  if FShowTerrainBrush and (TXProject(FProject).FEditManager.FMode <> 0) and TXProject(FProject).IsEditMode then
  begin
    X := TXProject(FProject).FMouseRayX;
    Z := TXProject(FProject).FMouseRayZ;
    glMultMatrixf(PGLfloat(TOSWBaseSceneObject(TXProject(FProject).Terrain.FHeightField).AbsoluteMatrixAsAddress));
    case TXBrushType(TXProject(FProject).FEditManager.FMode) of
      mbtHeight, mbtTexture, mbtCliff, mbtColor:
            DrawTerrainBrush(rci, True, X, Z, TXProject(FProject).FEditManager.GetTerrainBrushSize, TXProject(FProject).FEditManager.GetTerrainBrushSize, 0,
              TXProject(FProject).FEditManager.GetTerrainBrushRound, not TXProject(FProject).FEditManager.GetTerrainBrushRound, False);
      mbtCollision:
            DrawTerrainBrush(rci, True, X, Z, TXProject(FProject).FEditManager.GetEventCollisionChangeSize * 0.5, TXProject(FProject).FEditManager.GetEventCollisionChangeSize * 0.5, 0,
              TXProject(FProject).FEditManager.GetEventCollisionChangeRound, not TXProject(FProject).FEditManager.GetEventCollisionChangeRound, False);
      mbtPatternMask:
            DrawTerrainBrush(rci, True, X, Z, TXProject(FProject).FEditManager.GetEventPatternMaskChangeSize, TXProject(FProject).FEditManager.GetEventPatternMaskChangeSize, 0,
              TXProject(FProject).FEditManager.GetEventPatternMaskChangeRound, not TXProject(FProject).FEditManager.GetEventPatternMaskChangeRound, False);
      mbtDecal:
          DrawTerrainBrush(rci, True, X, Z, TXProject(FProject).FEditManager.FField0128, TXProject(FProject).FEditManager.FField012C, 0, False, True, False);
      mbtConstructor, mbtPattern:
          DrawTerrainBrush(rci, True, X, Z, 0, 0, 0, False, False, True);
      mbtGameObject:
        if TXProject(FProject).FEditManager.FField01E4 > 1 then
          DrawTerrainBrush(rci, True, X, Z, TXProject(FProject).FEditManager.FField01E4 * 0.5, TXProject(FProject).FEditManager.FField01E4 * 0.5, 0, True, False, True)
        else
          DrawTerrainBrush(rci, True, X, Z, 0, 0, 0, False, False, True);
    end;
  end;
  glPopMatrix;
  rci.GLStates.SetPointSize(PointSize);
  rci.GLStates.SetGLState(stTexture2D, Texture2D);
  rci.GLStates.SetGLState(stColorMaterial, ColorMatOn);
  glColor4fv(@Color);
  rci.GLStates.SetGLState(stBlend, Blend);
  rci.GLStates.SetBlendFunc(BlendSrc, BlendDst);
  rci.GLStates.SetLineWidth(LineWidth);
  rci.GLStates.SetGLState(stDepthTest, DepthTest);
  rci.GLStates.SetDepthFunc(DepthFunc);
  rci.GLStates.SetDepthWriteMask(DepthWriteMask);
  rci.GLStates.SetGLState(stLighting, Lighting);
end;

procedure TXEditorBrush.DrawTerrainBrush(var rci: TRenderContextInfo; ATerrainCollide: Boolean; X, Z, SizeX, SizeZ, OffsetY: Single; ARound, ASquare, ACross: Boolean);
const
  MinSize = 0.5;
var
  I: Integer;
  PX, PZ, Step, H: Single;

  procedure DrawLine(X1, Z1, X2, Z2, Step, Length: Single);
  var
    I, Count: Integer;
    PX, PZ, H, Distance, Factor: Single;
  begin
    glBegin(GL_LINE_STRIP);
    Distance := Length;
    Count := MaxInteger(Round(Abs(X1 - X2)), Round(Abs(Z1 - Z2)));
    for I := 0 to Count do
    begin
      Distance := Distance + Step;
      if (Distance > Length) or (I = Count) then
      begin
        Factor := I / Count;
        PX := (X2 - X1) * Factor + X1;
        PZ := (Z2 - Z1) * Factor + Z1;
        if ATerrainCollide then
          H := TXProject(FProject).Terrain.RaycastIntersect2(PX, PZ)
        else
          H := 0;
        glVertex3f(PX, PZ, H + OffsetY);
        Distance := 0;
      end;
    end;
    glEnd;
  end;

begin
  rci.GLStates.Enable(stBlend);
  rci.GLStates.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  glColor4fv(@SelectedColor);
  rci.GLStates.SetLineWidth(2);
  if ARound then
  begin
    Step := Pi / 32;
    glBegin(GL_LINE_STRIP);
    for I := -32 to 32 do
    begin
      PX := Sin(I * Step) * MaxFloat(SizeX, MinSize);
      PZ := Cos(I * Step) * MaxFloat(SizeZ, MinSize);
      if ATerrainCollide then
        H := TXProject(FProject).Terrain.RaycastIntersect2(X + PZ, Z - PX)
      else
        H := 0;
      glVertex3f(X + PZ, Z - PX, H + OffsetY);
    end;
    glEnd;
  end;
  if ASquare then
  begin
    glBegin(GL_LINE_STRIP);
    for I := 0 to Floor(MaxFloat(SizeX, MinSize) * 2) do
    begin
      PX := -MaxFloat(SizeX, MinSize) + I;
      PZ := MaxFloat(SizeZ, MinSize);
      if ATerrainCollide then
        H := TXProject(FProject).Terrain.RaycastIntersect2(X + PX, Z + PZ)
      else
        H := 0;
      glVertex3f(X + PX, Z + PZ, H + OffsetY);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to Floor(MaxFloat(SizeX, MinSize) * 2) do
    begin
      PX := -MaxFloat(SizeX, MinSize) + I;
      PZ := -MaxFloat(SizeZ, MinSize);
      if ATerrainCollide then
        H := TXProject(FProject).Terrain.RaycastIntersect2(X + PX, Z + PZ)
      else
        H := 0;
      glVertex3f(X + PX, Z + PZ, H + OffsetY);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to Floor(MaxFloat(SizeZ, MinSize) * 2) do
    begin
      PX := MaxFloat(SizeX, MinSize);
      PZ := -MaxFloat(SizeZ, MinSize) + I;
      if ATerrainCollide then
        H := TXProject(FProject).Terrain.RaycastIntersect2(X + PX, Z + PZ)
      else
        H := 0;
      glVertex3f(X + PX, Z + PZ, H + OffsetY);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to Floor(MaxFloat(SizeZ, MinSize) * 2) do
    begin
      PX := -MaxFloat(SizeX, MinSize);
      PZ := -MaxFloat(SizeZ, MinSize) + I;
      if ATerrainCollide then
        H := TXProject(FProject).Terrain.RaycastIntersect2(X + PX, Z + PZ)
      else
        H := 0;
      glVertex3f(X + PX, Z + PZ, H + OffsetY);
    end;
    glEnd;
  end;
  if ACross then
  begin
    DrawLine(X - MaxFloat(SizeX, MinSize), Z - MaxFloat(SizeZ, MinSize), X + MaxFloat(SizeX, MinSize), Z + MaxFloat(SizeZ, MinSize), 0.5, 1);
    DrawLine(X + MaxFloat(SizeX, MinSize), Z - MaxFloat(SizeZ, MinSize), X - MaxFloat(SizeX, MinSize), Z + MaxFloat(SizeZ, MinSize), 0.5, 1);
  end;
  rci.GLStates.Disable(stBlend);
end;

procedure TXEditorBrush.DrawManipulator(var rci: TRenderContextInfo; Item: TXBrushSceneObject; const Box: THmgBoundingBox; const Center, AxisB, AxisC, AxisD: TAffineVector);
var
  I: Integer;
begin
  rci.GLStates.Disable(stBlend);
  rci.GLStates.Enable(stDepthTest);
  rci.GLStates.SetDepthWriteMask(True);
  rci.GLStates.SetDepthFunc(cfGEqual);
  for I := 0 to 1 do
  begin
    if FShowBoundingBox then
      DrawBoundingBox(rci, Box);
    if FMode <> ebmNone then
    begin
      DrawAxesSide(rci, ebivXVector, ebivYVector, Item, Center, AxisB, AxisC, PlaneColor1, AxisColorB, AxisColorC);
      DrawAxesSide(rci, ebivYVector, ebivZVector, Item, Center, AxisC, AxisD, PlaneColor2, AxisColorC, AxisColorD);
      DrawAxesSide(rci, ebivZVector, ebivXVector, Item, Center, AxisD, AxisB, PlaneColor3, AxisColorD, AxisColorB);
    end;
    if FMode = ebmMove then
    begin
      DrawMove(rci, ebivXVector, Item, Center, AxisB, clrRed);
      DrawMove(rci, ebivYVector, Item, Center, AxisC, clrGreen);
      DrawMove(rci, ebivZVector, Item, Center, AxisD, clrBlue);
    end;
    if FMode = ebmScale then
    begin
      DrawScale(rci, ebivXVector, Item, Center, AxisB, clrRed);
      DrawScale(rci, ebivYVector, Item, Center, AxisC, clrGreen);
      DrawScale(rci, ebivZVector, Item, Center, AxisD, clrBlue);
    end;
    if FMode = ebmRotate then
    begin
      DrawRotate(rci, ebivXVector, Item, Center, AxisB, clrRed);
      DrawRotate(rci, ebivYVector, Item, Center, AxisC, clrGreen);
      DrawRotate(rci, ebivZVector, Item, Center, AxisD, clrBlue);
    end;
    rci.GLStates.SetDepthFunc(cfLess);
  end;
end;

procedure TXEditorBrush.DrawMove(var rci: TRenderContextInfo; Vector: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis: TAffineVector; Color: TVector);
var
  I: Integer;
  LineColor: TVector;
  Ray, Position, V: TAffineVector;
begin
  rci.GLStates.Disable(stBlend);
  Position := GetMovePosition(Center, Axis);
  if (Intersection.Mode = ebmMove) and (Vector in Intersection.Vectors) and (Intersection.Item = Item) then
  begin
    rci.GLStates.SetLineWidth(2);
    Color := VectorScale(Color, 0.5);
  end
  else
    rci.GLStates.SetLineWidth(1);
  glColor3fv(@Color);
  glBegin(GL_TRIANGLE_FAN);
  glColor3fv(@clrBlack);
  glVertex3fv(@Position);
  Ray := GetRotationRay(Axis);
  glColor3fv(@Color);
  for I := 16 downto 0 do
  begin
    V := VectorRotate(Ray, Axis, c2PI / 16 * I);
    V := VectorScale(V, F114);
    V := VectorSubtract(V, VectorScale(Axis, FMoveTolerance));
    V := VectorAdd(V, Position);
    glVertex3fv(@V);
  end;
  glEnd;
  glBegin(GL_TRIANGLE_FAN);
  V := VectorSubtract(Position, VectorScale(Axis, FMoveTolerance - F118));
  glColor3fv(@clrBlack);
  glVertex3fv(@V);
  glColor3fv(@Color);
  for I := 16 downto 0 do
  begin
    V := VectorRotate(Ray, Axis, c2PI / 16 * I);
    V := VectorScale(V, F114);
    V := VectorSubtract(V, VectorScale(Axis, FMoveTolerance));
    V := VectorAdd(V, Position);
    glVertex3fv(@V);
  end;
  glEnd;
  glBegin(GL_LINES);
  LineColor := VectorScale(Color, 0.5);
  glColor3fv(@LineColor);
  for I := 16 downto 0 do
  begin
    V := VectorRotate(Ray, Axis, c2PI / 16 * I);
    V := VectorScale(V, F114);
    V := VectorSubtract(V, VectorScale(Axis, FMoveTolerance));
    V := VectorAdd(V, Position);
    glVertex3fv(@V);
  end;
  glEnd;
end;

procedure TXEditorBrush.DrawAxesSide(var rci: TRenderContextInfo; Vector1, Vector2: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis1, Axis2: TAffineVector; PlaneColor, Color1, Color2: TVector);
var
  P0, P1, P2, P3: TAffineVector;
begin
  rci.GLStates.Enable(stBlend);
  rci.GLStates.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  P0 := VectorAdd(Center, VectorScale(Axis1, FAxisLength - 0.01));
  P1 := VectorAdd(Center, VectorScale(Axis1, FPlaneSize));
  P2 := VectorAdd(P1, VectorScale(Axis2, FPlaneSize));
  P3 := VectorAdd(Center, VectorScale(Axis2, FPlaneSize));
  if (Intersection.Mode <> ebmNone) and (Vector1 in Intersection.Vectors) and (Vector2 in Intersection.Vectors) and
    (Intersection.Item = Item) then
  begin
    glColor4fv(@PlaneColor);
    glBegin(GL_TRIANGLE_FAN);
    glVertex3fv(@Center);
    glVertex3fv(@P1);
    glVertex3fv(@P2);
    glVertex3fv(@P3);
    glEnd;
  end;
  rci.GLStates.Disable(stBlend);
  if (Intersection.Mode <> ebmNone) and (Vector1 in Intersection.Vectors) and (Intersection.Item = Item) then
  begin
    rci.GLStates.SetLineWidth(2);
    Color1 := VectorScale(Color1, 0.5);
  end
  else
    rci.GLStates.SetLineWidth(1);
  glBegin(GL_LINES);
  glColor3fv(@Color1);
  glVertex3fv(@Center);
  glVertex3fv(@P0);
  glVertex3fv(@P1);
  glVertex3fv(@P2);
  glEnd;
  if (Intersection.Mode <> ebmNone) and (Vector2 in Intersection.Vectors) and (Intersection.Item = Item) then
  begin
    rci.GLStates.SetLineWidth(2);
    Color2 := VectorScale(Color2, 0.5);
  end
  else
    rci.GLStates.SetLineWidth(1);
  glBegin(GL_LINES);
  glColor3fv(@Color2);
  glVertex3fv(@P2);
  glVertex3fv(@P3);
  glEnd;
  rci.GLStates.Disable(stBlend);
end;

function TXEditorBrush.MouseMove(Index, Index2: Integer): Boolean; {@008B12E8}
begin
end;

procedure TXEditorBrush.UpdateIntersection; {@008B1310}
begin
end;

procedure TXEditorBrush.ClearTargetObjects; {@008B21E4}
begin
end;

procedure TXEditorBrush.AddTargetObject(Obj: TOSWBaseSceneObject); {@008B21F0}
begin
end;

function TXEditorBrush.IndexOfTargetObject(Obj: TOSWBaseSceneObject): Integer; {@008B2230}
begin
end;

function TXEditorBrush.GetTargetObjectByIndex(Index: Integer): TXBrushSceneObject; {@008B226C}
begin
end;

function TXEditorBrush.GetTargetsCount: Integer; {@008B22A8}
begin
end;

procedure TXEditorBrush.RemoveTargetObject(Obj: TOSWBaseSceneObject); {@008B22B4}
begin
end;

procedure TXEditorBrush.Notification(AComponent: TComponent; Operation: TOperation); {@008B22E8}
begin
end;

procedure TXEditorBrush.DrawBoundingBox(var rci: TRenderContextInfo; Box: THmgBoundingBox);
begin
  rci.GLStates.Enable(stBlend);
  rci.GLStates.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  glColor4fv(@SelectedColor);
  rci.GLStates.SetLineWidth(1);
  glBegin(GL_LINES);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[6]);
  glEnd;
  rci.GLStates.Disable(stBlend);
end;

procedure TXEditorBrush.DrawScale(var rci: TRenderContextInfo; Vector: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis: TAffineVector; Color: TVector);
var
  I: Integer;
  Box: THmgBoundingBox;
  V: TVector;
begin
  rci.GLStates.Disable(stBlend);
  PAffineVector(@V)^ := GetScalePosition(Center, Axis);
  V[3] := 0;
  if (Intersection.Mode = ebmScale) and (Vector in Intersection.Vectors) and (Intersection.Item = Item) then
  begin
    Color := VectorScale(Color, 0.5);
    rci.GLStates.SetLineWidth(2);
  end
  else
    rci.GLStates.SetLineWidth(1);
  SetBB(Box, VectorScale(XYZHmgVector, FScaleBoxSize / 2));
  for I := 0 to 7 do
    AddVector(Box[I], V);
  glColor4fv(@Color);
  glBegin(GL_QUADS);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[4]);
  glEnd;
  V := VectorScale(Color, 0.7);
  glColor4fv(@V);
  glBegin(GL_LINES);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[6]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[0]);
  glVertex3fv(@Box[4]);
  glVertex3fv(@Box[7]);
  glVertex3fv(@Box[3]);
  glVertex3fv(@Box[1]);
  glVertex3fv(@Box[5]);
  glVertex3fv(@Box[2]);
  glVertex3fv(@Box[6]);
  glEnd;
end;

procedure TXEditorBrush.DrawRotate(var rci: TRenderContextInfo; Vector: TXEditorBrushIntersectionVector; Item: TXBrushSceneObject; const Center, Axis: TAffineVector; Color: TVector);
var
  I: Integer;
  V, Ray: TAffineVector;
begin
  rci.GLStates.Disable(stBlend);
  Ray := GetRotationRay(Axis);
  if (Intersection.Mode = ebmRotate) and (Vector in Intersection.Vectors) and (Intersection.Item = Item) then
  begin
    rci.GLStates.SetLineWidth(2);
    Color := VectorScale(Color, 0.5);
  end
  else
    rci.GLStates.SetLineWidth(1);
  glColor4fv(@Color);
  glBegin(GL_LINE_STRIP);
  for I := 32 downto 0 do
  begin
    V := VectorRotate(Ray, Axis, c2PI / 32 * I);
    V := VectorScale(V, FAxisLength);
    V := VectorAdd(V, Center);
    glVertex3fv(@V);
  end;
  glEnd;
end;

function TXEditorBrush.CalcManipulator(var Index: Integer; out Box: THmgBoundingBox; out Center, AxisB, AxisC, AxisD: TAffineVector): Boolean; {@008B2898}
begin
end;

function TXEditorBrush.GetScalePosition(const V, Axis: TAffineVector): TAffineVector; {@008B2EB4}
begin
end;

function TXEditorBrush.GetMovePosition(const V, Axis: TAffineVector): TAffineVector; {@008B2EEC}
begin
end;

function TXEditorBrush.GetRotationRay(const V: TAffineVector): TAffineVector; {@008B2F24}
begin
end;

procedure TXEditorBrush.UpdateMouseRay(Index, Index2: Integer); {@008B2FA8}
begin
end;

function TXEditorBrush.IsIntersectScale(const V: TAffineVector; var Hit: TAffineVector): Boolean; {@008B30BC}
begin
end;

function TXEditorBrush.IsIntersectMove(const V: TAffineVector; var Hit: TAffineVector): Boolean; {@008B312C}
begin
end;

function TXEditorBrush.IsIntersectRotation(const Perp, Axis, Center: TAffineVector; var Hit: TAffineVector): Boolean; {@008B3188}
begin
end;

function TXEditorBrush.IsIntersectSide(const Center, AxisA, AxisB: TAffineVector; var Hit: TAffineVector): Boolean; {@008B32C4}
begin
end;

function TXEditorBrush.IsIntersectTriSide(const V: TAffineVector; var Hit: TAffineVector): Boolean; {@008B3370}
begin
end;

procedure TXEditorBrush.BeginTransform(const AEditorBrushIntersection: TXEditorBrushIntersection); {@008B33CC}
begin
end;

procedure TXEditorBrush.EndTransform(const AEditorBrushIntersection: TXEditorBrushIntersection); {@008B34B8}
begin
end;

procedure TXEditorBrush.TransformMoveObjects(const AEditorBrushIntersection: TXEditorBrushIntersection; const ADelta: TAffineVector); {@008B3510}
begin
end;

procedure TXEditorBrush.TransformRotateObjects(const AHit: TXEditorBrushIntersection; const AAxis: TAffineVector; Angle: Single); {@008B35BC}
begin
end;

procedure TXEditorBrush.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXEditorBrush.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

end.
