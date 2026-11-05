unit C3ModelMeshABI;
{ Native ABI declarations and explicit owned CPU models. No body or VMT from
  this unit is installed. Source object construction is fixture-only. }
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MeshNative,C3MeshGeometry;
type
 TModelVectorList=class(TBaseList)
 public
  List:PVectorArray;
  procedure GetExtents(var Min,Max:TAffineVector);virtual;
  function Sum:TAffineVector;virtual;
  procedure Normalize;virtual;
  procedure V50;virtual;abstract;
  procedure Translate(const Delta:TAffineVector);virtual;
  procedure V58;virtual;abstract;procedure V5C;virtual;abstract;
  procedure Lerp(const A,B:TBaseList;Factor:Single);virtual;
  procedure V64;virtual;abstract;procedure V68;virtual;abstract;
  procedure SetCapacity(Value:Integer);override;
  constructor Create;override;destructor Destroy;override;
  procedure Assign(Source:TPersistent);override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  function Add(const Value:TAffineVector):Integer;
  procedure AddNulls(N:Integer);
  function Get(Index:Integer):TAffineVector;
  procedure SetItem(Index:Integer;const Value:TAffineVector);
  property Items[Index:Integer]:TAffineVector read Get write SetItem;default;
  property Capacity:Integer read FCapacity write SetCapacity;
 end;
 TModelIndices=class(TIntegerList)
 public
  procedure SetCapacity(Value:Integer);override;
  property Capacity:Integer read FCapacity write SetCapacity;
 end;
 TModelBaseMesh=class(TPersistentObject)
 public
  Name:AnsiString;FVertices,FNormals:TModelVectorList;Visible:Boolean;
  Min,Max:TAffineVector;
  property Vertices:TModelVectorList read FVertices;
  property Normals:TModelVectorList read FNormals;
  constructor Create;override;destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure PrepareGeometry;virtual;abstract;procedure RenderGeometry;virtual;abstract;
  procedure Clear;virtual;
  procedure GetExtents(var A,B:TAffineVector);virtual;
  procedure EnsureExtents;virtual;
  procedure ContributeToBarycenter(var Sum:TAffineVector;var N:Integer);virtual;
  procedure Translate(const Delta:TAffineVector);virtual;
  function ExtractTriangles(TexCoords:TAffineVectorList=nil;Normals:TAffineVectorList=nil):TAffineVectorList;virtual;
  procedure V60;virtual;abstract;
  procedure BuildNormals(VertexIndices:TIntegerList;Mode:TMeshObjectMode;NormalIndices:TIntegerList=nil);
 end;
 TModelMesh=class(TModelBaseMesh)
 public
  Owner:TMeshObjectList;TexCoords:TModelVectorList;LightMapTexCoords:TTexPointList;
  Colors:TVectorList;FaceGroups:TFaceGroups;Mode:TMeshObjectMode;Options:Byte;
  ArraysDeclared,LightMapEnabled:Boolean;LastLightMap:Integer;ExtraUV:TList;
  PrimaryUV,SecondaryUV,Cache:Integer;NativeFlag:Boolean;
  constructor CreateOwned(AOwner:TMeshObjectList);
  constructor Create;override;destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure Clear;override;procedure Translate(const Delta:TAffineVector);override;
 end;
 TModelFaceGroup=class(TFGVertexIndexList)
 public
  TexCoords:TModelVectorList;
  constructor CreateOwned(AOwner:TFaceGroups);
  destructor Destroy;override;
  procedure Add(Index:Integer;S,T:Single);
 end;
 TModelNormalFaceGroup=class(TFGVertexIndexList)
 public
  NormalIndices,TexCoordIndices:TModelIndices;
  constructor CreateOwned(AOwner:TFaceGroups);
  destructor Destroy;override;
  procedure Add(Vertex,Normal,TexCoord:Integer);
 end;
implementation
type TStaticWriter=procedure(Instance:Pointer;Writer:TVirtualWriter);
     TStaticReader=procedure(Instance:Pointer;Reader:TVirtualReader);
procedure Owned;
begin if not FixtureMode then raise Exception.Create('MD2 native service requires owned fixture');end;
procedure TModelVectorList.AddNulls(N:Integer);var Old:Integer;
begin Owned;Old:=Count;Count:=Count+N;FillChar(List[Old],N*12,0);end;
function TModelVectorList.Get(Index:Integer):TAffineVector;begin Result:=List[Index];end;
procedure TModelVectorList.SetItem(Index:Integer;const Value:TAffineVector);begin List[Index]:=Value;end;
constructor TModelVectorList.Create;begin Owned;inherited Create;FItemSize:=12;end;
destructor TModelVectorList.Destroy;begin FreeMem(List);inherited;end;
procedure TModelVectorList.SetCapacity(Value:Integer);
begin Owned;if Value<FCount then raise ERangeError.Create('Fixture capacity');ReallocMem(List,Value*FItemSize);FCapacity:=Value;end;
procedure TModelVectorList.Assign(Source:TPersistent);var Other:TModelVectorList;
begin Owned;Other:=TModelVectorList(Source);Count:=Other.Count;if Count>0 then Move(Other.List^,List^,Count*FItemSize);end;
function TModelVectorList.Add(const Value:TAffineVector):Integer;
begin Owned;Result:=Count;Count:=Count+1;List[Result]:=Value;end;
procedure TModelVectorList.Lerp(const A,B:TBaseList;Factor:Single);var I,K:Integer;
begin Owned;Count:=A.Count;for I:=0 to Count-1 do for K:=0 to 2 do List[I][K]:=TModelVectorList(A).List[I][K]+(TModelVectorList(B).List[I][K]-TModelVectorList(A).List[I][K])*Factor;end;
procedure TModelVectorList.Normalize;var I:Integer;
begin Owned;for I:=0 to Count-1 do NormalizeVector(List[I]);end;
procedure TModelVectorList.Translate(const Delta:TAffineVector);var I:Integer;
begin Owned;for I:=0 to Count-1 do AddVector(List[I],Delta);end;
procedure TModelVectorList.GetExtents(var Min,Max:TAffineVector);var I,K:Integer;
begin Owned;FillChar(Min,SizeOf(Min),0);Max:=Min;if Count=0 then Exit;Min:=List[0];Max:=List[0];for I:=1 to Count-1 do for K:=0 to 2 do begin if List[I][K]<Min[K]then Min[K]:=List[I][K];if List[I][K]>Max[K]then Max[K]:=List[I][K];end;end;
function TModelVectorList.Sum:TAffineVector;var I:Integer;
begin Owned;FillChar(Result,SizeOf(Result),0);for I:=0 to Count-1 do AddVector(Result,List[I]);end;
procedure TModelVectorList.WriteToFiler(Writer:TVirtualWriter);
begin Owned;if Assigned(FilerHook)then FilerHook(False,Self,Writer);end;
procedure TModelVectorList.ReadFromFiler(Reader:TVirtualReader);
begin Owned;if Assigned(FilerHook)then FilerHook(True,Self,Reader);end;
procedure TModelIndices.SetCapacity(Value:Integer);
begin Owned;if Value<FCount then raise ERangeError.Create('Fixture capacity');ReallocMem(List,Value*4);FCapacity:=Value;end;
constructor TModelBaseMesh.Create;
begin Owned;inherited Create;FVertices:=TModelVectorList.Create;FNormals:=TModelVectorList.Create;Visible:=True;end;
destructor TModelBaseMesh.Destroy;begin Normals.Free;Vertices.Free;inherited;end;
procedure TModelBaseMesh.WriteToFiler(Writer:TVirtualWriter);var Entry:TStaticWriter;
begin Owned;Entry:=TStaticWriter(@TBaseMeshObject.WriteToFiler);Entry(Self,Writer);end;
procedure TModelBaseMesh.ReadFromFiler(Reader:TVirtualReader);var Entry:TStaticReader;
begin Owned;Entry:=TStaticReader(@TBaseMeshObject.ReadFromFiler);Entry(Self,Reader);end;
procedure TModelBaseMesh.Clear;begin Owned;Vertices.Clear;Normals.Clear;end;
procedure TModelBaseMesh.GetExtents(var A,B:TAffineVector);begin Owned;Vertices.GetExtents(A,B);end;
procedure TModelBaseMesh.EnsureExtents;begin Owned;GetExtents(Min,Max);end;
procedure TModelBaseMesh.ContributeToBarycenter(var Sum:TAffineVector;var N:Integer);
begin Owned;AddVector(Sum,Vertices.Sum);Inc(N,Vertices.Count);end;
procedure TModelBaseMesh.Translate(const Delta:TAffineVector);begin Owned;Vertices.Translate(Delta);end;
function TModelBaseMesh.ExtractTriangles(TexCoords,Normals:TAffineVectorList):TAffineVectorList;
begin Owned;raise Exception.Create('Unmodeled extraction');Result:=nil;end;
procedure TModelBaseMesh.BuildNormals(VertexIndices:TIntegerList;Mode:TMeshObjectMode;NormalIndices:TIntegerList);
begin Owned;TBaseMeshObject(Self).BuildNormals(VertexIndices,Mode,NormalIndices);end;
constructor TModelMesh.CreateOwned(AOwner:TMeshObjectList);
begin Owned;Create;Owner:=AOwner;if Assigned(Owner)then Owner.Add(Self);end;
constructor TModelMesh.Create;
begin Owned;inherited Create;TexCoords:=TModelVectorList.Create;LightMapTexCoords:=TTexPointList.Create;Colors:=TVectorList.Create;FaceGroups:=TFaceGroups.CreateOwned(Self);ExtraUV:=TList.Create;end;
destructor TModelMesh.Destroy;var I:Integer;
begin
 for I:=0 to FaceGroups.Count-1 do FaceGroups.List[I].Free;
 ExtraUV.Free;FaceGroups.Free;Colors.Free;LightMapTexCoords.Free;TexCoords.Free;
 if Assigned(Owner)then Owner.Remove(Self);inherited;
end;
procedure TModelMesh.WriteToFiler(Writer:TVirtualWriter);var Entry:TStaticWriter;
begin Owned;Entry:=TStaticWriter(@TMeshObject.WriteToFiler);Entry(Self,Writer);end;
procedure TModelMesh.ReadFromFiler(Reader:TVirtualReader);var Entry:TStaticReader;
begin Owned;Entry:=TStaticReader(@TMeshObject.ReadFromFiler);Entry(Self,Reader);end;
procedure TModelMesh.Clear;var I:Integer;
begin Owned;for I:=0 to FaceGroups.Count-1 do FaceGroups.List[I].Free;FaceGroups.Clear;inherited;end;
procedure TModelMesh.Translate(const Delta:TAffineVector);begin Owned;inherited;end;
constructor TModelFaceGroup.CreateOwned(AOwner:TFaceGroups);
begin Owned;inherited Create;Owner:=AOwner;VertexIndices:=TModelIndices.Create;TexCoords:=TModelVectorList.Create;TexCoords.FItemSize:=8;AOwner.Add(Self);end;
destructor TModelFaceGroup.Destroy;begin TexCoords.Free;VertexIndices.Free;inherited;end;
procedure TModelFaceGroup.Add(Index:Integer;S,T:Single);
type TTex=record S,T:Single;end;TTexArray=array[0..MaxInt div 16-1]of TTex;PTexArray=^TTexArray;
var N:Integer;
begin Owned;VertexIndices.Add(Index);N:=TexCoords.Count;TexCoords.Count:=N+1;PTexArray(TexCoords.List)[N].S:=S;PTexArray(TexCoords.List)[N].T:=T;end;
constructor TModelNormalFaceGroup.CreateOwned(AOwner:TFaceGroups);
begin Owned;inherited Create;Owner:=AOwner;VertexIndices:=TModelIndices.Create;NormalIndices:=TModelIndices.Create;TexCoordIndices:=TModelIndices.Create;AOwner.Add(Self);end;
destructor TModelNormalFaceGroup.Destroy;
begin TexCoordIndices.Free;NormalIndices.Free;VertexIndices.Free;inherited;end;
procedure TModelNormalFaceGroup.Add(Vertex,Normal,TexCoord:Integer);
begin VertexIndices.Add(Vertex);NormalIndices.Add(Normal);TexCoordIndices.Add(TexCoord);end;
end.
