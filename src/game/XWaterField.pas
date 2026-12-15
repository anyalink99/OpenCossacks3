unit XWaterField;
interface
uses OSWGeometryBB, XWater, OSWGeometry, OSWState, Classes, SysUtils, OSWScene, OSWPersistentClasses, OSWTexture;
type
  TXWaterFields = class;
  TXWaterField = class(TOSWBaseSceneObject) // @size $B0
  public
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $73AC90
    procedure SetWidth(Value: Single); // @addr $73AB0C
    destructor Destroy; override; // @addr $73AC54
    constructor Create(AOwner: TComponent); override; // @addr $73AB88
    function AxisAlignedBoundingBox: TAABB; override; // @addr $73B520 @ida "void __usercall $name(void *Self@<eax>, TAABB *Result@<edx>);"
    function AbsoluteY: Single; // @addr $73B660
  public
    Name: AnsiString; // @offset $A0
    Depth: Single; // @offset $A4
    Width: Single; // @offset $A8
    Owner: TXWaterFields; // @offset $AC
    procedure SetHeight(Value: Single); // @addr $73AAC8
    procedure SetOffsetY(Value: Single); // @addr $73AB50
    function GetOffsetY: Single; // @addr $73AB78
    procedure SetRectangle(X1, Y1, X2, Y2: Single); // @addr $73B57C
    function IsOnField(X, Y: Single): Boolean; // @addr $73B5E8
    function GetWaterManager: TXWaterManager; // @addr $73B6A8
    procedure SaveToBinStream(Stream: TStream); // @addr $73B6BC
    procedure LoadFromBinStream(Stream: TStream); // @addr $73B734
  end;
  TXWaterFields = class(TObject) // @size $10
  public
    Items: TPersistentObjectList; // @offset $04
    Scene: TOSWBaseSceneObject; // @offset $08
    WaterProvider: TXWaterManager; // @offset $0C
    constructor Create; // @addr $73B828
    destructor Destroy; // @addr $73B878
    procedure Reset; // @addr $73B8AC
    function GetWaterFieldCount: Integer; // @addr $73B8DC
    function AddWaterField: TXWaterField; // @addr $73B8E4
    procedure DeleteWaterField(Index: Integer); // @addr $73B970
    function GetIndexByName(const Value: AnsiString): Integer; // @addr $73B9A8
    function GetByName(const Name: AnsiString): TXWaterField; // @unbound
    function GetByIndex(Index: Integer): TXWaterField; // @addr $73B9F8
    procedure SaveToBinStream(Stream: TStream); // @addr $73BA20
    procedure LoadFromBinStream(Stream: TStream); // @addr $73BA74
  end;

const
  cWaterFieldCurrentMaxDist: Single = 10000;

implementation

uses XRenderPool, XBaseActor, XSpacePartition, XMisc, OSWXOpenGL, OSWOpenGL;


{ @routine $73AAC8 TXWaterField_SetHeight }
procedure TXWaterField.SetHeight(Value: Single);
begin
  if Value <> Depth then
  begin
    Depth := Value;
    if FSpatialData is TXSpaceChild then
      TXSpaceChild(FSpatialData).Update;
  end;
end;
{ @end $73AAC8 }

{ @routine $73AB0C TXWaterField_SetWidth }
procedure TXWaterField.SetWidth(Value: Single);
begin
  if Value <> Width then
  begin
    Width := Value;
    if FSpatialData is TXSpaceChild then
      TXSpaceChild(FSpatialData).Update;
  end;
end;
{ @end $73AB0C }

{ @routine $73AB50 TXWaterField_SetOffsetY }
procedure TXWaterField.SetOffsetY(Value: Single);
begin
  if Value <> FPosition.FCoords[1] then FPosition.SetCoordinate(1, Value);
end;
{ @end $73AB50 }

{ @routine $73AB78 TXWaterField_GetOffsetY }
function TXWaterField.GetOffsetY: Single;
begin
  Result := FPosition.FCoords[1];
end;
{ @end $73AB78 }

{ @routine $73AB88 TXWaterField_Create }
constructor TXWaterField.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Name := Format('WaterField%d', [GetIndex]);
  Width := 1;
  Depth := 1;
end;
{ @end $73AB88 }

{ @routine $73AC54 TXWaterField_Destroy }
destructor TXWaterField.Destroy;
begin
  if Assigned(Owner) then Owner.Items.Remove(Self);
  inherited Destroy;
end;
{ @end $73AC54 }

{ @routine $73AC90 TXWaterField_DoRender }
procedure TXWaterField.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  X, Z, H, Scale: Single;
  Vertex: TAffineVector;
  UV: TTexPoint;
  Provider: TXWaterManager;
  CustomCoords: Boolean;
begin
  Provider := GetWaterManager;
  if (not RCI.IgnoreMaterials) and Assigned(Provider) then
  begin
    H := AbsoluteY;
    Scale := Provider.GetCurrentWaterAlpha;
    if Provider.Shader.GetGLSLEnable then
    begin
      CustomCoords := Provider.Shader.CustomTexCoord;
      Scale := Provider.Shader.CustomTexCoordScale;
      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      if CustomCoords then
      begin
        UV := TexPointMake(X * Scale, Z * Scale);
        glTexCoord2fv(@UV);
      end;
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      if CustomCoords then
      begin
        UV := TexPointMake(X * Scale, Z * Scale);
        glTexCoord2fv(@UV);
      end;
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      if CustomCoords then
      begin
        UV := TexPointMake(X * Scale, Z * Scale);
        glTexCoord2fv(@UV);
      end;
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      if CustomCoords then
      begin
        UV := TexPointMake(X * Scale, Z * Scale);
        glTexCoord2fv(@UV);
      end;
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      if CustomCoords then
      begin
        UV := TexPointMake(X * Scale, Z * Scale);
        glTexCoord2fv(@UV);
      end;
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      if CustomCoords then
      begin
        UV := TexPointMake(X * Scale, Z * Scale);
        glTexCoord2fv(@UV);
      end;
      glVertex3fv(@Vertex);
    end
    else if GL_ARB_multitexture then
    begin
      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord2fvARB($84C0, @UV);
      glMultiTexCoord2fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord3fvARB($84C0, @UV);
      glMultiTexCoord3fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord2fvARB($84C0, @UV);
      glMultiTexCoord2fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord2fvARB($84C0, @UV);
      glMultiTexCoord2fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord3fvARB($84C0, @UV);
      glMultiTexCoord3fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord3fvARB($84C0, @UV);
      glMultiTexCoord3fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
    end
    else
    begin
      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glTexCoord2fv(@UV);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glTexCoord2fv(@UV);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glTexCoord2fv(@UV);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] - Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glTexCoord2fv(@UV);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] - Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glTexCoord2fv(@UV);
      glVertex3fv(@Vertex);

      X := FPosition.FCoords[0] + Width * 0.5;
      Z := FPosition.FCoords[2] + Depth * 0.5;
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glTexCoord2fv(@UV);
      glVertex3fv(@Vertex);
    end;
    Inc(vMeshesTriangleCount, 2);
    Inc(vMeshPoolRenderCount);
    Inc(vWaterQuadsRenderCount);
  end;
end;
{ @end $73AC90 }

{ @routine $73B520 TXWaterField_AxisAlignedBoundingBox }
function TXWaterField.AxisAlignedBoundingBox: TAABB;
begin
  SetAABB(Result, VectorMake(Width * 0.5, AbsoluteY, Depth * 0.5, 0));
end;
{ @end $73B520 }

{ @routine $73B57C TXWaterField_SetRectangle }
procedure TXWaterField.SetRectangle(X1, Y1, X2, Y2: Single);
begin
  Width := Abs(X1 - X2);
  Depth := Abs(Y1 - Y2);
  FPosition.SetCoordinate(0, (X1 + X2) * 0.5);
  FPosition.SetCoordinate(2, (Y1 + Y2) * 0.5);
end;
{ @end $73B57C }

{ @routine $73B5E8 TXWaterField_IsOnField }
function TXWaterField.IsOnField(X, Y: Single): Boolean;
begin
  Result := (FPosition.FCoords[0] - Width * 0.5 <= X) and
    (FPosition.FCoords[0] + Width * 0.5 >= X) and
    (FPosition.FCoords[2] - Depth * 0.5 <= Y) and
    (FPosition.FCoords[2] + Depth * 0.5 >= Y);
end;
{ @end $73B5E8 }

{ @routine $73B660 TXWaterField_AbsoluteY }
function TXWaterField.AbsoluteY: Single;
begin
  if GetWaterManager <> nil then Result := GetWaterManager.GetCurrentWaterOffset + GetOffsetY
  else Result := GetOffsetY;
end;
{ @end $73B660 }

{ @routine $73B6A8 TXWaterField_GetWaterManager }
function TXWaterField.GetWaterManager: TXWaterManager;
begin
  if Assigned(Owner) then Result := Owner.WaterProvider else Result := nil;
end;
{ @end $73B6A8 }

{ @routine $73B6BC TXWaterField_SaveToBinStream }
procedure TXWaterField.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, Name);
    Stream.Write(Depth, 4);
    Stream.Write(Width, 4);
    Stream.Write(FPosition.FCoords[1], 4);
    Stream.Write(FPosition.FCoords[0], 4);
    Stream.Write(FPosition.FCoords[2], 4);
  end;
end;
{ @end $73B6BC }

{ @routine $73B734 TXWaterField_LoadFromBinStream }
procedure TXWaterField.LoadFromBinStream(Stream: TStream);
var Value: Single;
begin
  if Assigned(Stream) then
  begin
    SetRectangle(0, 0, -1, -1);
    Name := LoadStrStream(Stream);
    Stream.Read(Depth, 4);
    Stream.Read(Width, 4);
    Stream.Read(Value, 4);
    SetOffsetY(Value);
    Stream.Read(Value, 4);
    FPosition.SetCoordinate(0, Value);
    Stream.Read(Value, 4);
    FPosition.SetCoordinate(2, Value);
  end;
end;
{ @end $73B734 }

{ @routine $73B828 TXWaterFields_Create }
constructor TXWaterFields.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
  Scene := nil;
  WaterProvider := nil;
end;
{ @end $73B828 }

{ @routine $73B878 TXWaterFields_Destroy }
destructor TXWaterFields.Destroy;
begin
  Reset;
  Items.Free;
  inherited Destroy;
end;
{ @end $73B878 }

{ @routine $73B8AC TXWaterFields_Reset }
procedure TXWaterFields.Reset;
var I: Integer;
begin
  for I := Items.Count - 1 downto 0 do TObject(Items[I]).Free;
  Items.Clear;
end;
{ @end $73B8AC }

{ @routine $73B8DC TXWaterFields_GetWaterFieldCount }
function TXWaterFields.GetWaterFieldCount: Integer;
begin
  Result := Items.Count;
end;
{ @end $73B8DC }

{ @routine $73B8E4 TXWaterFields_AddWaterField }
function TXWaterFields.AddWaterField: TXWaterField;
begin
  Result := nil;
  if Scene <> nil then
  begin
    Result := TXWaterField.Create(nil);
    Scene.AddChild(Result);
    if Result <> nil then
    begin
      Result.Owner := Self;
      TXSpaceChild(Result.FSpatialData).FNearRenderGroup :=
        TXSpacePartition(Scene).FNearPools.RequestPoolFor(WaterProvider, nil, 0,
          WaterProvider.GetCurrentMaxDist, TXSpacePartition(Scene).DoRenderWaterPool);
      TXSpaceChild(Result.FSpatialData).FNearRenderGroup.RenderData := 100;
      WaterProvider.ReflectionObject := TXSpaceChild(Result.FSpatialData).FNearRenderGroup;
      Items.Add(Result);
    end;
  end;
end;
{ @end $73B8E4 }

{ @routine $73B970 TXWaterFields_DeleteWaterField }
procedure TXWaterFields.DeleteWaterField(Index: Integer);
var Item: TXWaterField;
begin
  if (Index >= 0) and (Index < Items.Count) then
  begin
    Item := TXWaterField(Items[Index]);
    Items.Delete(Index);
    Item.Destroy;
  end;
end;
{ @end $73B970 }

{ @routine $73B9A8 TXWaterFields_GetIndexByName }
function TXWaterFields.GetIndexByName(const Value: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to GetWaterFieldCount - 1 do
    if SameText(GetByIndex(I).Name, Value) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $73B9A8 }

function TXWaterFields.GetByName(const Name: AnsiString): TXWaterField;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetWaterFieldCount - 1 do
    if SameText(GetByIndex(I).Name, Name) then
    begin
      Result := GetByIndex(I);
      Break;
    end;
end;

{ @routine $73B9F8 TXWaterFields_GetByIndex }
function TXWaterFields.GetByIndex(Index: Integer): TXWaterField;
begin
  if (Index >= 0) and (Index < GetWaterFieldCount) then
    Result := TXWaterField(Items[Index])
  else Result := nil;
end;
{ @end $73B9F8 }

{ @routine $73BA20 TXWaterFields_SaveToBinStream }
procedure TXWaterFields.SaveToBinStream(Stream: TStream);
var I, Count: Integer;
begin
  if Assigned(Stream) then
  begin
    Count := GetWaterFieldCount;
    Stream.Write(Count, 4);
    for I := 0 to Count - 1 do GetByIndex(I).SaveToBinStream(Stream);
  end;
end;
{ @end $73BA20 }

{ @routine $73BA74 TXWaterFields_LoadFromBinStream }
procedure TXWaterFields.LoadFromBinStream(Stream: TStream);
var I, Count: Integer;
begin
  if Assigned(Stream) then
  begin
    Reset;
    Stream.Read(Count, 4);
    for I := 0 to Count - 1 do AddWaterField.LoadFromBinStream(Stream);
  end;
end;
{ @end $73BA74 }

// @unit-initialization $73BAE4
// @unit-finalization $73BAB4
initialization
end.
