unit OSWMesh;

// Adapted from GLScene GLMesh.pas, revision 3483 (Mozilla Public License).

interface

uses Classes, OSWMisc, OSWScene, OSWGeometry, OSWState, OSWTexture;

type
  TVertexData = packed record // @size $30
    TexCoord: TTexPoint; // @offset $00
    Color: TVector; // @offset $08
    Normal: TAffineVector; // @offset $18
    Coord: TAffineVector; // @offset $24
  end;
  PVertexData = ^TVertexData;
  TVertexDataArray = array[0..33554431] of TVertexData;
  PVertexDataArray = ^TVertexDataArray;

  TVertexList = class(TOSWUpdateAbleObject) // @size $2C
  private
    FValues: PVertexDataArray; // @offset $18
    FCount: Integer; // @offset $1C
    FCapacity: Integer; // @offset $20
    FGrowth: Integer; // @offset $24
    FLockedOldValues: PVertexDataArray; // @offset $28
    procedure SetVertices(Index: Integer; const Value: TVertexData); // @unbound
    function GetVertices(Index: Integer): TVertexData; // @unbound
    procedure SetVertexCoord(Index: Integer; const Value: TAffineVector); // @unbound
    function GetVertexCoord(Index: Integer): TAffineVector; // @unbound
    procedure SetVertexNormal(Index: Integer; const Value: TAffineVector); // @unbound
    function GetVertexNormal(Index: Integer): TAffineVector; // @unbound
    procedure SetVertexTexCoord(Index: Integer; const Value: TTexPoint); // @unbound
    function GetVertexTexCoord(Index: Integer): TTexPoint; // @unbound
    procedure Grow; // @addr $4F2BF4
    function GetFirstColor: PSingle; // @addr $4F2C0C
    function GetFirstEntry: PSingle; // @addr $4F2C14
    function GetFirstNormal: PSingle; // @addr $4F2C18
    function GetFirstVertex: PSingle; // @addr $4F2C20
    function GetFirstTexPoint: PSingle; // @addr $4F2C28
    function GetLocked: Boolean; // @addr $4F2C2C
    procedure SetLocked(Value: Boolean); // @addr $4F2C34
  public
    constructor Create(AOwner: TPersistent); override; // @addr $4F2B70 @slot $0C
    destructor Destroy; override; // @addr $4F2BBC
    procedure EnterLockSection; // @addr $4F2CC0
    procedure LeaveLockSection; // @addr $4F2CF4
    procedure AddVertex(const Vertex, VertexNormal: TAffineVector;
      const VertexColor: TVector; const Coordinates: TTexPoint); overload; // @addr $4F2D18
    procedure Clear; // @addr $4F2D90
    procedure GetExtents(var Min, Max: TAffineVector); // @addr $4F2DAC
    procedure Assign(Source: TPersistent); override; // @addr $4F2E68 @slot $08
    function CreateInterpolatedCoords(Other: TVertexList; Factor: Single): TVertexList; // @unbound
    procedure SetCapacity(const Value: Integer); // @unbound
    procedure SetGrowth(const Value: Integer); // @unbound
    procedure AddVertex(const Value: TVertexData); overload; // @unbound @identity AddVertexData
    procedure AddVertex3(const A, B, C: TVertexData); // @unbound
    procedure AddVertex(const Vertex, Normal: TAffineVector; const Color: TVector); overload; // @unbound @identity AddVertexColored
    procedure AddVertex(const Vertex, Normal: TAffineVector); overload; // @unbound @identity AddVertexNormal
    procedure DuplicateVertex(Index: Integer); // @unbound
    function SumVertexCoords: TAffineVector; // @unbound
    procedure Translate(const V: TAffineVector); // @unbound
    procedure NormalizeNormals; // @unbound
    procedure DefineOpenGLArrays; // @unbound
    property Vertices[Index: Integer]: TVertexData read GetVertices write SetVertices; default;
    property VertexCoord[Index: Integer]: TAffineVector read GetVertexCoord write SetVertexCoord;
    property VertexNormal[Index: Integer]: TAffineVector read GetVertexNormal write SetVertexNormal;
    property VertexTexCoord[Index: Integer]: TTexPoint read GetVertexTexCoord write SetVertexTexCoord;
    property Capacity: Integer read FCapacity write SetCapacity;
    property Growth: Integer read FGrowth write SetGrowth;
    property Count: Integer read FCount;
    property FirstColor: PSingle read GetFirstColor;
    property FirstEntry: PSingle read GetFirstEntry;
    property FirstNormal: PSingle read GetFirstNormal;
    property FirstVertex: PSingle read GetFirstVertex;
    property FirstTexPoint: PSingle read GetFirstTexPoint;
    property Locked: Boolean read GetLocked write SetLocked;
  end;

  TOSWMesh = class(TOSWSceneObject) // @size $C0
  private
    FVertices: TVertexList; // @offset $A8
    procedure VerticesChanged(Sender: TObject); // @addr $4F2FD0
    procedure SetMode(Value: TMeshMode); // @addr $4F31C0
    procedure SetVertexMode(Value: TVertexMode); // @addr $4F31D8
  public
    FMode: TMeshMode; // @offset $AC
    FVertexMode: TVertexMode; // @offset $AD
  private
    FAxisAlignedDimensionsCache: TVector; // @offset $B0
  public
    constructor Create(AOwner: TComponent); override; // @addr $4F2EC4 @slot $2C
    destructor Destroy; override; // @addr $4F2FA0
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $4F2FDC @slot $90
    procedure Assign(Source: TPersistent); override; // @addr $4F31F0 @slot $08
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $4F3244 @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    procedure StructureChanged; override; // @addr $4F32FC @slot $A0
    procedure SetVertices(Value: TVertexList); // @unbound
    procedure CalcNormals(FrontFace: TFaceWinding); // @unbound
    property Vertices: TVertexList read FVertices write SetVertices;
  published
    property Mode: TMeshMode read FMode write SetMode;
    property VertexMode: TVertexMode read FVertexMode write SetVertexMode default vmVNCT;
  end;

implementation

uses Math, OSWXOpenGL, OSWOpenGL, OSWContext;

const
  MeshBoundsPositiveInfinity: Single = Infinity; // @addr $8F5BDC
  MeshBoundsNegativeInfinity: Single = NegInfinity; // @addr $8F5BE0
  GL_VERTEX_ARRAY_RANGE_NV = $851D;
  GL_FRONT_AND_BACK = $408;
  GL_AMBIENT_AND_DIFFUSE = $1602;

{ @routine $4F2B70 TVertexList_Create }
constructor TVertexList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FValues := nil;
  FCount := 0;
  FCapacity := 0;
  FGrowth := 256;
end;
{ @end $4F2B70 }

{ @routine $4F2BBC TVertexList_Destroy }
destructor TVertexList.Destroy;
begin
  Locked := False;
  FreeMem(FValues);
  inherited Destroy;
end;
{ @end $4F2BBC }

function TVertexList.CreateInterpolatedCoords(Other: TVertexList; Factor: Single): TVertexList;
var
  I: Integer;
begin
  Result := TVertexList.Create(nil);
  Result.SetCapacity(Count);
  Move(FValues^[0], Result.FValues^[0], Count * SizeOf(TVertexData));
  for I := 0 to Count - 1 do
    VectorLerp(FValues^[I].Coord, Other.FValues^[I].Coord, Factor, Result.FValues^[I].Coord);
end;

procedure TVertexList.SetCapacity(const Value: Integer);
begin
  FCapacity := Value;
  if FCapacity < FCount then FCapacity := FCount;
  ReallocMem(FValues, FCapacity * SizeOf(TVertexData));
end;

procedure TVertexList.SetGrowth(const Value: Integer);
begin
  if Value > 16 then FGrowth := Value else FGrowth := 16;
end;

{ @routine $4F2BF4 TVertexList_Grow }
procedure TVertexList.Grow;
begin
  FCapacity := FCapacity + FGrowth;
  ReallocMem(FValues, FCapacity * SizeOf(TVertexData));
end;
{ @end $4F2BF4 }

{ @routine $4F2C0C TVertexList_GetFirstColor }
function TVertexList.GetFirstColor: PSingle;
begin
  Result := @FValues^[0].Color;
end;
{ @end $4F2C0C }

{ @routine $4F2C14 TVertexList_GetFirstEntry }
function TVertexList.GetFirstEntry: PSingle;
begin
  Result := PSingle(FValues);
end;
{ @end $4F2C14 }

{ @routine $4F2C18 TVertexList_GetFirstNormal }
function TVertexList.GetFirstNormal: PSingle;
begin
  Result := @FValues^[0].Normal;
end;
{ @end $4F2C18 }

{ @routine $4F2C20 TVertexList_GetFirstVertex }
function TVertexList.GetFirstVertex: PSingle;
begin
  Result := @FValues^[0].Coord;
end;
{ @end $4F2C20 }

{ @routine $4F2C28 TVertexList_GetFirstTexPoint }
function TVertexList.GetFirstTexPoint: PSingle;
begin
  Result := @FValues^[0].TexCoord;
end;
{ @end $4F2C28 }

{ @routine $4F2C2C TVertexList_GetLocked }
function TVertexList.GetLocked: Boolean;
begin
  Result := Assigned(FLockedOldValues);
end;
{ @end $4F2C2C }

{ @routine $4F2C34 TVertexList_SetLocked }
procedure TVertexList.SetLocked(Value: Boolean);
var
  Size: Integer;
begin
  if Value <> Locked then
    if GL_NV_vertex_array_range and (CurrentOSWContext <> nil) then
    begin
      Size := FCount * SizeOf(TVertexData);
      if Value then
      begin
        FLockedOldValues := FValues;
        FValues := wglAllocateMemoryNV(Size, 0, 0, 0.5);
        if FValues = nil then
        begin
          FValues := FLockedOldValues;
          FLockedOldValues := nil;
        end
        else
          Move(FLockedOldValues^, FValues^, Size);
      end
      else
      begin
        wglFreeMemoryNV(FValues);
        FValues := FLockedOldValues;
        FLockedOldValues := nil;
      end;
    end;
end;
{ @end $4F2C34 }

{ @routine $4F2CC0 TVertexList_EnterLockSection }
procedure TVertexList.EnterLockSection;
begin
  if Locked then
  begin
    glVertexArrayRangeNV(FCount * SizeOf(TVertexData), FValues);
    glEnableClientState(GL_VERTEX_ARRAY_RANGE_NV);
  end;
end;
{ @end $4F2CC0 }

{ @routine $4F2CF4 TVertexList_LeaveLockSection }
procedure TVertexList.LeaveLockSection;
begin
  if Locked then
  begin
    glDisableClientState(GL_VERTEX_ARRAY_RANGE_NV);
    glFlushVertexArrayRangeNV();
  end;
end;
{ @end $4F2CF4 }

procedure TVertexList.SetVertices(Index: Integer; const Value: TVertexData);
begin
  FValues^[Index] := Value;
end;

function TVertexList.GetVertices(Index: Integer): TVertexData;
begin
  Result := FValues^[Index];
end;

procedure TVertexList.SetVertexCoord(Index: Integer; const Value: TAffineVector);
begin
  FValues^[Index].Coord := Value;
end;

function TVertexList.GetVertexCoord(Index: Integer): TAffineVector;
begin
  Result := FValues^[Index].Coord;
end;

procedure TVertexList.SetVertexNormal(Index: Integer; const Value: TAffineVector);
begin
  FValues^[Index].Normal := Value;
end;

function TVertexList.GetVertexNormal(Index: Integer): TAffineVector;
begin
  Result := FValues^[Index].Normal;
end;

procedure TVertexList.SetVertexTexCoord(Index: Integer; const Value: TTexPoint);
begin
  FValues^[Index].TexCoord := Value;
end;

function TVertexList.GetVertexTexCoord(Index: Integer): TTexPoint;
begin
  Result := FValues^[Index].TexCoord;
end;

procedure TVertexList.AddVertex(const Value: TVertexData); // @identity AddVertexData
begin
  if FCount = FCapacity then Grow;
  FValues^[FCount] := Value;
  Inc(FCount);
end;

procedure TVertexList.AddVertex3(const A, B, C: TVertexData);
begin
  if FCount + 2 >= FCapacity then Grow;
  FValues^[FCount] := A;
  FValues^[FCount + 1] := B;
  FValues^[FCount + 2] := C;
  Inc(FCount, 3);
end;

{ @routine $4F2D18 TVertexList_AddVertex }
procedure TVertexList.AddVertex(const Vertex, VertexNormal: TAffineVector;
  const VertexColor: TVector; const Coordinates: TTexPoint);
begin
  if FCount = FCapacity then Grow;
  with FValues^[FCount] do
  begin
    TexCoord := Coordinates;
    Color := VertexColor;
    Normal := VertexNormal;
    Coord := Vertex;
  end;
  Inc(FCount);
end;
{ @end $4F2D18 }

procedure TVertexList.AddVertex(const Vertex, Normal: TAffineVector; const Color: TVector); // @identity AddVertexColored
begin
  AddVertex(Vertex, Normal, Color, NullTexPoint);
end;

procedure TVertexList.AddVertex(const Vertex, Normal: TAffineVector); // @identity AddVertexNormal
begin
  AddVertex(Vertex, Normal, clrBlack, NullTexPoint);
end;

procedure TVertexList.DuplicateVertex(Index: Integer);
begin
  if FCount = FCapacity then Grow;
  FValues^[FCount] := FValues^[Index];
  Inc(FCount);
end;

{ @routine $4F2D90 TVertexList_Clear }
procedure TVertexList.Clear;
begin
  FreeMem(FValues);
  FCount := 0;
  FCapacity := 0;
  FValues := nil;
end;
{ @end $4F2D90 }

function TVertexList.SumVertexCoords: TAffineVector;
var
  I: Integer;
begin
  Result := NullVector;
  for I := 0 to Count - 1 do AddVector(Result, FValues^[I].Coord);
end;

{ @routine $4F2DAC TVertexList_GetExtents }
procedure TVertexList.GetExtents(var Min, Max: TAffineVector);
var
  I, Axis: Integer;
  Value: Single;
begin
  SetVector(Min, MeshBoundsPositiveInfinity, MeshBoundsPositiveInfinity,
    MeshBoundsPositiveInfinity);
  SetVector(Max, MeshBoundsNegativeInfinity, MeshBoundsNegativeInfinity,
    MeshBoundsNegativeInfinity);
  for I := 0 to FCount - 1 do
    with FValues^[I] do
      for Axis := 0 to 2 do
      begin
        Value := Coord[Axis];
        if Value < Min[Axis] then Min[Axis] := Value;
        if Value > Max[Axis] then Max[Axis] := Value;
      end;
end;
{ @end $4F2DAC }

procedure TVertexList.NormalizeNormals;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do NormalizeVector(FValues^[I].Coord);
end;

procedure TVertexList.Translate(const V: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do AddVector(FValues^[I].Coord, V);
end;

procedure TVertexList.DefineOpenGLArrays;
begin
  glEnableClientState($8074);
  glVertexPointer(3, $1406, SizeOf(TVertexData) - SizeOf(TAffineVector), FirstVertex);
  glEnableClientState($8075);
  glNormalPointer($1406, SizeOf(TVertexData) - SizeOf(TAffineVector), FirstNormal);
  xglEnableClientState($8078);
  xglTexCoordPointer(2, $1406, SizeOf(TVertexData) - SizeOf(TTexPoint), FirstTexPoint);
end;

{ @routine $4F2E68 TVertexList_Assign }
procedure TVertexList.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TVertexList) then
  begin
    FCount := TVertexList(Source).FCount;
    FCapacity := FCount;
    ReallocMem(FValues, FCount * SizeOf(TVertexData));
    Move(TVertexList(Source).FValues^, FValues^, FCount * SizeOf(TVertexData));
  end
  else
    inherited Assign(Source);
end;
{ @end $4F2E68 }

{ @routine $4F2EC4 TOSWMesh_Create }
constructor TOSWMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVertices := TVertexList.Create(Self);
  FVertices.AddVertex(XVector, ZVector, NullHmgVector, NullTexPoint);
  FVertices.AddVertex(YVector, ZVector, NullHmgVector, NullTexPoint);
  FVertices.AddVertex(ZVector, ZVector, NullHmgVector, NullTexPoint);
  FVertices.OnNotifyChange := VerticesChanged;
  FAxisAlignedDimensionsCache[0] := -1;
  FVertexMode := vmVNCT;
end;
{ @end $4F2EC4 }

{ @routine $4F2FA0 TOSWMesh_Destroy }
destructor TOSWMesh.Destroy;
begin
  FVertices.Free;
  inherited Destroy;
end;
{ @end $4F2FA0 }

{ @routine $4F2FD0 TOSWMesh_VerticesChanged }
procedure TOSWMesh.VerticesChanged(Sender: TObject);
begin
  StructureChanged;
end;
{ @end $4F2FD0 }

{ @routine $4F2FDC TOSWMesh_BuildList }
procedure TOSWMesh.BuildList(var RCI: TRenderContextInfo);
var
  VertexCount: Integer;
  ColorFace, ColorMode: Cardinal;
  ColorMaterial: Boolean;
begin
  inherited BuildList(RCI);
  if osDirectDraw in ObjectStyle then
    FVertices.EnterLockSection;
  case FVertexMode of
    vmV: glInterleavedArrays($2A21, SizeOf(TVertexData), FVertices.FirstVertex);
    vmVN: glInterleavedArrays($2A25, SizeOf(TVertexData), FVertices.FirstNormal);
    vmVNC: glInterleavedArrays($2A26, SizeOf(TVertexData), FVertices.FirstColor);
    vmVNCT, vmVNT: glInterleavedArrays($2A2C, 0, FVertices.FirstEntry);
    vmVT: glInterleavedArrays($2A27, 0, FVertices.FirstEntry);
  end;
  if FVertexMode in [vmVNC, vmVNCT] then
  begin
    ColorFace := RCI.States.ColorMaterialFace;
    ColorMode := RCI.States.ColorMaterialMode;
    ColorMaterial := stColorMaterial in RCI.States.EnabledStates;
    RCI.States.Enable(stColorMaterial);
    RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    RCI.States.ResetGLMaterialColors;
  end;
  VertexCount := FVertices.Count;
  case FMode of
    mmTriangleStrip: glDrawArrays(5, 0, VertexCount);
    mmTriangleFan: glDrawArrays(6, 0, VertexCount);
    mmTriangles: glDrawArrays(4, 0, VertexCount);
    mmQuadStrip: glDrawArrays(8, 0, VertexCount);
    mmQuads: glDrawArrays(7, 0, VertexCount);
    mmPolygon: glDrawArrays(9, 0, VertexCount);
  end;
  if FVertexMode in [vmVNC, vmVNCT] then
  begin
    RCI.States.SetGLState(stColorMaterial, ColorMaterial);
    RCI.States.SetGLColorMaterial(ColorFace, ColorMode);
    RCI.States.ResetGLMaterialColors;
  end;
  if osDirectDraw in ObjectStyle then
    FVertices.LeaveLockSection;
end;
{ @end $4F2FDC }

{ @routine $4F31C0 TOSWMesh_SetMode }
procedure TOSWMesh.SetMode(Value: TMeshMode);
begin
  if Value <> FMode then
  begin
    FMode := Value;
    StructureChanged;
  end;
end;
{ @end $4F31C0 }

procedure TOSWMesh.SetVertices(Value: TVertexList);
begin
  if Value <> FVertices then
  begin
    FVertices.Assign(Value);
    StructureChanged;
  end;
end;

{ @routine $4F31D8 TOSWMesh_SetVertexMode }
procedure TOSWMesh.SetVertexMode(Value: TVertexMode);
begin
  if Value <> FVertexMode then
  begin
    FVertexMode := Value;
    StructureChanged;
  end;
end;
{ @end $4F31D8 }

procedure TOSWMesh.CalcNormals(FrontFace: TFaceWinding);
var
   vn  : TAffineVector;
   i, j : Integer;
begin
   case FMode of
      mmTriangleStrip:
         with Vertices do for i:=0 to Count-3 do begin
            if (FrontFace=fwCounterClockWise) xor ((i and 1)=0) then
               vn:=CalcPlaneNormal(FValues^[i+0].coord, FValues^[i+1].coord, FValues^[i+2].coord)
            else vn:=CalcPlaneNormal(FValues^[i+2].coord, FValues^[i+1].coord, FValues^[i+0].coord);
            FValues^[i].Normal:=vn;
         end;
      mmTriangles:
         with Vertices do for i:=0 to ((Count-3) div 3) do begin
            j:=i*3;
            if FrontFace=fwCounterClockWise then
               vn:=CalcPlaneNormal(FValues^[j+0].coord, FValues^[j+1].coord, FValues^[j+2].coord)
            else vn:=CalcPlaneNormal(FValues^[j+2].coord, FValues^[j+1].coord, FValues^[j+0].coord);
            FValues^[j+0].normal:=vn;
            FValues^[j+1].normal:=vn;
            FValues^[j+2].normal:=vn;
         end;
      mmQuads:
         with Vertices do for I := 0 to ((Count-4) div 4) do begin
            j:=i*4;
            if FrontFace=fwCounterClockWise then
               vn:=CalcPlaneNormal(FValues^[j+0].coord, FValues^[j+1].coord, FValues^[j+2].coord)
            else vn:=CalcPlaneNormal(FValues^[j+2].coord, FValues^[j+1].coord, FValues^[j+0].coord);
            FValues^[j+0].normal:=vn;
            FValues^[j+1].normal:=vn;
            FValues^[j+2].normal:=vn;
            FValues^[j+3].normal:=vn;
         end;
      mmPolygon:
         with Vertices do if Count>2 then begin
            if FrontFace=fwCounterClockWise then
               vn:=CalcPlaneNormal(FValues^[0].coord, FValues^[1].coord, FValues^[2].coord)
            else vn:=CalcPlaneNormal(FValues^[2].coord, FValues^[1].coord, FValues^[0].coord);
            for i:=0 to Count-1 do
              FValues^[i].normal:=vn;
         end;
   end;
   // clear fpu exception flag
   {$IFNDEF CPUX86_64}
   asm fclex end;
   {$ENDIF}
   StructureChanged;
end;

{ @routine $4F31F0 TOSWMesh_Assign }
procedure TOSWMesh.Assign(Source: TPersistent);
begin
  if Source is TOSWMesh then
  begin
    FVertices.Assign(TOSWMesh(Source).FVertices);
    FMode := TOSWMesh(Source).FMode;
    FVertexMode := TOSWMesh(Source).FVertexMode;
  end
  else
    inherited Assign(Source);
end;
{ @end $4F31F0 }

{ @routine $4F3244 TOSWMesh_AxisAlignedDimensionsUnscaled }
function TOSWMesh.AxisAlignedDimensionsUnscaled: TVector;
var
  Min, Max: TAffineVector;
begin
  if FAxisAlignedDimensionsCache[0] < 0 then
  begin
    FVertices.GetExtents(Min, Max);
    FAxisAlignedDimensionsCache[0] := OSWGeometry.MaxFloat(Abs(Min[0]), Abs(Max[0]));
    FAxisAlignedDimensionsCache[1] := OSWGeometry.MaxFloat(Abs(Min[1]), Abs(Max[1]));
    FAxisAlignedDimensionsCache[2] := OSWGeometry.MaxFloat(Abs(Min[2]), Abs(Max[2]));
  end;
  SetVector(Result, FAxisAlignedDimensionsCache);
end;
{ @end $4F3244 }

{ @routine $4F32FC TOSWMesh_StructureChanged }
procedure TOSWMesh.StructureChanged;
begin
  FAxisAlignedDimensionsCache[0] := -1;
  inherited StructureChanged;
end;
{ @end $4F32FC }

// @unit-initialization $4F333C
// @unit-finalization $4F330C
initialization
end.
