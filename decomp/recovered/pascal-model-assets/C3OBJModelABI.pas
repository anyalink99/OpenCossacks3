unit C3OBJModelABI;
{ Explicit retained native services and CPU models, never installed or credited. }
interface
uses Classes,SysUtils,C3MeshNative,C3MeshGeometry,C3ModelMeshABI,C3ImportNative;
type
 TObjDataFile=class(TPersistent)
 public
  FOwner:TPersistent;FResourceName:AnsiString;
  function GetOwner:TPersistent;override;
  constructor Create(AOwner:TPersistent);virtual;
  class function Capabilities:TDataFileCapabilities;virtual;
  function CreateCopy(AOwner:TPersistent):TObjDataFile;virtual;abstract;
  procedure LoadFromFile(const Name:AnsiString);virtual;abstract;
  procedure SaveToFile(const Name:AnsiString);virtual;abstract;
  procedure LoadFromStream(Stream:TStream);virtual;abstract;
  procedure Native24;virtual;abstract;
  procedure SaveToStream(Stream:TStream);virtual;abstract;
 end;
 TObjVectorFile=class(TObjDataFile)
 public
  NormalsOrientation:TNormalsOrientation;NativePadding:array[0..2]of Byte;NativeReserved10:Cardinal;
  function OwnerMesh:TImportOwner;
  property Owner:TImportOwner read OwnerMesh;
  procedure SetNormalsOrientation(const Value:TNormalsOrientation);virtual;abstract;
 end;
 TObjFG=class(TPersistentObject)
 public
  Owner:TFaceGroups;MaterialName:String;MaterialCache:TMeshMaterial;Native14,Native18:Cardinal;
  constructor CreateOwned(AOwner:TFaceGroups);virtual;abstract;
  procedure BuildList(var RCI:TRenderContextInfo);virtual;abstract;
  procedure AddToTriangles(Vertices,TexCoords,Normals:TModelVectorList);virtual;abstract;
  function TriangleCount:Integer;virtual;abstract;
  procedure V50;virtual;abstract;procedure V54;virtual;abstract;procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;procedure V60;virtual;abstract;procedure V64;virtual;abstract;
  procedure V68;virtual;abstract;procedure V6C;virtual;abstract;procedure V70;virtual;abstract;
 end;
 TObjIndexFG=class(TObjFG)
 public VertexIndices:TModelIndices;NativeMode:TFaceGroupMode;
 end;
 TObjNormalFG=class(TObjIndexFG)
 public
  NormalIndices,TexCoordIndices:TModelIndices;
  constructor CreateOwned(AOwner:TFaceGroups);override;
  destructor Destroy;override;
  procedure Add(Vertex,Normal,TexCoord:Integer);
 end;
type TVList=class(TModelVectorList) public
 function Add(X,Y,Z:Single):Integer;overload;
 procedure Add(const A,B,C:TAffineVector);overload;
end;
const GL_POLYGON=9;GL_LINES=1;GL_TRIANGLE_STRIP=5;
procedure glBegin(Mode:Cardinal);stdcall;procedure glEnd;stdcall;
procedure glNormal3fv(P:Pointer);stdcall;procedure glTexCoord2fv(P:Pointer);stdcall;
type TTexCoordProc=procedure(P:Pointer);stdcall;
var xglTexCoord2fv:TTexCoordProc;
procedure EnableOBJGLFixture;
procedure FixtureTexCoord2fv(P:Pointer);stdcall;procedure glVertex3fv(P:Pointer);stdcall;
function VectorAdd(const A,B:TAffineVector):TAffineVector;
function VectorScale(const A:TAffineVector;S:Single):TAffineVector;
function PlaneNormal(const A,B,C:TAffineVector):TAffineVector;
procedure ConvertIndexedStrip(V:TModelVectorList;Indices:TIntegerList;Dest:TModelVectorList);
procedure SortByMaterial(G:TFaceGroups);
type TMaterialService=function(Reader:TImportVectorFile;const LibraryName,MaterialName:String):String;
var OnMaterialService:TMaterialService;
function MaterialService(Reader:TImportVectorFile;const LibraryName,MaterialName:String):String;
implementation
uses C3MeshGL;
function TObjDataFile.GetOwner:TPersistent;begin Result:=FOwner;end;
constructor TObjDataFile.Create(AOwner:TPersistent);begin inherited Create;FOwner:=AOwner;end;
class function TObjDataFile.Capabilities:TDataFileCapabilities;begin Result:=[dfcRead,dfcWrite];end;
function TObjVectorFile.OwnerMesh:TImportOwner;begin Result:=TImportOwner(GetOwner);end;
constructor TObjNormalFG.CreateOwned(AOwner:TFaceGroups);
begin if not FixtureMode then raise Exception.Create('OBJ native allocation requires owned CPU fixture');
 inherited Create;Owner:=AOwner;VertexIndices:=TModelIndices.Create;NormalIndices:=TModelIndices.Create;TexCoordIndices:=TModelIndices.Create;AOwner.Add(Self);end;
destructor TObjNormalFG.Destroy;begin TexCoordIndices.Free;NormalIndices.Free;VertexIndices.Free;inherited;end;
procedure TObjNormalFG.Add(Vertex,Normal,TexCoord:Integer);begin VertexIndices.Add(Vertex);NormalIndices.Add(Normal);TexCoordIndices.Add(TexCoord);end;
function TVList.Add(X,Y,Z:Single):Integer;var V:TAffineVector;begin V[0]:=X;V[1]:=Y;V[2]:=Z;Result:=inherited Add(V);end;
procedure TVList.Add(const A,B,C:TAffineVector);begin inherited Add(A);inherited Add(B);inherited Add(C);end;
procedure CallGL(Op:Integer;P:Pointer);begin if not Assigned(FixtureHook)then raise Exception.Create('OBJ retained GL service requires fixture');FixtureHook(Op,0,0,0,P);end;
procedure glBegin(Mode:Cardinal);begin if not Assigned(FixtureHook)then raise Exception.Create('OBJ retained GL service requires fixture');FixtureHook(30,Mode,0,0,nil);end;
procedure glEnd;begin CallGL(31,nil);end;
procedure glNormal3fv(P:Pointer);begin CallGL(32,P);end;
procedure glTexCoord2fv(P:Pointer);begin CallGL(33,P);end;
procedure FixtureTexCoord2fv(P:Pointer);begin CallGL(34,P);end;
procedure EnableOBJGLFixture;begin xglTexCoord2fv:=FixtureTexCoord2fv;end;
procedure glVertex3fv(P:Pointer);begin CallGL(35,P);end;
function VectorAdd(const A,B:TAffineVector):TAffineVector;var I:Integer;begin for I:=0 to 2 do Result[I]:=A[I]+B[I];end;
function VectorScale(const A:TAffineVector;S:Single):TAffineVector;var I:Integer;begin for I:=0 to 2 do Result[I]:=A[I]*S;end;
function PlaneNormal(const A,B,C:TAffineVector):TAffineVector;begin C3MeshNative.CalcPlaneNormal(A,B,C,Result);end;
procedure ConvertIndexedStrip(V:TModelVectorList;Indices:TIntegerList;Dest:TModelVectorList);var I:Integer;
begin for I:=0 to Indices.Count-3 do begin Dest.Add(V[Indices[I]]);if I and 1=0 then begin Dest.Add(V[Indices[I+1]]);Dest.Add(V[Indices[I+2]]);end else begin Dest.Add(V[Indices[I+2]]);Dest.Add(V[Indices[I+1]]);end;end;end;
procedure SortByMaterial(G:TFaceGroups);var I,J:Integer;T:TObject;begin for I:=0 to G.Count-1 do for J:=I+1 to G.Count-1 do if CompareStr(TFaceGroup(G.List[I]).MaterialName,TFaceGroup(G.List[J]).MaterialName)>0 then begin T:=G.List[I];G.List[I]:=G.List[J];G.List[J]:=T;end;end;
function MaterialService(Reader:TImportVectorFile;const LibraryName,MaterialName:String):String;
begin if not Assigned(OnMaterialService)then raise Exception.Create('OBJ retained material service requires explicit callback');Result:=OnMaterialService(Reader,LibraryName,MaterialName);end;
end.
