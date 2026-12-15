unit OSWSilhouette;

interface
uses Classes, OSWGeometry, OSWVectorLists;
type
  TOSWSilhouetteStyle = (ssOmni, ssParallel); // @size $01
  TOSWSilhouetteParameters = record // @size $1C
    SeenFrom: TAffineVector; // @offset $00
    LightDirection: TAffineVector; // @offset $0C
    Style: TOSWSilhouetteStyle; // @offset $18
    CappingRequired: Boolean; // @offset $19
  end;
  TOSWSilhouette = class(TObject) // @size $2C
  public
    FVertices: TVectorList; // @offset $04
    FIndices: TIntegerList; // @offset $08
    FCapIndices: TIntegerList; // @offset $0C
    FParameters: TOSWSilhouetteParameters; // @offset $10
    constructor Create; virtual; // @addr $4C5BF0 @slot $00
    destructor Destroy; override; // @addr $4C5C54
    procedure Flush; // @addr $4C5C94
    procedure SetVertices(const Value: TVectorList); // @unbound
    procedure SetIndices(const Value: TIntegerList); // @unbound
    procedure SetCapIndices(const Value: TIntegerList); // @unbound
    property Vertices: TVectorList read FVertices write SetVertices;
    property Indices: TIntegerList read FIndices write SetIndices;
    property CapIndices: TIntegerList read FCapIndices write SetCapIndices;
    procedure Clear; // @unbound
    procedure ExtrudeVerticesToInfinity(const Origin: TAffineVector); // @unbound
    procedure AddEdgeToSilhouette(const V0, V1: TAffineVector; TightButSlow: Boolean); // @unbound
    procedure AddIndexedEdgeToSilhouette(const V0, V1: Integer); // @unbound
    procedure AddCapToSilhouette(const V0, V1, V2: TAffineVector; TightButSlow: Boolean); // @unbound
    procedure AddIndexedCapToSilhouette(const V0, V1, V2: Integer); // @unbound
  end;
  TBaseConnectivity = class(TObject) // @size $08
  public
    FPrecomputeFaceNormal: Boolean; // @offset $04
    function GetEdgeCount: Integer; virtual; // @addr $4C5CE0 @slot $00
    function GetFaceCount: Integer; virtual; // @addr $4C5CE4 @slot $04
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); virtual; // @addr $4C5CD8 @slot $08
    constructor Create(PrecomputeFaceNormal: Boolean); virtual; // @addr $4C5CB4 @slot $0C
    property EdgeCount: Integer read GetEdgeCount;
    property FaceCount: Integer read GetFaceCount;
  end;
  TConnectivity = class(TBaseConnectivity) // @size $24
  public
    FEdgeVertices: TIntegerList; // @offset $08
    FEdgeFaces: TIntegerList; // @offset $0C
    FFaceVisible: TByteList; // @offset $10
    FFaceVertexIndex: TIntegerList; // @offset $14
    FFaceNormal: TAffineVectorList; // @offset $18
    FVertexMemory: TIntegerList; // @offset $1C
    FVertices: TAffineVectorList; // @offset $20
    function GetEdgeCount: Integer; override; // @addr $4C60A8 @slot $00
    function GetFaceCount: Integer; override; // @addr $4C60B8 @slot $04
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters; var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); override; // @addr $4C5E38 @slot $08
    constructor Create(PrecomputeFaceNormal: Boolean); override; // @addr $4C5CE8 @slot $0C
    destructor Destroy; override; // @addr $4C5D8C
    procedure Clear; virtual; // @addr $4C5DF4 @slot $10
    function ReuseOrFindVertexID(const SeenFrom: TAffineVector; ASilhouette: TOSWSilhouette; Index: Integer): Integer; // @addr $4C60C0
    function AddIndexedEdge(VertexIndex0, VertexIndex1: Integer; FaceID: Integer): Integer; // @addr $4C6140
    function AddQuad(const Vertex0, Vertex1, Vertex2, Vertex3: TAffineVector): integer; // @unbound
    function AddFace(const Vertex0, Vertex1, Vertex2: TAffineVector) : integer; // @unbound
    function AddIndexedFace(VI0, VI1, VI2: Integer): Integer; // @addr $4C61D8
  end;

implementation
// @unit-initialization $4C62AC
// @unit-finalization $4C627C

{ @routine $4C5BF0 TOSWSilhouette_Create }
constructor TOSWSilhouette.Create;
begin
   inherited;
   FVertices:=TVectorList.Create;
   FIndices:=TIntegerList.Create;
   FCapIndices:=TIntegerList.Create;
end;
{ @end $4C5BF0 }

{ @routine $4C5C54 TOSWSilhouette_Destroy }
destructor TOSWSilhouette.Destroy;
begin
   FCapIndices.Free;
   FIndices.Free;
   FVertices.Free;
   inherited;
end;
{ @end $4C5C54 }

procedure TOSWSilhouette.SetIndices(const Value: TIntegerList);
begin
  FIndices.Assign(Value);
end;

procedure TOSWSilhouette.SetCapIndices(const Value: TIntegerList);
begin
  FCapIndices.Assign(Value);
end;

procedure TOSWSilhouette.SetVertices(const Value: TVectorList);
begin
  FVertices.Assign(Value);
end;

{ @routine $4C5C94 TOSWSilhouette_Flush }
procedure TOSWSilhouette.Flush;
begin
   FVertices.Flush;
   FIndices.Flush;
   FCapIndices.Flush;
end;
{ @end $4C5C94 }

procedure TOSWSilhouette.Clear;
begin
  FVertices.Clear;
  FIndices.Clear;
  FCapIndices.Clear;
end;

procedure TOSWSilhouette.ExtrudeVerticesToInfinity(const Origin: TAffineVector);
var
  I, VertexCount, IndexCount, CapCount, VertexIndex: Integer;
  Source, Extruded: PVectorArray;
  EdgeIndices, Quad: PListIntegers;
begin
  VertexCount := Vertices.Count;
  Vertices.SetCount(2 * VertexCount);
  Source := Vertices.Data;
  Extruded := @Source^[VertexCount];
  for I := 0 to VertexCount - 1 do
  begin
    Extruded^[I][3] := 0;
    VectorSubtract(PAffineVector(@Source^[I])^, Origin, PAffineVector(@Extruded^[I])^);
  end;
  IndexCount := Indices.Count;
  Indices.SetCount(2 * IndexCount);
  EdgeIndices := Indices.Data;
  I := IndexCount - 2;
  while I >= 0 do
  begin
    Quad := @EdgeIndices^[2 * I];
    Quad^[0] := EdgeIndices^[I];
    Quad^[1] := EdgeIndices^[I + 1];
    Quad^[2] := EdgeIndices^[I + 1] + VertexCount;
    Quad^[3] := EdgeIndices^[I] + VertexCount;
    Dec(I, 2);
  end;
  CapCount := CapIndices.Count;
  CapIndices.SetCapacity(2 * CapCount);
  EdgeIndices := CapIndices.Data;
  for I := CapCount - 1 downto 0 do
  begin
    VertexIndex := EdgeIndices^[I];
    CapIndices.Add(VertexIndex);
    EdgeIndices^[I] := VertexIndex + VertexCount;
  end;
end;

procedure TOSWSilhouette.AddEdgeToSilhouette(const V0, V1: TAffineVector; TightButSlow: Boolean);
begin
  if TightButSlow then
    Indices.Add(Vertices.FindOrAddPoint(V0), Vertices.FindOrAddPoint(V1))
  else
    Indices.Add(Vertices.Add(V0, 1), Vertices.Add(V1, 1));
end;

procedure TOSWSilhouette.AddIndexedEdgeToSilhouette(const V0, V1: Integer);
begin
  Indices.Add(V0, V1);
end;

procedure TOSWSilhouette.AddCapToSilhouette(const V0, V1, V2: TAffineVector; TightButSlow: Boolean);
begin
  if TightButSlow then
    CapIndices.Add(Vertices.FindOrAddPoint(V0), Vertices.FindOrAddPoint(V1), Vertices.FindOrAddPoint(V2))
  else
    CapIndices.Add(Vertices.Add(V0, 1), Vertices.Add(V1, 1), Vertices.Add(V2, 1));
end;

procedure TOSWSilhouette.AddIndexedCapToSilhouette(const V0, V1, V2: Integer);
begin
  CapIndices.Add(V0, V1, V2);
end;

{ @routine $4C5CB4 TBaseConnectivity_Create }
constructor TBaseConnectivity.Create(PrecomputeFaceNormal: boolean);
begin
  FPrecomputeFaceNormal := PrecomputeFaceNormal;
end;
{ @end $4C5CB4 }

{ @routine $4C5CD8 TBaseConnectivity_CreateSilhouette }
procedure TBaseConnectivity.CreateSilhouette(const silhouetteParameters : TOSWSilhouetteParameters; var aSilhouette : TOSWSilhouette; AddToSilhouette : boolean);
begin
end;
{ @end $4C5CD8 }

{ @routine $4C5CE0 TBaseConnectivity_GetEdgeCount }
function TBaseConnectivity.GetEdgeCount: integer;
begin
  result := 0;
end;
{ @end $4C5CE0 }

{ @routine $4C5CE4 TBaseConnectivity_GetFaceCount }
function TBaseConnectivity.GetFaceCount: integer;
begin
  result := 0;
end;
{ @end $4C5CE4 }

{ @routine $4C5CE8 TConnectivity_Create }
constructor TConnectivity.Create(PrecomputeFaceNormal : boolean);
begin
  FFaceVisible := TByteList.Create;

  FFaceVertexIndex := TIntegerList.Create;
  FFaceNormal := TAffineVectorList.Create;

  FEdgeVertices := TIntegerList.Create;
  FEdgeFaces := TIntegerList.Create;

  FPrecomputeFaceNormal := PrecomputeFaceNormal;

  FVertexMemory := TIntegerList.Create;

  FVertices := TAffineVectorList.Create;
end;
{ @end $4C5CE8 }

{ @routine $4C5D8C TConnectivity_Destroy }
destructor TConnectivity.Destroy;
begin
  Clear;

  FFaceVisible.Free;
  FFaceVertexIndex.Free;
  FFaceNormal.Free;

  FEdgeVertices.Free;
  FEdgeFaces.Free;

  FVertexMemory.Free;

  if Assigned(FVertices) then
    FVertices.Free;

  inherited;
end;
{ @end $4C5D8C }

{ @routine $4C5DF4 TConnectivity_Clear }
procedure TConnectivity.Clear;
begin
  FEdgeVertices.Clear;
  FEdgeFaces.Clear;
  FFaceVisible.Clear;
  FFaceVertexIndex.Clear;
  FFaceNormal.Clear;
  FVertexMemory.Clear;

  if FVertices<>nil then
    FVertices.Clear;
end;
{ @end $4C5DF4 }

{ @routine $4C5E38 TConnectivity_CreateSilhouette }
procedure TConnectivity.CreateSilhouette(
            const silhouetteParameters : TOSWSilhouetteParameters;
            var aSilhouette : TOSWSilhouette; addToSilhouette : boolean);
var
   i : Integer;
   vis : PListIntegers;
   tVi0, tVi1 : Integer;
   faceNormal : TAffineVector;
   face0ID, face1ID : Integer;
   faceIsVisible : Boolean;
   verticesList : PAffineVectorArray;
begin
   if not Assigned(aSilhouette) then
      aSilhouette:=TOSWSilhouette.Create
   else if not AddToSilhouette then
      aSilhouette.Flush;
   FVertexMemory.Flush;
   vis:=FFaceVertexIndex.Data;
   for i:=0 to FaceCount-1 do begin
      if FPrecomputeFaceNormal then
         faceIsVisible:=(PointProject(silhouetteParameters.SeenFrom,
                                      FVertices.Data^[vis^[0]],
                                      FFaceNormal.Data^[i])
                         >=0)
      else begin
         verticesList:=FVertices.Data;
         faceNormal:=CalcPlaneNormal(verticesList^[vis^[0]],
                                     verticesList^[vis^[1]],
                                     verticesList^[vis^[2]]);
         faceIsVisible:=(PointProject(silhouetteParameters.SeenFrom,
                                      FVertices.Data^[vis^[0]], faceNormal)
                         >=0);
      end;

      FFaceVisible.Put(i, Byte(faceIsVisible));

      if (not faceIsVisible) and silhouetteParameters.CappingRequired then
         aSilhouette.CapIndices.Add(ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[0]),
                                    ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[1]),
                                    ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[2]));
      vis:=@vis^[3];
   end;

   for i:=0 to EdgeCount-1 do  begin
      face0ID:=FEdgeFaces[i*2+0];
      face1ID:=FEdgeFaces[i*2+1];

      if (face1ID=-1) or (FFaceVisible.FList^[face0ID]<>FFaceVisible.FList^[face1ID]) then begin
         vis:=@FEdgeVertices.Data^[i*2];
         if FFaceVisible.FList^[Face0ID]=0 then begin
            tVi0 := ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[0]);
            tVi1 := ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[1]);
            aSilhouette.Indices.Add(tVi0, tVi1);
         end else if Face1ID>-1 then begin
            tVi0 := ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[0]);
            tVi1 := ReuseOrFindVertexID(silhouetteParameters.SeenFrom, aSilhouette, vis^[1]);
            aSilhouette.Indices.Add(tVi1, tVi0);
         end;
      end;
   end;
end;
{ @end $4C5E38 }

{ @routine $4C60A8 TConnectivity_GetEdgeCount }
function TConnectivity.GetEdgeCount: integer;
begin
  result := FEdgeVertices.Count div 2;
end;
{ @end $4C60A8 }

{ @routine $4C60B8 TConnectivity_GetFaceCount }
function TConnectivity.GetFaceCount: integer;
begin
  result := FFaceVisible.Count;
end;
{ @end $4C60B8 }

{ @routine $4C60C0 TConnectivity_ReuseOrFindVertexID }
function TConnectivity.ReuseOrFindVertexID(
     const seenFrom : TAffineVector; aSilhouette : TOSWSilhouette; index : Integer) : Integer;
var
   pMemIndex : PInteger;
   memIndex, i : Integer;
   oldCount : Integer;
   list : PListIntegers;
begin
   if index>=FVertexMemory.Count then begin
      oldCount:=FVertexMemory.Count;
      FVertexMemory.SetCount(index+1);

      list:=FVertexMemory.Data;
      for i:=OldCount to FVertexMemory.Count-1 do
         list^[i]:=-1;
   end;

   pMemIndex:=@FVertexMemory.Data^[index];

   if pMemIndex^=-1 then begin
      memIndex:=aSilhouette.Vertices.Add(FVertices.Data^[index], 1);
      pMemIndex^:=memIndex;
      Result:=memIndex;
   end else Result:=pMemIndex^;
end;
{ @end $4C60C0 }

{ @routine $4C6140 TConnectivity_AddIndexedEdge }
function TConnectivity.AddIndexedEdge(
            vertexIndex0, vertexIndex1 : Integer; faceID : Integer) : Integer;
var
   i : Integer;
   edgesVertices : PListIntegers;
begin
   edgesVertices:=FEdgeVertices.Data;
   for i:=0 to EdgeCount-1 do begin
      if    ((edgesVertices^[0]=vertexIndex0) and (edgesVertices^[1]=vertexIndex1))
         or ((edgesVertices^[0]=vertexIndex1) and (edgesVertices^[1]=vertexIndex0)) then begin
         FEdgeFaces[i*2+1]:=faceID;
         Result:=i*2+1;
         Exit;
      end;
      edgesVertices:=@edgesVertices^[2];
   end;
   FEdgeVertices.Add(vertexIndex0, vertexIndex1);
   FEdgeFaces.Add(faceID, -1);

   Result:=EdgeCount-1;
end;
{ @end $4C6140 }

{ @routine $4C61D8 TConnectivity_AddIndexedFace }
function TConnectivity.AddIndexedFace(vi0, vi1, vi2 : Integer) : Integer;
var
   faceID : integer;
begin
   FFaceVertexIndex.Add(vi0, vi1, vi2);

   if FPrecomputeFaceNormal then
      FFaceNormal.Add(CalcPlaneNormal(FVertices.Data^[Vi0],
                                      FVertices.Data^[Vi1],
                                      FVertices.Data^[Vi2]));

   faceID:=FFaceVisible.Add(0);

   AddIndexedEdge(vi0, vi1, faceID);
   AddIndexedEdge(vi1, vi2, faceID);
   AddIndexedEdge(vi2, vi0, faceID);

   result:=faceID;
end;
{ @end $4C61D8 }

function TConnectivity.AddFace(const Vertex0, Vertex1, Vertex2: TAffineVector) : integer;
var
  Vi0, Vi1, Vi2 : integer;
begin
  Vi0 := FVertices.FindOrAdd(Vertex0);
  Vi1 := FVertices.FindOrAdd(Vertex1);
  Vi2 := FVertices.FindOrAdd(Vertex2);

  result := AddIndexedFace(Vi0, Vi1, Vi2);
end;

function TConnectivity.AddQuad(const Vertex0, Vertex1, Vertex2,
  Vertex3: TAffineVector): integer;
var
  Vi0, Vi1, Vi2, Vi3 : integer;
begin
  Vi0 := FVertices.FindOrAdd(Vertex0);
  Vi1 := FVertices.FindOrAdd(Vertex1);
  Vi2 := FVertices.FindOrAdd(Vertex2);
  Vi3 := FVertices.FindOrAdd(Vertex3);

  // First face
  result := AddIndexedFace(Vi0, Vi1, Vi2);

  // Second face
  AddIndexedFace(Vi2, Vi3, Vi0);
end;

initialization
finalization
end.
