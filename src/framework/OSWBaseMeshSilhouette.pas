unit OSWBaseMeshSilhouette;

interface
uses Classes, OSWGeometry, OSWVectorLists, OSWSilhouette, OSWVectorFileObjects;
type
  TFaceGroupConnectivity = class(TConnectivity) // @size $2C
  public
    FMeshObject: TMeshObject; // @offset $24
    FOwnsVertices: Boolean; // @offset $28
    constructor Create(PrecomputeFaceNormal: Boolean); override; // @addr $4F5264 @slot $0C
    procedure Clear; override; // @addr $4F5220 @slot $10
    destructor Destroy; override; // @addr $4F5328
    constructor CreateFromMesh(AMeshObject: TMeshObject; PrecomputeFaceNormal: Boolean); // @addr $4F52D8
    procedure SetMeshObject(const Value: TMeshObject); // @addr $4F52A0
    procedure RebuildEdgeList; // @addr $4F5354
    property MeshObject: TMeshObject read FMeshObject write SetMeshObject;
  end;
  TOSWBaseMeshConnectivity = class(TBaseConnectivity) // @size $10
  public
    FBaseMesh: TOSWBaseMesh; // @offset $08
    FFaceGroupConnectivityList: TList; // @offset $0C
    function GetEdgeCount: Integer; override; // @addr $4F56B8 @slot $00
    function GetFaceCount: Integer; override; // @addr $4F56EC @slot $04
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); override; // @addr $4F5608 @slot $08
    constructor Create(PrecomputeFaceNormal: Boolean); override; // @addr $4F54E0 @slot $0C
    destructor Destroy; override; // @addr $4F5678
    constructor CreateFromMesh(ABaseMesh: TOSWBaseMesh); // @addr $4F5534
    procedure SetOSWBaseMesh(const Value: TOSWBaseMesh); // @addr $4F5594
    procedure Clear(SaveFaceGroupConnectivity: Boolean); // @addr $4F5480
    function GetConnectivityCount: Integer; // @addr $4F56B0
    function GetFaceGroupConnectivity(I: Integer): TFaceGroupConnectivity; // @addr $4F5720
    property ConnectivityCount: Integer read GetConnectivityCount;
    property FaceGroupConnectivity[I: Integer]: TFaceGroupConnectivity read GetFaceGroupConnectivity;
    procedure RebuildEdgeList; // @unbound
  end;

implementation
// @unit-initialization $4F5764
// @unit-finalization $4F5734

{ @routine $4F5220 TFaceGroupConnectivity_Clear }
procedure TFaceGroupConnectivity.Clear;
begin
  if Assigned(FVertices) then
  begin
    if FOwnsVertices then
      FVertices.Clear
    else
      FVertices := nil;

    inherited;

    if not FOwnsVertices and Assigned(FMeshObject) then
      FVertices := FMeshObject.Vertices;
  end else
    inherited;
end;
{ @end $4F5220 }

{ @routine $4F5264 TFaceGroupConnectivity_Create }
constructor TFaceGroupConnectivity.Create(PrecomputeFaceNormal: boolean);
begin
  inherited;

  FOwnsVertices := true;
end;
{ @end $4F5264 }

{ @routine $4F52A0 TFaceGroupConnectivity_SetMeshObject }
procedure TFaceGroupConnectivity.SetMeshObject(const Value: TMeshObject);
begin
  Clear;

  FMeshObject := Value;

  if FOwnsVertices then
    FVertices.Free;

  FVertices := FMeshObject.Vertices;

  FOwnsVertices := false;

  RebuildEdgeList;
end;
{ @end $4F52A0 }

{ @routine $4F52D8 TFaceGroupConnectivity_CreateFromMesh }
constructor TFaceGroupConnectivity.CreateFromMesh(aMeshObject: TMeshObject;
  PrecomputeFaceNormal: boolean);
begin
  Create(PrecomputeFaceNormal);

  MeshObject := aMeshObject;
end;
{ @end $4F52D8 }

{ @routine $4F5328 TFaceGroupConnectivity_Destroy }
destructor TFaceGroupConnectivity.Destroy;
begin
  if not FOwnsVertices then
    FVertices := nil;
  inherited;
end;
{ @end $4F5328 }

{ @routine $4F5354 TFaceGroupConnectivity_RebuildEdgeList }
procedure TFaceGroupConnectivity.RebuildEdgeList;
var
  iFaceGroup, iFace, iVertex: Integer;
  TotalFaces, TableSize, TableMask: Integer;
  FaceGroup: TFGVertexIndexList;
  List: PListIntegers;
  EdgeBuckets: array of Integer;

  procedure AddIndexedEdgeFast(V0, V1, FaceID: Integer);
  var
    A, B, Slot, EdgeIdx: Integer;
    EdgeVerts: PListIntegers;
    Hash: Cardinal;
  begin
    if V0 <= V1 then
    begin
      A := V0;
      B := V1;
    end
    else
    begin
      A := V1;
      B := V0;
    end;
    Hash := (Cardinal(A) * 73856093) xor (Cardinal(B) * 19349663);
    Slot := Integer(Hash and Cardinal(TableMask));
    EdgeVerts := FEdgeVertices.Data;
    while True do
    begin
      EdgeIdx := EdgeBuckets[Slot];
      if EdgeIdx < 0 then
      begin
        EdgeIdx := FEdgeVertices.Count shr 1;
        FEdgeVertices.Add(V0, V1);
        FEdgeFaces.Add(FaceID, -1);
        EdgeBuckets[Slot] := EdgeIdx;
        Exit;
      end;
      if ((EdgeVerts^[EdgeIdx * 2] = A) and (EdgeVerts^[EdgeIdx * 2 + 1] = B)) or
         ((EdgeVerts^[EdgeIdx * 2] = B) and (EdgeVerts^[EdgeIdx * 2 + 1] = A)) then
      begin
        FEdgeFaces.Data^[EdgeIdx * 2 + 1] := FaceID;
        Exit;
      end;
      Slot := (Slot + 1) and TableMask;
    end;
  end;

  procedure AddIndexedFaceFast(VI0, VI1, VI2: Integer);
  var
    FaceID: Integer;
  begin
    FFaceVertexIndex.Add(VI0, VI1, VI2);
    if FPrecomputeFaceNormal then
      FFaceNormal.Add(CalcPlaneNormal(FVertices.Data^[VI0],
                                      FVertices.Data^[VI1],
                                      FVertices.Data^[VI2]));
    FaceID := FFaceVisible.Add(0);
    AddIndexedEdgeFast(VI0, VI1, FaceID);
    AddIndexedEdgeFast(VI1, VI2, FaceID);
    AddIndexedEdgeFast(VI2, VI0, FaceID);
  end;

begin
  Clear;
  TotalFaces := 0;
  for iFaceGroup := 0 to FMeshObject.FaceGroups.Count - 1 do
  begin
    FaceGroup := TFGVertexIndexList(FMeshObject.FaceGroups[iFaceGroup]);
    case FaceGroup.Mode of
      fgmmTriangles, fgmmFlatTriangles:
        Inc(TotalFaces, FaceGroup.TriangleCount);
      fgmmTriangleStrip, fgmmTriangleFan:
        if FaceGroup.VertexIndices.Count > 2 then
          Inc(TotalFaces, FaceGroup.VertexIndices.Count - 2);
    end;
  end;
  if TotalFaces <= 0 then
    Exit;

  FFaceVertexIndex.SetCapacity(TotalFaces * 3);
  FFaceVisible.SetCapacity(TotalFaces);
  if FPrecomputeFaceNormal then
    FFaceNormal.SetCapacity(TotalFaces);
  FEdgeVertices.SetCapacity(TotalFaces * 4);
  FEdgeFaces.SetCapacity(TotalFaces * 4);

  TableSize := 16;
  while TableSize < TotalFaces * 6 do
    TableSize := TableSize shl 1;
  TableMask := TableSize - 1;
  SetLength(EdgeBuckets, TableSize);
  FillChar(EdgeBuckets[0], TableSize * SizeOf(Integer), $FF);

  for iFaceGroup := 0 to FMeshObject.FaceGroups.Count-1 do
  begin
    FaceGroup := TFGVertexIndexList(FMeshObject.FaceGroups[iFaceGroup]);

    case FaceGroup.Mode of
      fgmmTriangles, fgmmFlatTriangles :
      begin
        for iFace := 0 to FaceGroup.TriangleCount - 1 do
        begin
          List := @FaceGroup.VertexIndices.Data^[iFace * 3 + 0];
          AddIndexedFaceFast(List^[0], List^[1], List^[2]);
        end;
      end;
      fgmmTriangleStrip :
      begin
        for iFace:=0 to FaceGroup.VertexIndices.Count-3 do
        begin
          List := @FaceGroup.VertexIndices.Data^[iFace];
          if (iFace and 1)=0 then
             AddIndexedFaceFast(List^[0], List^[1], List^[2])
          else
             AddIndexedFaceFast(List^[2], List^[1], List^[0]);
        end;
      end;
      fgmmTriangleFan :
      begin
        List := FaceGroup.VertexIndices.Data;

        for iVertex:=2 to FaceGroup.VertexIndices.Count-1 do
          AddIndexedFaceFast(List^[0], List^[iVertex-1], List^[iVertex])
      end;
    end;
  end;
end;
{ @end $4F5354 }

procedure TOSWBaseMeshConnectivity.RebuildEdgeList;
var
  I: Integer;
begin
  for I := 0 to ConnectivityCount - 1 do FaceGroupConnectivity[I].RebuildEdgeList;
end;

{ @routine $4F5480 TOSWBaseMeshConnectivity_Clear }
procedure TOSWBaseMeshConnectivity.Clear(SaveFaceGroupConnectivity : boolean);
var
  i : integer;
begin
  if SaveFaceGroupConnectivity then
  begin
    for i := 0 to ConnectivityCount - 1 do
      FaceGroupConnectivity[i].Clear;
  end else
  begin
    for i := 0 to ConnectivityCount - 1 do
      FaceGroupConnectivity[i].Free;

    FFaceGroupConnectivityList.Clear;
  end;
end;
{ @end $4F5480 }

{ @routine $4F54E0 TOSWBaseMeshConnectivity_Create }
constructor TOSWBaseMeshConnectivity.Create(PrecomputeFaceNormal: boolean);
begin
  FFaceGroupConnectivityList := TList.Create;

  inherited;
end;
{ @end $4F54E0 }

{ @routine $4F5534 TOSWBaseMeshConnectivity_CreateFromMesh }
constructor TOSWBaseMeshConnectivity.CreateFromMesh(ABaseMesh: TOSWBaseMesh);
begin
  Create(not (ABaseMesh is TOSWActor));
  SetOSWBaseMesh(ABaseMesh);
end;
{ @end $4F5534 }

{ @routine $4F5594 TOSWBaseMeshConnectivity_SetOSWBaseMesh }
procedure TOSWBaseMeshConnectivity.SetOSWBaseMesh(const Value: TOSWBaseMesh);
var
  Index: Integer;
  MeshObject: TMeshObject;
  Connectivity: TFaceGroupConnectivity;
begin
  Clear(False);
  FBaseMesh := Value;
  FPrecomputeFaceNormal := not (Value is TOSWActor);
  FBaseMesh := Value;
  for Index := 0 to Value.GetMeshObjects.Count - 1 do
  begin
    MeshObject := Value.GetMeshObjects.GetMeshObject(Index);
    Connectivity := TFaceGroupConnectivity.CreateFromMesh(MeshObject, FPrecomputeFaceNormal);
    FFaceGroupConnectivityList.Add(Connectivity);
  end;
end;
{ @end $4F5594 }

{ @routine $4F5608 TOSWBaseMeshConnectivity_CreateSilhouette }
procedure TOSWBaseMeshConnectivity.CreateSilhouette(
  const silhouetteParameters : TOSWSilhouetteParameters;
  var aSilhouette : TOSWSilhouette; AddToSilhouette : boolean);

var
  i : integer;
begin
  if aSilhouette=nil then
    aSilhouette:=TOSWSilhouette.Create
  else
    aSilhouette.Flush;

  for i := 0 to ConnectivityCount-1 do
    FaceGroupConnectivity[i].CreateSilhouette(silhouetteParameters, aSilhouette, true);
end;
{ @end $4F5608 }

{ @routine $4F5678 TOSWBaseMeshConnectivity_Destroy }
destructor TOSWBaseMeshConnectivity.Destroy;
begin
  Clear(false);
  FFaceGroupConnectivityList.Free;

  inherited;
end;
{ @end $4F5678 }

{ @routine $4F56B0 TOSWBaseMeshConnectivity_GetConnectivityCount }
function TOSWBaseMeshConnectivity.GetConnectivityCount: integer;
begin
  result := FFaceGroupConnectivityList.Count;
end;
{ @end $4F56B0 }

{ @routine $4F56B8 TOSWBaseMeshConnectivity_GetEdgeCount }
function TOSWBaseMeshConnectivity.GetEdgeCount: integer;
var
  i : integer;
begin
  result := 0;
  for i := 0 to ConnectivityCount - 1 do
    result := result + FaceGroupConnectivity[i].EdgeCount;
end;
{ @end $4F56B8 }

{ @routine $4F56EC TOSWBaseMeshConnectivity_GetFaceCount }
function TOSWBaseMeshConnectivity.GetFaceCount: integer;
var
  i : integer;
begin
  result := 0;
  for i := 0 to ConnectivityCount - 1 do
    result := result + FaceGroupConnectivity[i].FaceCount;
end;
{ @end $4F56EC }

{ @routine $4F5720 TOSWBaseMeshConnectivity_GetFaceGroupConnectivity }
function TOSWBaseMeshConnectivity.GetFaceGroupConnectivity(
  i: integer): TFaceGroupConnectivity;
begin
  result := TFaceGroupConnectivity(FFaceGroupConnectivityList[i]);
end;
{ @end $4F5720 }

initialization
finalization
end.
