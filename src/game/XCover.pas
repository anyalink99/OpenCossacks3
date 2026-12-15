unit XCover;

interface

uses Classes, OSWVectorLists, OSWVectorFileObjects, OSWGeometry, OSWContext, OSWState, OSWPersistentClasses, OSWSerializer, OSWTexture;

type
  TXCoverMeshLibrary = class;

  TXLODData = class(TObject) // @size $1C
  public
    procedure SetDMax(Value: Single); // @addr $574928
    procedure SetDMin(Value: Single); // @addr $57490C
  public
    DMin: Single; // @offset $04
    DMax: Single; // @offset $08
    DMinSquared: Single; // @offset $0C
    DMaxSquared: Single; // @offset $10
    MeshIndex: Integer; // @offset $14
    FileName: AnsiString; // @offset $18
  end;

  TXLODDataList = class(TObject) // @size $8
  public
    function IndexOf(Distance: Single): Integer; overload; // @unbound
    function Insert(Index: Integer): TXLODData; // @unbound
    function IndexOf(Item: TXLODDataList): Integer; overload; // @unbound
    function Remove(Item: TXLODData): Integer; // @unbound
    procedure Delete(Index: Integer); // @unbound
    function Get(Index: Integer): TXLODData; // @addr $574A14
    procedure Clear; // @addr $574A08
    function Count: Integer; // @addr $574A00
    function Add: TXLODData; // @addr $5749C0
    destructor Destroy; override; // @addr $574988
    constructor Create; // @addr $574944
  public
    Items: TPersistentObjectList; // @offset $04
  end;

  TXCoverMesh = class(TOSWBaseMesh) // @size $134
  public
    procedure DoRenderMesh(var RCI: TRenderContextInfo; const Position, Scale, Direction, Up: TVector); // @unbound
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure DoRenderMeshPoolWaved(const Position, Direction, Up: TVector; DistanceSquared: Single); overload; // @addr $57588C @identity DoRenderMeshPoolWavedFaded
    procedure DoRenderMeshPoolWaved(const Position, Direction, Up: TVector); overload; // @addr $5756B4
    procedure DoRenderMeshPool(const Position, Direction, Up: TVector; DistanceSquared: Single); overload; // @addr $575478 @identity DoRenderMeshPoolFaded
    procedure DoRenderMeshPool(const Position, Direction, Up: TVector); overload; // @addr $575308
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $574E0C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $574DB0
    function TriangleCount: Integer; // @addr $575B34
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $574D70
    procedure DestroyHandle; override; // @addr $574B7C
    function GetHandle(var RCI: TRenderContextInfo): Cardinal; override; // @addr $574A28
    function LODIndexByDistance2(DistanceSquared: Single): Integer; // @addr $5752B4
    destructor Destroy; override; // @addr $574D2C
    constructor Create(AOwner: TComponent); override; // @addr $574C24
    procedure SetFadeDMin(Value: Single); // @addr $574C00
    procedure SetDMax(Value: Single); // @addr $574BDC
  public
    OwnerLibrary: TXCoverMeshLibrary; // @offset $E0
    LODs: TXLODDataList; // @offset $E4
    Handles: TPersistentObjectList; // @offset $E8
    MeshIndex: Integer; // @offset $EC
    DMax: Single; // @offset $F0
    DMaxSquared: Single; // @offset $F4
    FadeScale: Boolean; // @offset $F8
    FadeDMin: Single; // @offset $FC
    FadeDMinSquared: Single; // @offset $100
    FadePower: Single; // @offset $104
    FadeMaxScaleX: Single; // @offset $108
    FadeMinScaleX: Single; // @offset $10C
    FadeMaxScaleY: Single; // @offset $110
    FadeMinScaleY: Single; // @offset $114
    FadeMaxScaleZ: Single; // @offset $118
    FadeMinScaleZ: Single; // @offset $11C
    WavingFreq: Single; // @offset $120
    WavingAmp: Single; // @offset $124
    Translate: TAffineVector; // @offset $128
  end;

  TXCoverMeshLibrary = class(TObject) // @size $14
  public
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    function Count: Integer; // @unbound
    function Insert(Index: Integer): TXCoverMesh; // @unbound
    function IndexOf(Item: TXCoverMesh): Integer; // @unbound
    function Remove(Item: TXCoverMesh): Integer; // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $575C4C
    function Get(Index: Integer): TXCoverMesh; // @addr $575C38
    procedure Clear; // @addr $575C2C
    function Add: TXCoverMesh; // @addr $575C00
    destructor Destroy; override; // @addr $575BC8
    constructor Create; // @addr $575B74
  public
    Items: TPersistentObjectList; // @offset $04
    ElapsedTime: Single; // @offset $08
    ObjectsRendered: Integer; // @offset $0C
    TrianglesRendered: Integer; // @offset $10
  end;

  TXCoverObj = class(TObject) // @size $38
  public
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $575D94
    destructor Destroy; override; // @addr $575D54
    constructor Create; // @addr $575CB8
  public
    MeshIndices: TIntegerList; // @offset $04
    MeshFreqs: TSingleList; // @offset $08
    MaterialIndices: TIntegerList; // @offset $0C
    MaxFreq: Single; // @offset $10
    AverageFreq: Single; // @offset $14
    MinFreq: Single; // @offset $18
    LerpPower: Single; // @offset $1C
    Depth: Single; // @offset $20
    AverageDist: Single; // @offset $24
    Rand: Single; // @offset $28
    Season: Integer; // @offset $2C
    NumCells: Integer; // @offset $30
    TotalFreq: Single; // @offset $34
  end;

  TXCoverObjLibrary = class(TObject) // @size $8
  public
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    function Insert(Index: Integer): TXCoverObj; // @unbound
    function IndexOf(Item: TXCoverObj): Integer; // @unbound
    function Remove(Item: TXCoverObj): Integer; // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $576144
    function Get(Index: Integer): TXCoverObj; // @addr $576130
    procedure Clear; // @addr $576124
    function Count: Integer; // @addr $57611C
    function Add: TXCoverObj; // @addr $5760F8
    destructor Destroy; override; // @addr $5760C0
    constructor Create; // @addr $57607C
  public
    Items: TPersistentObjectList; // @offset $04
  end;

  TXCoverLibrary = class(TObject) // @size $8
  public
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    function Insert(Index: Integer): TXCoverObjLibrary; // @unbound
    function IndexOf(Item: TXCoverObjLibrary): Integer; // @unbound
    function Remove(Item: TXCoverObjLibrary): Integer; // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $576278
    function Get(Index: Integer): TXCoverObjLibrary; // @addr $576264
    procedure Clear; // @addr $576258
    function Count: Integer; // @addr $576250
    function Add: TXCoverObjLibrary; // @addr $57622C
    destructor Destroy; override; // @addr $5761F4
    constructor Create; // @addr $5761B0
  public
    Items: TPersistentObjectList; // @offset $04
  end;

  TXCoverManager = class(TObject) // @size $AC
  public
    function IsMeshPooled: Boolean; // @unbound
    procedure SaveToTextFile(const FileName: AnsiString); // @unbound
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure EndMeshPoolRender(var RCI: TRenderContextInfo); // @addr $5764F0
    procedure BeginMeshPoolRender(var RCI: TRenderContextInfo); // @addr $5762E4
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $5766F8
    procedure LoadFromTextFile(const FileName: AnsiString); // @addr $5766A0
    destructor Destroy; override; // @addr $576660
    constructor Create; // @addr $5765D4
    procedure SetDepthMax(Value: Single); // @addr $5765B8
  public
    Materials: TOSWMaterialLibrary; // @offset $04
    FMatLibFile: AnsiString; // @offset $08
    FDepthMax: Single; // @offset $0C
    DepthMaxSquared: Single; // @offset $10
    Covers: TXCoverLibrary; // @offset $14
    Meshes: TXCoverMeshLibrary; // @offset $18
    ActiveMaterial: TOSWLibMaterial; // @offset $1C
    FrontAmbient: TVector; // @offset $20
    FrontDiffuse: TVector; // @offset $30
    FrontEmission: TVector; // @offset $40
    FrontSpecular: TVector; // @offset $50
    BackAmbient: TVector; // @offset $60
    BackDiffuse: TVector; // @offset $70
    BackEmission: TVector; // @offset $80
    BackSpecular: TVector; // @offset $90
    FTwoSideLightLerp: Boolean; // @offset $A0
    TwoSideLightBlend: Single; // @offset $A4
    FAdvanceMode: Boolean; // @offset $A8
  published
    property MatLib: TOSWMaterialLibrary read Materials;
    property MatLibFile: AnsiString read FMatLibFile write FMatLibFile;
    property DepthMax: Single read FDepthMax write SetDepthMax;
    property DepthMax2: Single read DepthMaxSquared;
    property CoverLibrary: TXCoverLibrary read Covers;
    property CoverMeshLibrary: TXCoverMeshLibrary read Meshes;
    property TwoSideLightLerp: Boolean read FTwoSideLightLerp write FTwoSideLightLerp;
    property BackLightLerpFactor: Single read TwoSideLightBlend write TwoSideLightBlend;
    property AdvanceMode: Boolean read FAdvanceMode write FAdvanceMode;
  end;


implementation
uses OSWScene, OSWOpenGL, XConst, OSWXOpenGL, OSWApplicationFileIO;

{ @routine $57490C TXLODData_SetDMin }
procedure TXLODData.SetDMin(Value: Single);
begin
  DMin := Value;
  DMinSquared := Sqr(DMin);
end;
{ @end $57490C }

{ @routine $574928 TXLODData_SetDMax }
procedure TXLODData.SetDMax(Value: Single);
begin
  DMax := Value;
  DMaxSquared := Sqr(DMax);
end;
{ @end $574928 }

{ @routine $574944 TXLODDataList_Create }
constructor TXLODDataList.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
end;
{ @end $574944 }

{ @routine $574988 TXLODDataList_Destroy }
destructor TXLODDataList.Destroy;
begin
  Clear;
  Items.Destroy;
  inherited Destroy;
end;
{ @end $574988 }

{ @routine $5749C0 TXLODDataList_Add }
function TXLODDataList.Add: TXLODData;
begin
  Result := TXLODData.Create;
  Result.SetDMin(0);
  Result.SetDMax(0);
  Result.MeshIndex := 0;
  Result.FileName := '';
  Items.Add(Result);
end;
{ @end $5749C0 }

procedure TXLODDataList.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

function TXLODDataList.Insert(Index: Integer): TXLODData;
begin
  Result := TXLODData.Create;
  Result.SetDMin(0);
  Result.SetDMax(0);
  Result.MeshIndex := 0;
  Result.FileName := '';
  Items.Insert(Index, Result);
end;

function TXLODDataList.Remove(Item: TXLODData): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

{ @routine $574A00 TXLODDataList_Count }
function TXLODDataList.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $574A00 }

{ @routine $574A08 TXLODDataList_Clear }
procedure TXLODDataList.Clear;
begin
  Items.Clean;
end;
{ @end $574A08 }

function TXLODDataList.IndexOf(Item: TXLODDataList): Integer;
begin
  Result := Items.IndexOf(Item);
end;

function TXLODDataList.IndexOf(Distance: Single): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Items.Count - 1 do
    with Get(I) do
      if (DMin <= Distance) and (DMax >= Distance) then
      begin
        Result := I;
        Break;
      end;
end;

{ @routine $574A14 TXLODDataList_Get }
function TXLODDataList.Get(Index: Integer): TXLODData;
begin
  Result := TXLODData(Items[Index]);
end;
{ @end $574A14 }

{ @routine $574A28 TXCoverMesh_GetHandle }
function TXCoverMesh.GetHandle(var RCI: TRenderContextInfo): Cardinal;
begin
  if not Assigned(Handles) then Handles := TPersistentObjectList.Create;
  if Handles.Count < GetMeshObjects.Count then Handles.Count := GetMeshObjects.Count;
  if not Assigned(Handles[MeshIndex]) then Handles[MeshIndex] := TOSWListHandle.Create;
  if TOSWListHandle(Handles[MeshIndex]).Handle = 0 then
  begin
    TOSWListHandle(Handles[MeshIndex]).AllocateHandle;
    glNewList(TOSWListHandle(Handles[MeshIndex]).Handle, $1300);
    try
      BuildList(RCI);
    finally
      glEndList;
    end;
  end;
  Result := TOSWListHandle(Handles[MeshIndex]).Handle;
end;
{ @end $574A28 }

{ @routine $574B7C TXCoverMesh_DestroyHandle }
procedure TXCoverMesh.DestroyHandle;
var
  I: Integer;
begin
  if Assigned(Handles) then
    for I := 0 to Handles.Count - 1 do
      if Assigned(Handles[I]) then
      begin
        TOSWListHandle(Handles[I]).Destroy;
        Handles[I] := nil;
      end;
  inherited DestroyHandle;
end;
{ @end $574B7C }

{ @routine $574BDC TXCoverMesh_SetDMax }
procedure TXCoverMesh.SetDMax(Value: Single);
begin
  DMax := Value;
  DMaxSquared := Sqr(DMax);
end;
{ @end $574BDC }

{ @routine $574C00 TXCoverMesh_SetFadeDMin }
procedure TXCoverMesh.SetFadeDMin(Value: Single);
begin
  FadeDMin := Value;
  FadeDMinSquared := Sqr(FadeDMin);
end;
{ @end $574C00 }

{ @routine $574C24 TXCoverMesh_Create }
constructor TXCoverMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];
  SetVisible(False);
  Handles := nil;
  MeshIndex := 0;
  LODs := TXLODDataList.Create;
  DMax := 0;
  DMaxSquared := 0;
  FadeScale := False;
  FadeDMin := 0;
  FadeDMinSquared := 0;
  FadePower := 2;
  FadeMaxScaleX := 1.3;
  FadeMinScaleX := 0;
  FadeMaxScaleY := 1.3;
  FadeMinScaleY := 0;
  FadeMaxScaleZ := 2;
  FadeMinScaleZ := 0;
  WavingFreq := 0;
  WavingAmp := 0;
  Translate := NullVector;
end;
{ @end $574C24 }

{ @routine $574D2C TXCoverMesh_Destroy }
destructor TXCoverMesh.Destroy;
begin
  LODs.Free;
  DestroyHandle;
  Handles.Free;
  inherited Destroy;
end;
{ @end $574D2C }

{ @routine $574D70 TXCoverMesh_BuildList }
procedure TXCoverMesh.BuildList(var RCI: TRenderContextInfo);
begin
  if (MeshIndex >= 0) and (MeshIndex < GetMeshObjects.Count) then
    GetMeshObjects.GetMeshObject(MeshIndex).BuildList(RCI);
end;
{ @end $574D70 }

{ @routine $574DB0 TXCoverMesh_DoRender }
procedure TXCoverMesh.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if RenderSelf then
  begin
    case NormalsOrientation of
      mnoDefault: ;
      mnoInvert: RCI.States.InvertGLFrontFace;
    end;
    glCallList(GetHandle(RCI));
    if NormalsOrientation <> mnoDefault then RCI.States.InvertGLFrontFace;
    with OwnerLibrary do
    begin
      Inc(ObjectsRendered);
      TrianglesRendered := TrianglesRendered + TriangleCount;
    end;
  end;
end;
{ @end $574DB0 }

{ @routine $574E0C TXCoverMesh_FromParserStruct }
procedure TXCoverMesh.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Files, Child: TOSWParserStruct;
  Item: TXLODData;
  FileName: AnsiString;
begin
  LODs.Clear;
  GetMeshObjects.Clear;
  DestroyHandle;
  FScale.AsAffineVector := Node.ReadAsAffineVector('Scale', XYZVector, 3);
  FDirection.AsVector := Node.ReadAsVector('Direction', XHmgVector, 4);
  FUp.AsVector := Node.ReadAsVector('Up', YHmgVector, 4);
  SetDMax(Node.ReadAsSingle('DMax', 0) * vConstLODFactor);
  Files := Node.GetChild('Files');
  if Assigned(Files) then
    for I := 0 to Files.GetCount - 1 do
    begin
      Child := Files.GetChildByIndex(I);
      Item := LODs.Add;
      Item.SetDMin(Child.ReadAsSingle('DMin', 0) * vConstLODFactor);
      Item.SetDMax(Child.ReadAsSingle('DMax', 0) * vConstLODFactor);
      Item.MeshIndex := LODs.Count - 1;
      FileName := Child.ReadAsString('file', '');
      Item.FileName := FileName;
      if FileStreamExists(FileName) then AddDataFromFile(FileName);
    end;
  FadeScale := Node.ReadAsBoolean('FadeScale', False);
  SetFadeDMin(Node.ReadAsSingle('FadeDMin', 0));
  FadePower := Node.ReadAsSingle('FadePower', 2);
  FadeMaxScaleX := Node.ReadAsSingle('FadeMaxScaleX', 1.3);
  FadeMinScaleX := Node.ReadAsSingle('FadeMinScaleX', 0);
  FadeMaxScaleY := Node.ReadAsSingle('FadeMaxScaleY', 1.3);
  FadeMinScaleY := Node.ReadAsSingle('FadeMinScaleY', 0);
  FadeMaxScaleZ := Node.ReadAsSingle('FadeMaxScaleZ', 2);
  FadeMinScaleZ := Node.ReadAsSingle('FadeMinScaleZ', 0);
  WavingFreq := Node.ReadAsSingle('WavingFreq', 0);
  WavingAmp := Node.ReadAsSingle('WavingAmp', 0);
  Translate := Node.ReadAsAffineVector('Translate', NullVector, 3);
  if not VectorEquals(Translate, NullVector) then MeshObjects.Translate(Translate);
end;
{ @end $574E0C }

procedure TXCoverMesh.ToParserStruct(Node: TOSWParserStruct);
var
  Files, Child: TOSWParserStruct;
  I: Integer;
begin
  Node.WriteAsAffineVector('Scale', FScale.AsAffineVector, 3);
  Node.WriteAsVector('Direction', FDirection.AsVector, 4);
  Node.WriteAsVector('Up', FUp.AsVector, 4);
  Node.WriteAsSingle('DMax', DMax);
  Files := Node.AddChild('files');
  for I := 0 to LODs.Count - 1 do
  begin
    Child := Files.AddChild('*');
    Child.WriteAsSingle('DMin', LODs.Get(I).DMin);
    Child.WriteAsSingle('DMax', LODs.Get(I).DMax);
    Child.WriteAsString('file', LODs.Get(I).FileName);
  end;
  Node.WriteAsBoolean('FadeScale', FadeScale);
  Node.WriteAsSingle('FadeDMin', FadeDMin);
  Node.WriteAsSingle('FadePower', FadePower);
  Node.WriteAsSingle('FadeMaxScaleX', FadeMaxScaleX);
  Node.WriteAsSingle('FadeMinScaleX', FadeMinScaleX);
  Node.WriteAsSingle('FadeMaxScaleY', FadeMaxScaleY);
  Node.WriteAsSingle('FadeMinScaleY', FadeMinScaleY);
  Node.WriteAsSingle('FadeMaxScaleZ', FadeMaxScaleZ);
  Node.WriteAsSingle('FadeMinScaleZ', FadeMinScaleZ);
  Node.WriteAsSingle('WavingFreq', WavingFreq);
  Node.WriteAsSingle('WavingAmp', WavingAmp);
  Node.WriteAsAffineVector('Translate', Translate, 3);
end;

{ @routine $5752B4 TXCoverMesh_LODIndexByDistance2 }
function TXCoverMesh.LODIndexByDistance2(DistanceSquared: Single): Integer;
var
  I: Integer;
begin
  Result := LODs.Count - 1;
  for I := LODs.Count - 1 downto 0 do
    if DistanceSquared >= LODs.Get(I).DMinSquared then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $5752B4 }

procedure TXCoverMesh.DoRenderMesh(var RCI: TRenderContextInfo; const Position, Scale, Direction, Up: TVector);
var
  Matrix: TMatrix;
begin
  VectorScale(VectorCrossProduct(Up, Direction), Scale[0], Matrix[0]);
  VectorScale(Up, Scale[1], Matrix[1]);
  VectorScale(Direction, Scale[2], Matrix[2]);
  SetVector(Matrix[3], Position);
  glPushMatrix;
  glMultMatrixf(@Matrix);
  glCallList(GetHandle(RCI));
  glPopMatrix;
  with OwnerLibrary do
  begin
    Inc(ObjectsRendered);
    TrianglesRendered := TrianglesRendered + TriangleCount;
  end;
end;

{ @routine $575308 TXCoverMesh_DoRenderMeshPool }
procedure TXCoverMesh.DoRenderMeshPool(const Position, Direction, Up: TVector);
var
  I, Index: Integer;
  Mesh: TMeshObject;
  Faces: TFGIndexTexCoordList;
  Vertices, Normals, TexCoords: PAffineVectorArray;
  Indices: PListIntegers;
  Normal, Vertex: TAffineVector;
  Matrix, NormalMatrix: TMatrix;
  Scale: TVector;
begin
  Scale := FScale.AsVector;
  VectorScale(VectorCrossProduct(Up, Direction), Scale[0], Matrix[0]);
  VectorScale(Up, Scale[1], Matrix[1]);
  VectorScale(Direction, Scale[2], Matrix[2]);
  SetVector(Matrix[3], Position);
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Mesh := GetMeshObjects.GetMeshObject(MeshIndex);
  Vertices := Mesh.Vertices.Data;
  Normals := Mesh.Normals.Data;
  Faces := TFGIndexTexCoordList(Mesh.FaceGroups.GetFaceGroup(0));
  TexCoords := Faces.TexCoords.Data;
  Indices := Faces.VertexIndices.Data;
  for I := 0 to Faces.VertexIndices.Count - 1 do
  begin
    xglTexCoord2fv(@TexCoords^[I]);
    Index := Indices^[I];
    NormTransform(Normal, Normals^[Index], NormalMatrix);
    VectorTransform(Vertex, Vertices^[Index], Matrix);
    glNormal3fv(@Normal);
    glVertex3fv(@Vertex);
  end;
  with OwnerLibrary do
  begin
    Inc(ObjectsRendered);
    TrianglesRendered := TrianglesRendered + Mesh.TriangleCount;
  end;
end;
{ @end $575308 }

{ @routine $575478 TXCoverMesh_DoRenderMeshPoolFaded }
procedure TXCoverMesh.DoRenderMeshPool(const Position, Direction, Up: TVector; DistanceSquared: Single); // @identity DoRenderMeshPoolFaded
var
  I, Index: Integer;
  Mesh: TMeshObject;
  Faces: TFGIndexTexCoordList;
  Vertices, Normals, TexCoords: PAffineVectorArray;
  Indices: PListIntegers;
  Normal, Vertex: TAffineVector;
  Matrix, NormalMatrix: TMatrix;
  Scale: TVector;
  Blend: Single;
begin
  Scale := FScale.AsVector;
  if FadeScale then
  begin
    if DistanceSquared > DMaxSquared then DistanceSquared := DMaxSquared;
    if DistanceSquared < FadeDMinSquared then DistanceSquared := FadeDMinSquared;
    Blend := OSWGeometry.Power((DistanceSquared - FadeDMinSquared) / (DMaxSquared - FadeDMinSquared), FadePower);
    Scale[0] := Scale[0] * OSWGeometry.Lerp(FadeMaxScaleX, FadeMinScaleX, Blend);
    Scale[1] := Scale[1] * OSWGeometry.Lerp(FadeMaxScaleY, FadeMinScaleY, Blend);
    Scale[2] := Scale[2] * OSWGeometry.Lerp(FadeMaxScaleZ, FadeMinScaleZ, Blend);
  end;
  VectorScale(VectorCrossProduct(Up, Direction), Scale[0], Matrix[0]);
  VectorScale(Up, Scale[1], Matrix[1]);
  VectorScale(Direction, Scale[2], Matrix[2]);
  SetVector(Matrix[3], Position);
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Mesh := GetMeshObjects.GetMeshObject(MeshIndex);
  Vertices := Mesh.Vertices.Data;
  Normals := Mesh.Normals.Data;
  Faces := TFGIndexTexCoordList(Mesh.FaceGroups.GetFaceGroup(0));
  TexCoords := Faces.TexCoords.Data;
  Indices := Faces.VertexIndices.Data;
  for I := 0 to Faces.VertexIndices.Count - 1 do
  begin
    xglTexCoord2fv(@TexCoords^[I]);
    Index := Indices^[I];
    NormTransform(Normal, Normals^[Index], NormalMatrix);
    VectorTransform(Vertex, Vertices^[Index], Matrix);
    glNormal3fv(@Normal);
    glVertex3fv(@Vertex);
  end;
  with OwnerLibrary do
  begin
    ObjectsRendered := ObjectsRendered + 1;
    TrianglesRendered := TrianglesRendered + Mesh.TriangleCount;
  end;
end;
{ @end $575478 }

{ @routine $5756B4 TXCoverMesh_DoRenderMeshPoolWaved }
procedure TXCoverMesh.DoRenderMeshPoolWaved(const Position, Direction, Up: TVector);
var
  I, Index, ObjectIndex: Integer;
  Mesh: TMeshObject;
  Faces: TFGIndexTexCoordList;
  Vertices, Normals, TexCoords: PAffineVectorArray;
  Indices: PListIntegers;
  Normal, Vertex: TAffineVector;
  Matrix, NormalMatrix: TMatrix;
  Scale: TVector;
  Phase: Single;
begin
  Phase := OwnerLibrary.ElapsedTime * 2 * Pi;
  Scale := FScale.AsVector;
  VectorScale(VectorCrossProduct(Up, Direction), Scale[0], Matrix[0]);
  VectorScale(Up, Scale[1], Matrix[1]);
  VectorScale(Direction, Scale[2], Matrix[2]);
  SetVector(Matrix[3], Position);
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Mesh := GetMeshObjects.GetMeshObject(MeshIndex);
  with OwnerLibrary do
  begin
    ObjectIndex := ObjectsRendered;
    ObjectsRendered := ObjectsRendered + 1;
    TrianglesRendered := TrianglesRendered + Mesh.TriangleCount;
  end;
  Vertices := Mesh.Vertices.Data;
  Normals := Mesh.Normals.Data;
  Faces := TFGIndexTexCoordList(Mesh.FaceGroups.GetFaceGroup(0));
  TexCoords := Faces.TexCoords.Data;
  Indices := Faces.VertexIndices.Data;
  for I := 0 to Faces.VertexIndices.Count - 1 do
  begin
    xglTexCoord2fv(@TexCoords^[I]);
    Index := Indices^[I];
    glMultiTexCoord4fARB($84C1, WavingAmp, WavingFreq, Phase, Index + ObjectIndex);
    NormTransform(Normal, Normals^[Index], NormalMatrix);
    VectorTransform(Vertex, Vertices^[Index], Matrix);
    glNormal3fv(@Normal);
    glVertex3fv(@Vertex);
  end;
end;
{ @end $5756B4 }

{ @routine $57588C TXCoverMesh_DoRenderMeshPoolWavedFaded }
procedure TXCoverMesh.DoRenderMeshPoolWaved(const Position, Direction, Up: TVector; DistanceSquared: Single); // @identity DoRenderMeshPoolWavedFaded
var
  I, Index, ObjectIndex: Integer;
  Mesh: TMeshObject;
  Faces: TFGIndexTexCoordList;
  Vertices, Normals, TexCoords: PAffineVectorArray;
  Indices: PListIntegers;
  Normal, Vertex: TAffineVector;
  NormalMatrix, Matrix: TMatrix;
  Scale: TVector;
  Blend, Phase: Single;
begin
  Phase := OwnerLibrary.ElapsedTime * 2 * Pi;
  Scale := FScale.AsVector;
  if FadeScale then
  begin
    if DistanceSquared > DMaxSquared then DistanceSquared := DMaxSquared;
    if DistanceSquared < FadeDMinSquared then DistanceSquared := FadeDMinSquared;
    Blend := OSWGeometry.Power((DistanceSquared - FadeDMinSquared) / (DMaxSquared - FadeDMinSquared), FadePower);
    Scale[0] := Scale[0] * OSWGeometry.Lerp(FadeMaxScaleX, FadeMinScaleX, Blend);
    Scale[1] := Scale[1] * OSWGeometry.Lerp(FadeMaxScaleY, FadeMinScaleY, Blend);
    Scale[2] := Scale[2] * OSWGeometry.Lerp(FadeMaxScaleZ, FadeMinScaleZ, Blend);
  end;
  VectorScale(VectorCrossProduct(Up, Direction), Scale[0], Matrix[0]);
  VectorScale(Up, Scale[1], Matrix[1]);
  VectorScale(Direction, Scale[2], Matrix[2]);
  SetVector(Matrix[3], Position);
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Mesh := GetMeshObjects.GetMeshObject(MeshIndex);
  with OwnerLibrary do
  begin
    ObjectIndex := ObjectsRendered;
    ObjectsRendered := ObjectsRendered + 1;
    TrianglesRendered := TrianglesRendered + Mesh.TriangleCount;
  end;
  Vertices := Mesh.Vertices.Data;
  Normals := Mesh.Normals.Data;
  Faces := TFGIndexTexCoordList(Mesh.FaceGroups.GetFaceGroup(0));
  TexCoords := Faces.TexCoords.Data;
  Indices := Faces.VertexIndices.Data;
  for I := 0 to Faces.VertexIndices.Count - 1 do
  begin
    xglTexCoord2fv(@TexCoords^[I]);
    Index := Indices^[I];
    glMultiTexCoord4fARB($84C1, WavingAmp, WavingFreq, Phase, Index + ObjectIndex);
    NormTransform(Normal, Normals^[Index], NormalMatrix);
    VectorTransform(Vertex, Vertices^[Index], Matrix);
    glNormal3fv(@Normal);
    glVertex3fv(@Vertex);
  end;
end;
{ @end $57588C }

{ @routine $575B34 TXCoverMesh_TriangleCount }
function TXCoverMesh.TriangleCount: Integer;
begin
  if (MeshIndex >= 0) and (MeshIndex < GetMeshObjects.Count) then
    Result := GetMeshObjects.GetMeshObject(MeshIndex).TriangleCount
  else Result := 0;
end;
{ @end $575B34 }

{ @routine $575B74 TXCoverMeshLibrary_Create }
constructor TXCoverMeshLibrary.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
  ElapsedTime := 0;
  ObjectsRendered := 0;
  TrianglesRendered := 0;
end;
{ @end $575B74 }

{ @routine $575BC8 TXCoverMeshLibrary_Destroy }
destructor TXCoverMeshLibrary.Destroy;
begin
  Clear;
  Items.Destroy;
  inherited Destroy;
end;
{ @end $575BC8 }

{ @routine $575C00 TXCoverMeshLibrary_Add }
function TXCoverMeshLibrary.Add: TXCoverMesh;
begin
  Result := TXCoverMesh.Create(nil);
  Items.Add(Result);
  Result.OwnerLibrary := Self;
end;
{ @end $575C00 }

procedure TXCoverMeshLibrary.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

function TXCoverMeshLibrary.Insert(Index: Integer): TXCoverMesh;
begin
  Result := TXCoverMesh.Create(nil);
  Items.Insert(Index, Result);
end;

function TXCoverMeshLibrary.Remove(Item: TXCoverMesh): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

function TXCoverMeshLibrary.Count: Integer;
begin
  Result := Items.Count;
end;

{ @routine $575C2C TXCoverMeshLibrary_Clear }
procedure TXCoverMeshLibrary.Clear;
begin
  Items.Clean;
end;
{ @end $575C2C }

function TXCoverMeshLibrary.IndexOf(Item: TXCoverMesh): Integer;
begin
  Result := Items.IndexOf(Item);
end;

{ @routine $575C38 TXCoverMeshLibrary_Get }
function TXCoverMeshLibrary.Get(Index: Integer): TXCoverMesh;
begin
  Result := TXCoverMesh(Items[Index]);
end;
{ @end $575C38 }

{ @routine $575C4C TXCoverMeshLibrary_FromParserStruct }
procedure TXCoverMeshLibrary.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Rows, Child: TOSWParserStruct;
  Item: TXCoverMesh;
begin
  Clear;
  Rows := Node.GetChild('meshes');
  if Assigned(Rows) then
    for I := 0 to Rows.GetCount - 1 do
    begin
      Child := Rows.GetChildByIndex(I);
      Item := Add;
      Item.FromParserStruct(Child);
    end;
end;
{ @end $575C4C }

procedure TXCoverMeshLibrary.ToParserStruct(Node: TOSWParserStruct);
var
  Rows, Child: TOSWParserStruct;
  I: Integer;
begin
  Rows := Node.AddChild('meshes');
  for I := 0 to Count - 1 do
  begin
    Child := Rows.AddChild('*');
    Get(I).ToParserStruct(Child);
  end;
end;

{ @routine $575CB8 TXCoverObj_Create }
constructor TXCoverObj.Create;
begin
  inherited Create;
  MeshIndices := TIntegerList.Create;
  MeshFreqs := TSingleList.Create;
  MaterialIndices := TIntegerList.Create;
  MaxFreq := 0;
  AverageFreq := 0;
  MinFreq := 0;
  LerpPower := 1;
  Depth := 0;
  AverageDist := 0;
  Rand := 1;
  Season := 0;
  NumCells := 1;
  TotalFreq := 1;
end;
{ @end $575CB8 }

{ @routine $575D54 TXCoverObj_Destroy }
destructor TXCoverObj.Destroy;
begin
  MeshIndices.Free;
  MeshFreqs.Free;
  MaterialIndices.Free;
  inherited Destroy;
end;
{ @end $575D54 }

{ @routine $575D94 TXCoverObj_FromParserStruct }
procedure TXCoverObj.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Meshes, Freqs, Mats, Child: TOSWParserStruct;
begin
  MeshIndices.Clear;
  MeshFreqs.Clear;
  MaterialIndices.Clear;
  MaxFreq := Node.ReadAsSingle('MaxFreq', 0);
  AverageFreq := Node.ReadAsSingle('AverageFreq', 0);
  MinFreq := Node.ReadAsSingle('MinFreq', 0);
  LerpPower := Node.ReadAsSingle('LerpPower', 1);
  Depth := Node.ReadAsSingle('Depth', 0) * vConstLODFactor;
  AverageDist := Node.ReadAsSingle('AverageDist', 0) * vConstLODFactor;
  Rand := Node.ReadAsSingle('Rand', 1);
  NumCells := Node.ReadAsInteger('NumCells', 1);
  Season := Node.ReadAsInteger('Season', 0);
  Meshes := Node.GetChild('meshindices');
  if Assigned(Meshes) then
    for I := 0 to Meshes.GetCount - 1 do
    begin
      Child := Meshes.GetChildByIndex(I);
      MeshIndices.Add(Child.GetAsInteger);
    end;
  TotalFreq := 0;
  Freqs := Node.GetChild('meshfreqs');
  if Assigned(Freqs) then
    for I := 0 to Freqs.GetCount - 1 do
    begin
      Child := Freqs.GetChildByIndex(I);
      MeshFreqs.Add(Child.GetAsSingle);
      TotalFreq := TotalFreq + Child.GetAsSingle;
    end;
  if TotalFreq < EPSILON then TotalFreq := 1;
  Mats := Node.GetChild('materialindices');
  if Assigned(Mats) then
    for I := 0 to Mats.GetCount - 1 do
    begin
      Child := Mats.GetChildByIndex(I);
      MaterialIndices.Add(Child.GetAsInteger);
    end;
end;
{ @end $575D94 }

procedure TXCoverObj.ToParserStruct(Node: TOSWParserStruct);
var
  Rows, Child: TOSWParserStruct;
  I: Integer;
begin
  Node.WriteAsSingle('MaxFreq', MaxFreq);
  Node.WriteAsSingle('AverageFreq', AverageFreq);
  Node.WriteAsSingle('MinFreq', MinFreq);
  Node.WriteAsSingle('LerpPower', LerpPower);
  Node.WriteAsSingle('Depth', Depth);
  Node.WriteAsSingle('AverageDist', AverageDist);
  Node.WriteAsSingle('Rand', Rand);
  // Saving preserves an existing NumCells entry.
  Node.ReadAsInteger('NumCells', NumCells);
  Node.WriteAsInteger('Season', Season);
  Rows := Node.AddChild('meshindices');
  for I := 0 to MeshIndices.Count - 1 do
  begin
    Child := Rows.AddChild('*');
    Child.SetAsInteger(MeshIndices.Get(I));
  end;
  Rows := Node.AddChild('meshfreqs');
  for I := 0 to MeshFreqs.Count - 1 do
  begin
    Child := Rows.AddChild('*');
    Child.SetAsSingle(MeshFreqs.Get(I));
  end;
  Rows := Node.AddChild('materialindices');
  for I := 0 to MaterialIndices.Count - 1 do
  begin
    Child := Rows.AddChild('*');
    Child.SetAsInteger(MaterialIndices.Get(I));
  end;
end;

{ @routine $57607C TXCoverObjLibrary_Create }
constructor TXCoverObjLibrary.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
end;
{ @end $57607C }

{ @routine $5760C0 TXCoverObjLibrary_Destroy }
destructor TXCoverObjLibrary.Destroy;
begin
  Clear;
  Items.Destroy;
  inherited Destroy;
end;
{ @end $5760C0 }

{ @routine $5760F8 TXCoverObjLibrary_Add }
function TXCoverObjLibrary.Add: TXCoverObj;
begin
  Result := TXCoverObj.Create;
  Items.Add(Result);
end;
{ @end $5760F8 }

procedure TXCoverObjLibrary.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

function TXCoverObjLibrary.Insert(Index: Integer): TXCoverObj;
begin
  Result := TXCoverObj.Create;
  Items.Insert(Index, Result);
end;

function TXCoverObjLibrary.Remove(Item: TXCoverObj): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

{ @routine $57611C TXCoverObjLibrary_Count }
function TXCoverObjLibrary.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $57611C }

{ @routine $576124 TXCoverObjLibrary_Clear }
procedure TXCoverObjLibrary.Clear;
begin
  Items.Clean;
end;
{ @end $576124 }

function TXCoverObjLibrary.IndexOf(Item: TXCoverObj): Integer;
begin
  Result := Items.IndexOf(Item);
end;

{ @routine $576130 TXCoverObjLibrary_Get }
function TXCoverObjLibrary.Get(Index: Integer): TXCoverObj;
begin
  Result := TXCoverObj(Items[Index]);
end;
{ @end $576130 }

{ @routine $576144 TXCoverObjLibrary_FromParserStruct }
procedure TXCoverObjLibrary.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Rows, Child: TOSWParserStruct;
  Item: TXCoverObj;
begin
  Clear;
  Rows := Node.GetChild('objects');
  if Assigned(Rows) then
    for I := 0 to Rows.GetCount - 1 do
    begin
      Child := Rows.GetChildByIndex(I);
      Item := Add;
      Item.FromParserStruct(Child);
    end;
end;
{ @end $576144 }

procedure TXCoverObjLibrary.ToParserStruct(Node: TOSWParserStruct);
var
  Rows, Child: TOSWParserStruct;
  I: Integer;
begin
  Rows := Node.AddChild('objects');
  for I := 0 to Count - 1 do
  begin
    Child := Rows.AddChild('*');
    Get(I).ToParserStruct(Child);
  end;
end;

{ @routine $5761B0 TXCoverLibrary_Create }
constructor TXCoverLibrary.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
end;
{ @end $5761B0 }

{ @routine $5761F4 TXCoverLibrary_Destroy }
destructor TXCoverLibrary.Destroy;
begin
  Clear;
  Items.Destroy;
  inherited Destroy;
end;
{ @end $5761F4 }

{ @routine $57622C TXCoverLibrary_Add }
function TXCoverLibrary.Add: TXCoverObjLibrary;
begin
  Result := TXCoverObjLibrary.Create;
  Items.Add(Result);
end;
{ @end $57622C }

procedure TXCoverLibrary.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

function TXCoverLibrary.Insert(Index: Integer): TXCoverObjLibrary;
begin
  Result := TXCoverObjLibrary.Create;
  Items.Insert(Index, Result);
end;

function TXCoverLibrary.Remove(Item: TXCoverObjLibrary): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

{ @routine $576250 TXCoverLibrary_Count }
function TXCoverLibrary.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $576250 }

{ @routine $576258 TXCoverLibrary_Clear }
procedure TXCoverLibrary.Clear;
begin
  Items.Clean;
end;
{ @end $576258 }

function TXCoverLibrary.IndexOf(Item: TXCoverObjLibrary): Integer;
begin
  Result := Items.IndexOf(Item);
end;

{ @routine $576264 TXCoverLibrary_Get }
function TXCoverLibrary.Get(Index: Integer): TXCoverObjLibrary;
begin
  Result := TXCoverObjLibrary(Items[Index]);
end;
{ @end $576264 }

{ @routine $576278 TXCoverLibrary_FromParserStruct }
procedure TXCoverLibrary.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Rows, Child: TOSWParserStruct;
  Item: TXCoverObjLibrary;
begin
  Clear;
  Rows := Node.GetChild('tiles');
  if Assigned(Rows) then
    for I := 0 to Rows.GetCount - 1 do
    begin
      Child := Rows.GetChildByIndex(I);
      Item := Add;
      Item.FromParserStruct(Child);
    end;
end;
{ @end $576278 }

procedure TXCoverLibrary.ToParserStruct(Node: TOSWParserStruct);
var
  Rows, Child: TOSWParserStruct;
  I: Integer;
begin
  Rows := Node.AddChild('tiles');
  for I := 0 to Count - 1 do
  begin
    Child := Rows.AddChild('*');
    Get(I).ToParserStruct(Child);
  end;
end;

function TXCoverManager.IsMeshPooled: Boolean;
begin
  if Materials.Materials.Count = 1 then Result := True else Result := False;
end;

{ @routine $5762E4 TXCoverManager_BeginMeshPoolRender }
procedure TXCoverManager.BeginMeshPoolRender(var RCI: TRenderContextInfo);
begin
  Meshes.ObjectsRendered := 0;
  Meshes.TrianglesRendered := 0;
  ActiveMaterial := Materials.Materials.GetItems(0);
  if TwoSideLightLerp then
    with ActiveMaterial.Material do
    begin
      FrontAmbient := FrontProperties.Ambient.Channels;
      FrontDiffuse := FrontProperties.Diffuse.Channels;
      FrontEmission := FrontProperties.Emission.Channels;
      FrontSpecular := FrontProperties.Specular.Channels;
      BackAmbient := BackProperties.Ambient.Channels;
      BackDiffuse := BackProperties.Diffuse.Channels;
      BackEmission := BackProperties.Emission.Channels;
      BackSpecular := BackProperties.Specular.Channels;
      FrontProperties.Ambient.Channels := VectorLerp(BackAmbient, FrontAmbient, TwoSideLightBlend);
      FrontProperties.Diffuse.Channels := VectorLerp(BackDiffuse, FrontDiffuse, TwoSideLightBlend);
      FrontProperties.Emission.Channels := VectorLerp(BackEmission, FrontEmission, TwoSideLightBlend);
      FrontProperties.Specular.Channels := VectorLerp(BackSpecular, FrontSpecular, TwoSideLightBlend);
      BackProperties.Ambient.Channels := FrontProperties.Ambient.Channels;
      BackProperties.Diffuse.Channels := FrontProperties.Diffuse.Channels;
      BackProperties.Emission.Channels := FrontProperties.Emission.Channels;
      BackProperties.Specular.Channels := FrontProperties.Specular.Channels;
    end;
  ActiveMaterial.Apply(RCI);
  glBegin(4);
end;
{ @end $5762E4 }

{ @routine $5764F0 TXCoverManager_EndMeshPoolRender }
procedure TXCoverManager.EndMeshPoolRender(var RCI: TRenderContextInfo);
begin
  glEnd;
  ActiveMaterial.UnApply(RCI);
  if TwoSideLightLerp then
    with ActiveMaterial.Material do
    begin
      FrontProperties.Ambient.Channels := FrontAmbient;
      FrontProperties.Diffuse.Channels := FrontDiffuse;
      FrontProperties.Emission.Channels := FrontEmission;
      FrontProperties.Specular.Channels := FrontSpecular;
      BackProperties.Ambient.Channels := BackAmbient;
      BackProperties.Diffuse.Channels := BackDiffuse;
      BackProperties.Emission.Channels := BackEmission;
      BackProperties.Specular.Channels := BackSpecular;
    end;
end;
{ @end $5764F0 }

{ @routine $5765B8 TXCoverManager_SetDepthMax }
procedure TXCoverManager.SetDepthMax(Value: Single);
begin
  FDepthMax := Value;
  DepthMaxSquared := Sqr(DepthMax);
end;
{ @end $5765B8 }

{ @routine $5765D4 TXCoverManager_Create }
constructor TXCoverManager.Create;
begin
  inherited Create;
  Materials := TOSWMaterialLibrary.Create(nil);
  MatLibFile := '';
  FDepthMax := 0;
  DepthMaxSquared := 0;
  Covers := TXCoverLibrary.Create;
  Meshes := TXCoverMeshLibrary.Create;
  TwoSideLightLerp := False;
  TwoSideLightBlend := 0;
  AdvanceMode := False;
end;
{ @end $5765D4 }

{ @routine $576660 TXCoverManager_Destroy }
destructor TXCoverManager.Destroy;
begin
  inherited Destroy;
  Materials.Free;
  Covers.Free;
  Meshes.Free;
end;
{ @end $576660 }

procedure TXCoverManager.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
  end;
end;

{ @routine $5766A0 TXCoverManager_LoadFromTextFile }
procedure TXCoverManager.LoadFromTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Assigned(Parser.GetSection(0)) then FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
end;
{ @end $5766A0 }

{ @routine $5766F8 TXCoverManager_FromParserStruct }
procedure TXCoverManager.FromParserStruct(Node: TOSWParserStruct);
begin
  Meshes.FromParserStruct(Node);
  Covers.FromParserStruct(Node);
  MatLibFile := Node.ReadAsString('MatLibFile', '');
  SetDepthMax(Node.ReadAsSingle('DepthMax', 0) * vConstLODFactor);
  Materials.LoadFromTextFile(MatLibFile);
  TwoSideLightLerp := Node.ReadAsBoolean('TwoSideLightLerp', False);
  AdvanceMode := Node.ReadAsBoolean('AdvanceMode', False);
end;
{ @end $5766F8 }

procedure TXCoverManager.ToParserStruct(Node: TOSWParserStruct);
begin
  Meshes.ToParserStruct(Node);
  Covers.ToParserStruct(Node);
  Node.WriteAsString('MatLibFile', MatLibFile);
  Node.WriteAsSingle('DepthMax', DepthMax);
  Node.WriteAsBoolean('TwoSideLightLerp', TwoSideLightLerp);
  Node.WriteAsBoolean('AdvanceMode', AdvanceMode);
end;

// @unit-initialization $576844
// @unit-finalization $576814
initialization
end.
