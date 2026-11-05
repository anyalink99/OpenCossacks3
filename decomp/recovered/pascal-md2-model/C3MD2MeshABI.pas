unit C3MD2MeshABI;
{ Native ABI declarations and explicit owned CPU models. No body or VMT from
  this unit is installed. Source object construction is fixture-only. }
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MeshNative,C3MeshGeometry;
type
 TMD2VectorList=class(TBaseList)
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
  property Capacity:Integer read FCapacity write SetCapacity;
 end;
 TMD2Indices=class(TIntegerList)
 public
  procedure SetCapacity(Value:Integer);override;
  property Capacity:Integer read FCapacity write SetCapacity;
 end;
 TMD2BaseMesh=class(TPersistentObject)
 public
  Name:AnsiString;FVertices,FNormals:TMD2VectorList;Visible:Boolean;
  Min,Max:TAffineVector;
  property Vertices:TMD2VectorList read FVertices;
  property Normals:TMD2VectorList read FNormals;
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
 TMD2Mesh=class(TMD2BaseMesh)
 public
  Owner:TMeshObjectList;TexCoords:TMD2VectorList;LightMapTexCoords:TTexPointList;
  Colors:TVectorList;FaceGroups:TFaceGroups;Mode:TMeshObjectMode;Options:Byte;
  ArraysDeclared,LightMapEnabled:Boolean;LastLightMap:Integer;ExtraUV:TList;
  PrimaryUV,SecondaryUV,Cache:Integer;NativeFlag:Boolean;
  constructor CreateOwned(AOwner:TMeshObjectList);
  constructor Create;override;destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure Clear;override;procedure Translate(const Delta:TAffineVector);override;
 end;
 TMD2FaceGroup=class(TFGVertexIndexList)
 public
  TexCoords:TMD2VectorList;
  constructor CreateOwned(AOwner:TFaceGroups);
  destructor Destroy;override;
  procedure Add(Index:Integer;S,T:Single);
 end;
implementation
type TStaticWriter=procedure(Instance:Pointer;Writer:TVirtualWriter);
     TStaticReader=procedure(Instance:Pointer;Reader:TVirtualReader);
procedure Owned;
begin if not FixtureMode then raise Exception.Create('MD2 native service requires owned fixture');end;
constructor TMD2VectorList.Create;begin Owned;inherited Create;FItemSize:=12;end;
destructor TMD2VectorList.Destroy;begin FreeMem(List);inherited;end;
procedure TMD2VectorList.SetCapacity(Value:Integer);
begin Owned;if Value<FCount then raise ERangeError.Create('Fixture capacity');ReallocMem(List,Value*FItemSize);FCapacity:=Value;end;
procedure TMD2VectorList.Assign(Source:TPersistent);var Other:TMD2VectorList;
begin Owned;Other:=TMD2VectorList(Source);Count:=Other.Count;if Count>0 then Move(Other.List^,List^,Count*FItemSize);end;
function TMD2VectorList.Add(const Value:TAffineVector):Integer;
begin Owned;Result:=Count;Count:=Count+1;List[Result]:=Value;end;
procedure TMD2VectorList.Lerp(const A,B:TBaseList;Factor:Single);var I,K:Integer;
begin Owned;Count:=A.Count;for I:=0 to Count-1 do for K:=0 to 2 do List[I][K]:=TMD2VectorList(A).List[I][K]+(TMD2VectorList(B).List[I][K]-TMD2VectorList(A).List[I][K])*Factor;end;
procedure TMD2VectorList.Normalize;var I:Integer;
begin Owned;for I:=0 to Count-1 do NormalizeVector(List[I]);end;
procedure TMD2VectorList.Translate(const Delta:TAffineVector);var I:Integer;
begin Owned;for I:=0 to Count-1 do AddVector(List[I],Delta);end;
procedure TMD2VectorList.GetExtents(var Min,Max:TAffineVector);var I,K:Integer;
begin Owned;FillChar(Min,SizeOf(Min),0);Max:=Min;if Count=0 then Exit;Min:=List[0];Max:=List[0];for I:=1 to Count-1 do for K:=0 to 2 do begin if List[I][K]<Min[K]then Min[K]:=List[I][K];if List[I][K]>Max[K]then Max[K]:=List[I][K];end;end;
function TMD2VectorList.Sum:TAffineVector;var I:Integer;
begin Owned;FillChar(Result,SizeOf(Result),0);for I:=0 to Count-1 do AddVector(Result,List[I]);end;
procedure TMD2VectorList.WriteToFiler(Writer:TVirtualWriter);
begin Owned;if Assigned(FilerHook)then FilerHook(False,Self,Writer);end;
procedure TMD2VectorList.ReadFromFiler(Reader:TVirtualReader);
begin Owned;if Assigned(FilerHook)then FilerHook(True,Self,Reader);end;
procedure TMD2Indices.SetCapacity(Value:Integer);
begin Owned;if Value<FCount then raise ERangeError.Create('Fixture capacity');ReallocMem(List,Value*4);FCapacity:=Value;end;
constructor TMD2BaseMesh.Create;
begin Owned;inherited Create;FVertices:=TMD2VectorList.Create;FNormals:=TMD2VectorList.Create;Visible:=True;end;
destructor TMD2BaseMesh.Destroy;begin Normals.Free;Vertices.Free;inherited;end;
procedure TMD2BaseMesh.WriteToFiler(Writer:TVirtualWriter);var Entry:TStaticWriter;
begin Owned;Entry:=TStaticWriter(@TBaseMeshObject.WriteToFiler);Entry(Self,Writer);end;
procedure TMD2BaseMesh.ReadFromFiler(Reader:TVirtualReader);var Entry:TStaticReader;
begin Owned;Entry:=TStaticReader(@TBaseMeshObject.ReadFromFiler);Entry(Self,Reader);end;
procedure TMD2BaseMesh.Clear;begin Owned;Vertices.Clear;Normals.Clear;end;
procedure TMD2BaseMesh.GetExtents(var A,B:TAffineVector);begin Owned;Vertices.GetExtents(A,B);end;
procedure TMD2BaseMesh.EnsureExtents;begin Owned;GetExtents(Min,Max);end;
procedure TMD2BaseMesh.ContributeToBarycenter(var Sum:TAffineVector;var N:Integer);
begin Owned;AddVector(Sum,Vertices.Sum);Inc(N,Vertices.Count);end;
procedure TMD2BaseMesh.Translate(const Delta:TAffineVector);begin Owned;Vertices.Translate(Delta);end;
function TMD2BaseMesh.ExtractTriangles(TexCoords,Normals:TAffineVectorList):TAffineVectorList;
begin Owned;raise Exception.Create('Unmodeled extraction');Result:=nil;end;
procedure TMD2BaseMesh.BuildNormals(VertexIndices:TIntegerList;Mode:TMeshObjectMode;NormalIndices:TIntegerList);
begin Owned;TBaseMeshObject(Self).BuildNormals(VertexIndices,Mode,NormalIndices);end;
constructor TMD2Mesh.CreateOwned(AOwner:TMeshObjectList);
begin Owned;Create;Owner:=AOwner;if Assigned(Owner)then Owner.Add(Self);end;
constructor TMD2Mesh.Create;
begin Owned;inherited Create;TexCoords:=TMD2VectorList.Create;LightMapTexCoords:=TTexPointList.Create;Colors:=TVectorList.Create;FaceGroups:=TFaceGroups.CreateOwned(Self);ExtraUV:=TList.Create;end;
destructor TMD2Mesh.Destroy;var I:Integer;
begin
 for I:=0 to FaceGroups.Count-1 do FaceGroups.List[I].Free;
 ExtraUV.Free;FaceGroups.Free;Colors.Free;LightMapTexCoords.Free;TexCoords.Free;
 if Assigned(Owner)then Owner.Remove(Self);inherited;
end;
procedure TMD2Mesh.WriteToFiler(Writer:TVirtualWriter);var Entry:TStaticWriter;
begin Owned;Entry:=TStaticWriter(@TMeshObject.WriteToFiler);Entry(Self,Writer);end;
procedure TMD2Mesh.ReadFromFiler(Reader:TVirtualReader);var Entry:TStaticReader;
begin Owned;Entry:=TStaticReader(@TMeshObject.ReadFromFiler);Entry(Self,Reader);end;
procedure TMD2Mesh.Clear;var I:Integer;
begin Owned;for I:=0 to FaceGroups.Count-1 do FaceGroups.List[I].Free;FaceGroups.Clear;inherited;end;
procedure TMD2Mesh.Translate(const Delta:TAffineVector);begin Owned;inherited;end;
constructor TMD2FaceGroup.CreateOwned(AOwner:TFaceGroups);
begin Owned;inherited Create;Owner:=AOwner;VertexIndices:=TMD2Indices.Create;TexCoords:=TMD2VectorList.Create;TexCoords.FItemSize:=8;AOwner.Add(Self);end;
destructor TMD2FaceGroup.Destroy;begin TexCoords.Free;VertexIndices.Free;inherited;end;
procedure TMD2FaceGroup.Add(Index:Integer;S,T:Single);
type TTex=record S,T:Single;end;TTexArray=array[0..MaxInt div 16-1]of TTex;PTexArray=^TTexArray;
var N:Integer;
begin Owned;VertexIndices.Add(Index);N:=TexCoords.Count;TexCoords.Count:=N+1;PTexArray(TexCoords.List)[N].S:=S;PTexArray(TexCoords.List)[N].T:=T;end;
end.
