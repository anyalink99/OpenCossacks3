unit XPatternMask;

interface

uses OSWVectorTypes, Classes, Types, OSWState, XViewFrustum, OSWScene, OSWGeometry, XTerrain, OSWTexture;

type

  TXPatternMask = class(TOSWBaseSceneObject) // @size $E0
  public
    FWidth: Integer; // @offset $A0
    FHeight: Integer; // @offset $A4
    FCells: array of array of Boolean; // @offset $A8
    StartPoint: TAffineVector; // @offset $AC
    EndPoint: TAffineVector; // @offset $B8
    Terrain: TXTerrain; // @offset $C4
    FHeightOffset: Single; // @offset $C8
    FColor: TVector4f; // @offset $CC
    FViewFrustum: TXViewFrustum; // @offset $DC
    procedure Clear; // @addr $764D9C
    procedure SetSize(Height, Width: Integer); // @addr $7650B0
    procedure SetCell(Y, X: Integer; Value: Boolean); // @addr $764E04
    constructor Create(AOwner: TComponent); override; // @addr $764CC0 @slot $2C
    destructor Destroy; override; // @addr $764D50
    function GetCell(Y, X: Integer): Boolean; // @addr $764DD4
    function PositionToMask(const Position: TAffineVector): TPoint; overload; // @addr $765AF0
    function PositionToMask(X, Z: Single): TPoint; overload; // @addr $765B30 @identity PositionToMaskXZ
    function MaskToPosition(Y, X: Integer): TAffineVector; // @addr $765B74 @ida "void __userpurge $name(void *Self@<eax>, int Y@<edx>, int X@<ecx>, float *Result@<^0>);"
    procedure DoFill(Y, X, MinY, MinX, MaxY, MaxX: Integer); // @addr $764E34
    procedure Fill(X, Z: Single); // @addr $764F38
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $7650F0 @slot $98
  end;

implementation

uses OSWMisc, Math, OSWOpenGL, XTerrainData;

{ @routine $764CC0 TXPatternMask_Create }
constructor TXPatternMask.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FViewFrustum := TXViewFrustum.Create;
  FHeightOffset := 0.01;
  FColor[0] := 0.3;
  FColor[1] := 0;
  FColor[2] := 0;
  FColor[3] := 0.5;
  SetVisibilityCulling(vcNone);
  FCells := nil;
end;
{ @end $764CC0 }

{ @routine $764D50 TXPatternMask_Destroy }
destructor TXPatternMask.Destroy;
begin
  SetSize(0, 0);
  FCells := nil;
  FViewFrustum.Free;
  inherited Destroy;
end;
{ @end $764D50 }

{ @routine $764D9C TXPatternMask_Clear }
procedure TXPatternMask.Clear;
var
  Y: Integer;
begin
  if FWidth > 0 then
    for Y := 0 to FHeight - 1 do
      FillChar(FCells[Y, 0], FWidth * SizeOf(Boolean), 0);
end;
{ @end $764D9C }

{ @routine $764DD4 TXPatternMask_GetCell }
function TXPatternMask.GetCell(Y, X: Integer): Boolean;
begin
  Result := False;
  if (Y >= 0) and (Y < FHeight) and (X >= 0) and (X < FWidth) then Result := FCells[Y, X];
end;
{ @end $764DD4 }

{ @routine $764E04 TXPatternMask_SetCell }
procedure TXPatternMask.SetCell(Y, X: Integer; Value: Boolean);
begin
  if (Y >= 0) and (Y < FHeight) and (X >= 0) and (X < FWidth) then FCells[Y, X] := Value;
end;
{ @end $764E04 }

{ @routine $764E34 TXPatternMask_DoFill }
procedure TXPatternMask.DoFill(Y, X, MinY, MinX, MaxY, MaxX: Integer);
var
  StackX, StackY: array of Integer;
  Top, Cap, CurX, CurY, LowY, HighY, LowX, HighX: Integer;

  procedure PushCell(NY, NX: Integer);
  begin
    FCells[NY, NX] := True;
    if Top >= Cap then
    begin
      if Cap = 0 then Cap := 256 else Cap := Cap * 2;
      SetLength(StackX, Cap);
      SetLength(StackY, Cap);
    end;
    StackX[Top] := NX;
    StackY[Top] := NY;
    Inc(Top);
  end;

begin
  if (Y < 0) or (Y >= FHeight) or (X < 0) or (X >= FWidth) then Exit;
  LowY := MinY;
  if LowY < 0 then LowY := 0;
  HighY := MaxY;
  if HighY > FHeight - 1 then HighY := FHeight - 1;
  LowX := MinX;
  if LowX < 0 then LowX := 0;
  HighX := MaxX;
  if HighX > FWidth - 1 then HighX := FWidth - 1;

  StackX := nil;
  StackY := nil;
  Top := 0;
  Cap := 0;
  PushCell(Y, X);
  while Top > 0 do
  begin
    Dec(Top);
    CurX := StackX[Top];
    CurY := StackY[Top];
    if (CurY > LowY) and not FCells[CurY - 1, CurX] then
      PushCell(CurY - 1, CurX);
    if (CurY < HighY) and not FCells[CurY + 1, CurX] then
      PushCell(CurY + 1, CurX);
    if (CurX > LowX) and not FCells[CurY, CurX - 1] then
      PushCell(CurY, CurX - 1);
    if (CurX < HighX) and not FCells[CurY, CurX + 1] then
      PushCell(CurY, CurX + 1);
  end;
end;
{ @end $764E34 }

{ @routine $764F38 TXPatternMask_Fill }
procedure TXPatternMask.Fill(X, Z: Single);
var
  Cell, LowCell, HighCell: TPoint;
  First, Last: TAffineVector;
begin
  First := StartPoint;
  First[2] := -First[2];
  Last := EndPoint;
  Last[2] := -Last[2];
  if First[0] > Last[0] then
  begin
    First[0] := First[0] + Last[0];
    Last[0] := First[0] - Last[0];
    First[0] := First[0] - Last[0];
  end;
  if First[2] > Last[2] then
  begin
    First[2] := First[2] + Last[2];
    Last[2] := First[2] - Last[2];
    First[2] := First[2] - Last[2];
  end;
  First[0] := OSWGeometry.Floor(First[0]);
  Last[0] := OSWGeometry.Floor(Last[0]);
  First[2] := OSWGeometry.Floor(First[2]);
  Last[2] := OSWGeometry.Floor(Last[2]);
  Cell := PositionToMask(X, Z);
  LowCell := PositionToMask(First);
  HighCell := PositionToMask(Last);
  if (Cell.X >= 0) and (Cell.X < FWidth) then
    if (Cell.Y >= 0) and (Cell.Y < FHeight) then
      if (Cell.X >= LowCell.X) and (Cell.X <= HighCell.X) then
        if (Cell.Y >= LowCell.Y) and (Cell.Y <= HighCell.Y) then
          if not FCells[Cell.Y, Cell.X] then
            DoFill(Cell.Y, Cell.X, LowCell.Y, LowCell.X, HighCell.Y, HighCell.X);
end;
{ @end $764F38 }

{ @routine $7650B0 TXPatternMask_SetSize }
procedure TXPatternMask.SetSize(Height, Width: Integer);
begin
  FWidth := Width;
  FHeight := Height;
  SetLength(FCells, FHeight, FWidth);
  Clear;
end;
{ @end $7650B0 }

{ @routine $7650F0 TXPatternMask_DoRender }
procedure TXPatternMask.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Projection, ModelView: TMatrix4f;
  Quad: TFrustumQuad;
  Corners: TFrustumSides;
  MinX, MaxX, MinZ, MaxZ: Single;
  LowCell, HighCell: TPoint;
  StepsX, StepsZ: Integer;
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  WasCull, WasLighting, WasTexture: Boolean;
  WasBlend: Boolean;
  I, J: Integer;
  Vertex, First, Last: TAffineVector;
  SavedColor: TVector4f;
begin
  if FVisible and (Terrain <> nil) and (FWidth > 0) and (FHeight > 0) then
  begin
    glGetFloatv($BA7, @Projection);
    glGetFloatv($BA6, @ModelView);
    FViewFrustum.CalculateFrustum(Projection, ModelView);
    FViewFrustum.ViewQuadrangle(Quad);
    Corners[0] := Quad;
    MinX := Math.Min(Math.Min(Math.Min(Corners[0][0][0], Corners[0][1][0]), Corners[0][2][0]), Corners[0][3][0]);
    MaxX := Math.Max(Math.Max(Math.Max(Corners[0][0][0], Corners[0][1][0]), Corners[0][2][0]), Corners[0][3][0]);
    MinZ := Math.Min(Math.Min(Math.Min(Corners[0][0][2], Corners[0][1][2]), Corners[0][2][2]), Corners[0][3][2]);
    MaxZ := Math.Max(Math.Max(Math.Max(Corners[0][0][2], Corners[0][1][2]), Corners[0][2][2]), Corners[0][3][2]);
    LowCell := PositionToMask(MinX, MinZ);
    Dec(LowCell.X);
    Dec(LowCell.Y);
    HighCell := PositionToMask(MaxX, MaxZ);
    Inc(HighCell.X);
    Inc(HighCell.Y);
    if LowCell.X < 0 then LowCell.X := 0;
    if LowCell.X >= FWidth then LowCell.X := FWidth - 1;
    if LowCell.Y < 0 then LowCell.Y := 0;
    if LowCell.Y >= FHeight then LowCell.Y := FHeight - 1;
    if HighCell.X < 0 then HighCell.X := 0;
    if HighCell.X >= FWidth then HighCell.X := FWidth - 1;
    if HighCell.Y < 0 then HighCell.Y := 0;
    if HighCell.Y >= FHeight then HighCell.Y := FHeight - 1;
    WasCull := stCullFace in RCI.States.EnabledStates;
    WasLighting := stLighting in RCI.States.EnabledStates;
    WasTexture := stTexture2D in RCI.States.EnabledStates;
    Source := RCI.States.BlendSourceAlpha;
    Destination := RCI.States.BlendDestinationAlpha;
    WasBlend := stBlend in RCI.States.EnabledStates;
    glGetFloatv($B00, @SavedColor);
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stTexture2D);
    RCI.States.SetBlendFunc(bfOne, bfOne);
    RCI.States.Enable(stBlend);
    glColor4f(FColor[0], FColor[1], FColor[2], FColor[3]);
    for I := LowCell.X to HighCell.X do
      for J := LowCell.Y to HighCell.Y do
        if FCells[J, I] then
        begin
          glBegin(5);
          Vertex := MaskToPosition(J, I);
          Vertex[1] := Terrain.TerrainData.GetHeightData(I, FHeight - J);
          glVertex3f(Vertex[0], Vertex[1] + FHeightOffset, Vertex[2]);
          Vertex := MaskToPosition(J + 1, I);
          Vertex[1] := Terrain.TerrainData.GetHeightData(I, FHeight - J - 1);
          glVertex3f(Vertex[0], Vertex[1] + FHeightOffset, Vertex[2]);
          Vertex := MaskToPosition(J, I + 1);
          Vertex[1] := Terrain.TerrainData.GetHeightData(I + 1, FHeight - J);
          glVertex3f(Vertex[0], Vertex[1] + FHeightOffset, Vertex[2]);
          Vertex := MaskToPosition(J + 1, I + 1);
          Vertex[1] := Terrain.TerrainData.GetHeightData(I + 1, FHeight - J - 1);
          glVertex3f(Vertex[0], Vertex[1] + FHeightOffset, Vertex[2]);
          glEnd;
        end;
    First := StartPoint;
    First[2] := -First[2];
    Last := EndPoint;
    Last[2] := -Last[2];
    if First[0] > Last[0] then
    begin
      First[0] := First[0] + Last[0];
      Last[0] := First[0] - Last[0];
      First[0] := First[0] - Last[0];
    end;
    if First[2] > Last[2] then
    begin
      First[2] := First[2] + Last[2];
      Last[2] := First[2] - Last[2];
      First[2] := First[2] - Last[2];
    end;
    First[0] := OSWGeometry.Floor(First[0]);
    Last[0] := OSWGeometry.Floor(Last[0]) + 1;
    First[2] := OSWGeometry.Floor(First[2]);
    Last[2] := OSWGeometry.Floor(Last[2]) + 1;
    StepsX := Round(Last[0] - First[0]) + 1;
    StepsZ := Round(Last[2] - First[2]) + 1;
    glColor4f(1, 0, 1, 1);
    glBegin(3);
    for J := 0 to StepsX - 1 do
    begin
      Vertex[0] := First[0] + J;
      Vertex[2] := First[2];
      Vertex[1] := Terrain.TerrainData.GetHeightData(Round(Vertex[0] + Terrain.TerrainData.Width / 2),
        Round(-Vertex[2] + Terrain.TerrainData.Height / 2));
      glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
    end;
    glEnd;
    glBegin(3);
    for J := 0 to StepsX - 1 do
    begin
      Vertex[0] := First[0] + J;
      Vertex[2] := Last[2];
      Vertex[1] := Terrain.TerrainData.GetHeightData(Round(Vertex[0] + Terrain.TerrainData.Width / 2),
        Round(-Vertex[2] + Terrain.TerrainData.Height / 2));
      glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
    end;
    glEnd;
    glBegin(3);
    for I := 0 to StepsZ - 1 do
    begin
      Vertex[0] := First[0];
      Vertex[2] := First[2] + I;
      Vertex[1] := Terrain.TerrainData.GetHeightData(Round(Vertex[0] + Terrain.TerrainData.Width / 2),
        Round(-Vertex[2] + Terrain.TerrainData.Height / 2));
      glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
    end;
    glEnd;
    glBegin(3);
    for I := 0 to StepsZ - 1 do
    begin
      Vertex[0] := Last[0];
      Vertex[2] := First[2] + I;
      Vertex[1] := Terrain.TerrainData.GetHeightData(Round(Vertex[0] + Terrain.TerrainData.Width / 2),
        Round(-Vertex[2] + Terrain.TerrainData.Height / 2));
      glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
    end;
    glEnd;
    glColor4fv(@SavedColor);
    RCI.States.SetGLState(stBlend, WasBlend);
    RCI.States.SetBlendFunc(Source, Destination);
    RCI.States.SetGLState(stTexture2D, WasTexture);
    RCI.States.SetGLState(stLighting, WasLighting);
    RCI.States.SetGLState(stCullFace, WasCull);
    inherited DoRender(RCI, RenderSelf, RenderChildren);
  end;
end;
{ @end $7650F0 }

{ @routine $765AF0 TXPatternMask_PositionToMask }
function TXPatternMask.PositionToMask(const Position: TAffineVector): TPoint;
begin
  Result.X := OSWGeometry.Floor(Position[0]) + FWidth div 2;
  Result.Y := OSWGeometry.Floor(Position[2]) + FHeight div 2;
end;
{ @end $765AF0 }

{ @routine $765B30 TXPatternMask_PositionToMaskXZ }
function TXPatternMask.PositionToMask(X, Z: Single): TPoint; // @identity PositionToMaskXZ
begin
  Result.X := OSWGeometry.Floor(X) + FWidth div 2;
  Result.Y := OSWGeometry.Floor(Z) + FHeight div 2;
end;
{ @end $765B30 }

{ @routine $765B74 TXPatternMask_MaskToPosition }
function TXPatternMask.MaskToPosition(Y, X: Integer): TAffineVector;
begin
  Result[0] := X - FWidth div 2;
  Result[1] := 0;
  Result[2] := Y - FHeight div 2;
end;
{ @end $765B74 }

// @unit-initialization $765BE8
// @unit-finalization $765BB8
initialization
end.
