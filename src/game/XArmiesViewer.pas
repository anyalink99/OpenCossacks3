unit XArmiesViewer;

interface

uses OSWState, Classes, OSWScene, XPlayer, XTerrain, OSWTexture;

type
  TXArmiesViewer = class(TOSWBaseSceneObject) // @size $B0
  public
    FTerrain: TXTerrain; // @offset $A0
    FOffset: Single; // @offset $A4
    FPlayers: TXPlayers; // @offset $A8
    FReservedAC: Cardinal; // @offset $AC
    constructor Create(AOwner: TComponent); override; // @addr $765D90 @slot $2C
    destructor Destroy; override; // @addr $765DD0
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $765DF8 @slot $90
    procedure DoDrawArmies(var RCI: TRenderContextInfo; Armies: TXArmies); // @addr $765E00
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $765F90 @slot $98
    function RayCastIntersect(X, Y: Single): Single; // @addr $766174
  published
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property Offset: Single read FOffset write FOffset;
    property Players: TXPlayers read FPlayers write FPlayers;
  end;

implementation

uses XTypes, OSWVectorTypes, OSWMisc, OSWOpenGL, OSWGeometry, XMath;

{ @routine $765D90 TXArmiesViewer_Create }
constructor TXArmiesViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
end;
{ @end $765D90 }

{ @routine $765DD0 TXArmiesViewer_Destroy }
destructor TXArmiesViewer.Destroy;
begin
  inherited Destroy;
end;
{ @end $765DD0 }

{ @routine $765DF8 TXArmiesViewer_BuildList }
procedure TXArmiesViewer.BuildList(var RCI: TRenderContextInfo);
begin
  inherited BuildList(RCI);
end;
{ @end $765DF8 }

{ @routine $765E00 TXArmiesViewer_DoDrawArmies }
procedure TXArmiesViewer.DoDrawArmies(var RCI: TRenderContextInfo; Armies: TXArmies);
var
  I: Integer;
  Middle, A, B, C, D: TAffineVector;
  PointSize: Single;
begin
  if Armies <> nil then
    for I := 0 to Armies.Count - 1 do
    begin
      glBegin(2);
      A[0] := Armies.GetArmy(I).Bounds[0][0];
      A[2] := Armies.GetArmy(I).Bounds[0][2];
      B[0] := Armies.GetArmy(I).Bounds[1][0];
      B[2] := Armies.GetArmy(I).Bounds[1][2];
      C[0] := Armies.GetArmy(I).Bounds[2][0];
      C[2] := Armies.GetArmy(I).Bounds[2][2];
      D[0] := Armies.GetArmy(I).Bounds[3][0];
      D[2] := Armies.GetArmy(I).Bounds[3][2];
      A[1] := RayCastIntersect(A[0], A[2]);
      B[1] := RayCastIntersect(B[0], B[2]);
      C[1] := RayCastIntersect(C[0], C[2]);
      D[1] := RayCastIntersect(D[0], D[2]);
      glVertex3fv(@A);
      glVertex3fv(@B);
      glVertex3fv(@C);
      glVertex3fv(@D);
      glEnd;
      PointSize := RCI.States.FPointSize;
      RCI.States.SetPointSize(4);
      glBegin(0);
      Middle := VectorLerp(A, B, 0.5);
      glVertex3fv(@Middle);
      glEnd;
      RCI.States.SetPointSize(PointSize);
    end;
end;
{ @end $765E00 }

{ @routine $765F90 TXArmiesViewer_DoRender }
procedure TXArmiesViewer.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  CullFaceEnabled, LightingEnabled, Textured, DepthTestEnabled, Blending: Boolean;
  Color: TVector;
  I: Integer;
begin
  if Players <> nil then
  begin
    CullFaceEnabled := stCullFace in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    Textured := stTexture2D in RCI.States.EnabledStates;
    DepthTestEnabled := stDepthTest in RCI.States.EnabledStates;
    Source := RCI.States.BlendSourceAlpha;
    Destination := RCI.States.BlendDestinationAlpha;
    Blending := stBlend in RCI.States.EnabledStates;
    glGetFloatv($B00, @Color);
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stTexture2D);
    RCI.States.Disable(stDepthTest);
    RCI.States.SetBlendFunc(bfOne, bfOne);
    RCI.States.Disable(stBlend);
    glColor4f(1, 0, 0, 1);
    for I := 0 to Players.FItems.Count - 1 do
      if TXPlayer(Players.FItems.Get(I)).FControlModeInt = cmPC then
      begin
        glColor4f(1, 0, 0, 1);
        DoDrawArmies(RCI, TXPlayer(Players.FItems.Get(I)).Armies);
        glColor4f(0, 0, 1, 1);
        DoDrawArmies(RCI, TXPlayer(Players.FItems.Get(I)).OpponentArmies);
      end;
    glColor4fv(@Color);
    RCI.States.SetGLState(stBlend, Blending);
    RCI.States.SetBlendFunc(Source, Destination);
    RCI.States.SetGLState(stDepthTest, DepthTestEnabled);
    RCI.States.SetGLState(stTexture2D, Textured);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stCullFace, CullFaceEnabled);
  end;
  inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $765F90 }

{ @routine $766174 TXArmiesViewer_RayCastIntersect }
function TXArmiesViewer.RayCastIntersect(X, Y: Single): Single;
var
  CornerX, CornerY: Integer;
  MapX, MapY: Single;
  FloorX, FloorZ: Integer;
  A, B, C: TAffineVector;
  Plane: TVector4f;
  GridX, GridY: Integer;
begin
  if Terrain <> nil then
  begin
    FloorX := OSWGeometry.Floor(X);
    FloorZ := OSWGeometry.Floor(Y);
    GridX := FloorX + Terrain.Width div 2;
    GridY := OSWGeometry.Floor(-Y) + Terrain.Height div 2;
    if FloorZ = Y then GridY := GridY - 1;
    OSWGeometry.SetVector(A, FloorX, Terrain.TerrainData.GetHeightData(GridX, GridY), FloorZ + 1);
    OSWGeometry.SetVector(B, FloorX + 1, Terrain.TerrainData.GetHeightData(GridX + 1, GridY + 1), FloorZ);
    if X - FloorX + Y - FloorZ > 1 then
      OSWGeometry.SetVector(C, FloorX + 1, Terrain.TerrainData.GetHeightData(GridX + 1, GridY), FloorZ + 1)
    else
      OSWGeometry.SetVector(C, FloorX, Terrain.TerrainData.GetHeightData(GridX, GridY + 1), FloorZ);
    Plane := PlaneMake(A, B, C);
    Result := -(Plane[0] * X + Plane[2] * Y + Plane[3]) / Plane[1];
    MapX := Terrain.Width div 2 + X;
    MapY := Terrain.Height div 2 + Y;
    GridX := OSWGeometry.Trunc(MapX);
    GridY := OSWGeometry.Trunc(MapY);
    if MapY - GridY > 0.5 then CornerY := 1 else CornerY := 0;
    if MapX - GridX > 0.5 then CornerX := 1 else CornerX := 0;
    Result := Terrain.TerrainData.GetCliffInf(GridX, GridY).Corners[CornerX, CornerY] + Result;
  end
  else Result := 0;
end;
{ @end $766174 }

// @unit-initialization $76644C
// @unit-finalization $76641C
initialization
end.
