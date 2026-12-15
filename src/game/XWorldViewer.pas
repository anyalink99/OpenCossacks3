unit XWorldViewer;

interface

uses XTerrain, OSWVectorTypes, Classes, OSWGeometry, OSWScene, OSWState, XViewFrustum, XWorld, OSWTexture;

type
  TXWorldViewer = class(TOSWBaseSceneObject) // @size $DC
  public
    FWorld: TXWorld; // @offset $A0
    FTerrain: TXTerrain; // @offset $A4
    FMap: TObject; // @offset $A8
    FWorldViewerCollisionOffset: Single; // @offset $AC
    FWorldViewerCollisionColor: TVector4f; // @offset $B0
    ViewFrustum: TXViewFrustum; // @offset $C0
    FWorldViewerTopologyOffset: Single; // @offset $C4
    FWorldViewerTopologyColor: TVector4f; // @offset $C8
    FWorldViewerCollisionVisible: Boolean; // @offset $D8
    FWorldViewerTopologyVisible: Boolean; // @offset $D9
    constructor Create(AOwner: TComponent); override; // @addr $776788 @slot $2C
    destructor Destroy; override; // @addr $776820
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $776850 @slot $98
    function RayCastIntersect(X, Z: Single): Single; reintroduce; overload; // @addr $7772A8
    function PositionToWorldPoint(X, Z: Single): TCellPoint; // @addr $777550
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $7775D4 @slot $90
    procedure SetWorld(Value: TXWorld); // @addr $7775DC
    procedure SetTerrain(Value: TXTerrain); // @addr $7775E4
    procedure SetMap(Value: TObject); // @addr $7775EC
    procedure SetOffset(val: Single); // @addr $7775F4
    procedure SetColor(Value: TVector4f); // @addr $777604 @ida "void __usercall $name(void *Self@<eax>, float *Value@<edx>);"
    procedure SetTopOffset(val: Single); // @addr $777624
    procedure SetTopColor(Value: TVector4f); // @addr $777634 @ida "void __usercall $name(void *Self@<eax>, float *Value@<edx>);"
  published
    property World: TXWorld read FWorld write SetWorld;
    property Terrain: TXTerrain read FTerrain write SetTerrain;
    property Map: TObject read FMap write SetMap;
    property Offset: Single read FWorldViewerCollisionOffset write SetOffset;
    property TopOffset: Single read FWorldViewerTopologyOffset write SetTopOffset;
    property CollisionVisible: Boolean read FWorldViewerCollisionVisible write FWorldViewerCollisionVisible;
    property TopologyVisible: Boolean read FWorldViewerTopologyVisible write FWorldViewerTopologyVisible;
  end;

implementation

uses OSWMisc, XMap, XMath, XTopology, Math, OSWOpenGL, OSWXOpenGL;

{ @routine $776788 TXWorldViewer_Create }
constructor TXWorldViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ViewFrustum := TXViewFrustum.Create;
  FWorldViewerCollisionOffset := 0;
  FWorldViewerCollisionColor := clrGray30;
  FWorldViewerTopologyOffset := 0.05;
  FWorldViewerTopologyColor := clrGreen;
  SetVisibilityCulling(vcNone);
  FWorldViewerCollisionVisible := False;
  FWorldViewerTopologyVisible := False;
end;
{ @end $776788 }

{ @routine $776820 TXWorldViewer_Destroy }
destructor TXWorldViewer.Destroy;
begin
  ViewFrustum.Free;
  inherited Destroy;
end;
{ @end $776820 }

{ @routine $776850 TXWorldViewer_DoRender }
procedure TXWorldViewer.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
const
  HalfCellWidth = 1 / 4;
var
  Projection, ModelView: TMatrix4f;
  VisibleQuad, CulledQuad, Quad: TQuad;
  MinX, MaxX, MinY, MaxY: Single;
  First, Last: TCellPoint;
  Position: TAffineVector;
  ZoneIndex: Integer;
  Radius: Single;
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  CullFaceEnabled, LightingEnabled, Texture2D, Blend: Boolean;
  Color: TVector;
  I, J: Integer;
begin
  if FVisible and (FWorldViewerCollisionVisible or FWorldViewerTopologyVisible) and
    (FTerrain <> nil) and (FWorld <> nil) and (FMap <> nil) then
  begin
    glGetFloatv($BA7, @Projection);
    glGetFloatv($BA6, @ModelView);
    ViewFrustum.CalculateFrustum(Projection, ModelView);
    ViewFrustum.ViewQuadrangle(VisibleQuad);
    Quad := VisibleQuad;
    MinX := Math.Min(Math.Min(Math.Min(Quad[0][0], Quad[1][0]), Quad[2][0]), Quad[3][0]);
    MaxX := Math.Max(Math.Max(Math.Max(Quad[0][0], Quad[1][0]), Quad[2][0]), Quad[3][0]);
    MinY := Math.Min(Math.Min(Math.Min(Quad[0][2], Quad[1][2]), Quad[2][2]), Quad[3][2]);
    MaxY := Math.Max(Math.Max(Math.Max(Quad[0][2], Quad[1][2]), Quad[2][2]), Quad[3][2]);
    First := PositionToWorldPoint(MinX, MinY);
    Dec(First.X);
    Dec(First.Y);
    Last := PositionToWorldPoint(MaxX, MaxY);
    Inc(Last.X);
    Inc(Last.Y);
    if First.X < 0 then First.X := 0;
    if First.X >= FWorld.Width then First.X := FWorld.Width - 1;
    if First.Y < 0 then First.Y := 0;
    if First.Y >= FWorld.Height then First.Y := FWorld.Height - 1;
    if Last.X < 0 then Last.X := 0;
    if Last.X >= FWorld.Width then Last.X := FWorld.Width - 1;
    if Last.Y < 0 then Last.Y := 0;
    if Last.Y >= FWorld.Height then Last.Y := FWorld.Height - 1;
    CullFaceEnabled := stCullFace in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    Texture2D := stTexture2D in RCI.States.EnabledStates;
    Source := RCI.States.BlendSourceAlpha;
    Destination := RCI.States.BlendDestinationAlpha;
    Blend := stBlend in RCI.States.EnabledStates;
    glGetFloatv($B00, @Color);
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stTexture2D);
    RCI.States.SetBlendFunc(bfOne, bfOne);
    RCI.States.Enable(stBlend);
    if FWorldViewerCollisionVisible then
    begin
      glColor4f(FWorldViewerCollisionColor[0], FWorldViewerCollisionColor[1],
        FWorldViewerCollisionColor[2], FWorldViewerCollisionColor[3]);
      for I := First.X to Last.X do
        for J := First.Y to Last.Y do
          if ((FWorld.Cells[J, I].Priority <> 1) and (FWorld.Cells[J, I].Count > 0)) or
            (FWorld.Cells[J, I].Priority > 1) then
          begin
            glBegin(5);
            Position := FWorld.WorldToPosition(J, I);
            Position[0] := Position[0] - HalfCellWidth;
            Position[2] := Position[2] - HalfCellWidth;
            Position[1] := RayCastIntersect(Position[0], Position[2]);
            glVertex3f(Position[0], Position[1] + FWorldViewerCollisionOffset, Position[2]);
            Position := FWorld.WorldToPosition(J + 1, I);
            Position[0] := Position[0] - HalfCellWidth;
            Position[2] := Position[2] - HalfCellWidth;
            Position[1] := RayCastIntersect(Position[0], Position[2]);
            glVertex3f(Position[0], Position[1] + FWorldViewerCollisionOffset, Position[2]);
            Position := FWorld.WorldToPosition(J, I + 1);
            Position[0] := Position[0] - HalfCellWidth;
            Position[2] := Position[2] - HalfCellWidth;
            Position[1] := RayCastIntersect(Position[0], Position[2]);
            glVertex3f(Position[0], Position[1] + FWorldViewerCollisionOffset, Position[2]);
            Position := FWorld.WorldToPosition(J + 1, I + 1);
            Position[0] := Position[0] - HalfCellWidth;
            Position[2] := Position[2] - HalfCellWidth;
            Position[1] := RayCastIntersect(Position[0], Position[2]);
            glVertex3f(Position[0], Position[1] + FWorldViewerCollisionOffset, Position[2]);
            glEnd;
          end;
    end;
    if FWorldViewerTopologyVisible and (FWorld.FTopology <> nil) then
    begin
      glColor4f(FWorldViewerTopologyColor[0], FWorldViewerTopologyColor[1],
        FWorldViewerTopologyColor[2], FWorldViewerTopologyColor[3]);
      glBegin(1);
      for I := First.X to Last.X do
        for J := First.Y to Last.Y do
        begin
          ZoneIndex := FWorld.FTopology.GetTopZonesMap(I, J);
          if I > 0 then
            if FWorld.FTopology.GetTopZonesMap(I - 1, J) <> ZoneIndex then
            begin
              Position := FWorld.WorldToPosition(J, I);
              Position[0] := Position[0] - HalfCellWidth;
              Position[2] := Position[2] - HalfCellWidth;
              Position[1] := RayCastIntersect(Position[0], Position[2]);
              glVertex3f(Position[0], Position[1] + FWorldViewerTopologyOffset, Position[2]);
              Position := FWorld.WorldToPosition(J + 1, I);
              Position[0] := Position[0] - HalfCellWidth;
              Position[2] := Position[2] - HalfCellWidth;
              Position[1] := RayCastIntersect(Position[0], Position[2]);
              glVertex3f(Position[0], Position[1] + FWorldViewerTopologyOffset, Position[2]);
            end;
          if J > 0 then
            if FWorld.FTopology.GetTopZonesMap(I, J - 1) <> ZoneIndex then
            begin
              Position := FWorld.WorldToPosition(J, I);
              Position[0] := Position[0] - HalfCellWidth;
              Position[2] := Position[2] - HalfCellWidth;
              Position[1] := RayCastIntersect(Position[0], Position[2]);
              glVertex3f(Position[0], Position[1] + FWorldViewerTopologyOffset, Position[2]);
              Position := FWorld.WorldToPosition(J, I + 1);
              Position[0] := Position[0] - HalfCellWidth;
              Position[2] := Position[2] - HalfCellWidth;
              Position[1] := RayCastIntersect(Position[0], Position[2]);
              glVertex3f(Position[0], Position[1] + FWorldViewerTopologyOffset, Position[2]);
            end;
        end;
      glEnd;
      Radius := 0.03;
      with FWorld.FTopology do
        for J := 0 to High(FZones) do
          if Math.InRange(FZones[J].FCenterX, MinX, MaxX) and
            Math.InRange(FZones[J].FCenterY, MinY, MaxY) then
          begin
            glBegin(5);
            Position[0] := FZones[J].FCenterX;
            Position[2] := FZones[J].FCenterY;
            Position[1] := RayCastIntersect(Position[0], Position[2]);
            glVertex3f(Position[0] - Radius, Position[1] + FWorldViewerTopologyOffset, Position[2] - Radius);
            glVertex3f(Position[0] + Radius, Position[1] + FWorldViewerTopologyOffset, Position[2] - Radius);
            glVertex3f(Position[0] - Radius, Position[1] + FWorldViewerTopologyOffset, Position[2] + Radius);
            glVertex3f(Position[0] + Radius, Position[1] + FWorldViewerTopologyOffset, Position[2] + Radius);
            glEnd;
          end;
    end;
    glColor4fv(@Color);
    RCI.States.SetGLState(stBlend, Blend);
    RCI.States.SetBlendFunc(Source, Destination);
    RCI.States.SetGLState(stTexture2D, Texture2D);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stCullFace, CullFaceEnabled);
    inherited DoRender(RCI, RenderSelf, RenderChildren);
  end;
end;
{ @end $776850 }

{ @routine $7772A8 TXWorldViewer_RayCastIntersect }
function TXWorldViewer.RayCastIntersect(X, Z: Single): Single;
var
  CornerX, CornerY: Integer;
  MapX, MapY: Single;
  FloorX, FloorZ: Integer;
  A, B, C: TAffineVector;
  Plane: TVector4f;
  GridX, GridY: Integer;
begin
  if FTerrain <> nil then
  begin
    FloorX := OSWGeometry.Floor(X);
    FloorZ := OSWGeometry.Floor(Z);
    GridX := FloorX + TXTerrain(FTerrain).Width div 2;
    GridY := OSWGeometry.Floor(-Z) + TXTerrain(FTerrain).Height div 2;
    if FloorZ = Z then GridY := GridY - 1;
    OSWGeometry.SetVector(A, FloorX, TXTerrain(FTerrain).TerrainData.GetHeightData(GridX, GridY), FloorZ + 1);
    OSWGeometry.SetVector(B, FloorX + 1, TXTerrain(FTerrain).TerrainData.GetHeightData(GridX + 1, GridY + 1), FloorZ);
    if X - FloorX + Z - FloorZ > 1 then
      OSWGeometry.SetVector(C, FloorX + 1, TXTerrain(FTerrain).TerrainData.GetHeightData(GridX + 1, GridY), FloorZ + 1)
    else
      OSWGeometry.SetVector(C, FloorX, TXTerrain(FTerrain).TerrainData.GetHeightData(GridX, GridY + 1), FloorZ);
    Plane := PlaneMake(A, B, C);
    Result := -(Plane[0] * X + Plane[2] * Z + Plane[3]) / Plane[1];
    MapX := TXTerrain(FTerrain).Width div 2 + X;
    MapY := TXTerrain(FTerrain).Height div 2 + Z;
    GridX := OSWGeometry.Trunc(MapX);
    GridY := OSWGeometry.Trunc(MapY);
    if MapY - GridY > 0.5 then CornerY := 1 else CornerY := 0;
    if MapX - GridX > 0.5 then CornerX := 1 else CornerX := 0;
    Result := TXTerrain(FTerrain).TerrainData.GetCliffInf(GridX, GridY).Corners[CornerX, CornerY] + Result;
  end
  else Result := 0;
end;
{ @end $7772A8 }

{ @routine $777550 TXWorldViewer_PositionToWorldPoint }
function TXWorldViewer.PositionToWorldPoint(X, Z: Single): TCellPoint;
begin
  Result.X := Round(Sqrt(TXMap(FMap).CellsPerTile) * (TXMap(FMap).FWidth div 2 + X));
  Result.Y := Round(Sqrt(TXMap(FMap).CellsPerTile) * (TXMap(FMap).FHeight div 2 + Z));
end;
{ @end $777550 }

{ @routine $7775D4 TXWorldViewer_BuildList }
procedure TXWorldViewer.BuildList(var RCI: TRenderContextInfo);
begin
  inherited BuildList(RCI);
end;
{ @end $7775D4 }

{ @routine $7775DC TXWorldViewer_SetWorld }
procedure TXWorldViewer.SetWorld(Value: TXWorld);
begin
  FWorld := Value;
end;
{ @end $7775DC }

{ @routine $7775E4 TXWorldViewer_SetTerrain }
procedure TXWorldViewer.SetTerrain(Value: TXTerrain);
begin
  FTerrain := Value;
end;
{ @end $7775E4 }

{ @routine $7775EC TXWorldViewer_SetMap }
procedure TXWorldViewer.SetMap(Value: TObject);
begin
  FMap := Value;
end;
{ @end $7775EC }

{ @routine $7775F4 TXWorldViewer_SetOffset }
procedure TXWorldViewer.SetOffset(val: Single);
begin
  FWorldViewerCollisionOffset := val;
end;
{ @end $7775F4 }

{ @routine $777604 TXWorldViewer_SetColor }
procedure TXWorldViewer.SetColor(Value: TVector4f);
begin
  FWorldViewerCollisionColor := Value;
end;
{ @end $777604 }

{ @routine $777624 TXWorldViewer_SetTopOffset }
procedure TXWorldViewer.SetTopOffset(val: Single);
begin
  FWorldViewerTopologyOffset := val;
end;
{ @end $777624 }

{ @routine $777634 TXWorldViewer_SetTopColor }
procedure TXWorldViewer.SetTopColor(Value: TVector4f);
begin
  FWorldViewerTopologyColor := Value;
end;
{ @end $777634 }

// @unit-initialization $777684
// @unit-finalization $777654
initialization
end.
