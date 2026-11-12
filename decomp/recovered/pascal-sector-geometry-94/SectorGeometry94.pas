unit SectorGeometry94;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TVector2=record X,Y:Single;end;
 TVector3=record X,Y,Z:Single;end;
 TVector4=record X,Y,Z,W:Single;end;
 TUVQuad=packed array[0..3]of TVector2;
 TSourceVertex=record Position:TVector3;Color:TVector4;UV:TVector2;Normal:TVector3;end;
 TSourceRow=array[0..65535]of TSourceVertex;PSourceRow=^TSourceRow;
 TVertex=record Position:TVector4;Color:TVector4;Normal:TVector3;end;
 TVertexArray=array of TVertex;
 TQuad=record Indices:array[0..3]of Integer;UV,UV2:TUVQuad;end;
 TQuadArray=array of TQuad;
 TFaceBucket=record Material:Integer;Flag:Boolean;Gap005:array[0..2]of Byte;Quads:TQuadArray;Count:Integer;end;
 TFaceBucketArray=array of TFaceBucket;
 TFaceDescription=record Material:Integer;Flag:Boolean;UV,UV2:TUVQuad;end;
 TFaceDescriptions=array[0..3]of TFaceDescription;
 TFaceQuery=procedure(var Faces:TFaceDescriptions;var Count:Byte;X,Y:Single)of object;
 TSector94=class;
 TNativeList94=class(TObject)
  Gap004:array[0..$13]of Byte;OwnsObjects:Boolean;Gap019:array[0..2]of Byte;
  constructor Create;
  function Add(Item:TObject):Integer;
  function Get(Index:Integer):TObject;
 end;
 TNativeDisplayList94=class(TObject)
  Gap004:array[0..3]of Byte;Handle:Cardinal;
  constructor Create;
 end;
 TFaceGroup94=class(TObject)
  Material:Integer;DisplayList:TNativeDisplayList94;Sector:TSector94;
  constructor Create;
 end;
 TMaterialCollection94=class(TObject)function GetCount:Integer;end;
 TTerrainLibrary94=class(TObject)Gap004:array[0..$2F]of Byte;Materials:TMaterialCollection94;end;
 THeightField94=class(TObject)Gap004:array[0..$A7]of Byte;LibraryRef:TTerrainLibrary94;end;
 TBuildContext94=class(TObject)
  Gap004:array[0..$3B]of Byte;OnFaceQuery:TFaceQuery;Gap048:array[0..7]of Byte;
  Faces:TFaceDescriptions;Gap170:array[0..$47]of Byte;
  Vertices:TVertexArray;VertexCount:Integer;Buckets:TFaceBucketArray;BucketCount:Integer;Owner:THeightField94;
  procedure AppendVertex(Value:TSourceVertex);
  procedure AppendQuad(Value:TQuad;Material:Integer;Flag:Boolean);
  procedure Query(var Count:Byte;X,Y:Single);
 end;
 TSector94=class(TObject)
  MinX,MinY,MaxX,MaxY:Single;Columns,Rows:Integer;
  Groups:TNativeList94;DisplayList:TNativeDisplayList94;Dirty:Boolean;Gap025:array[0..2]of Byte;
  Triangles,VertexCount:Integer;
  constructor Create;
  function AddGroup:TFaceGroup94;
  function GetGroup(Index:Integer):TFaceGroup94;
  function ListHandle:Cardinal;
  procedure Stitch(Count:Integer;Current,Previous:PSourceRow;Info:TBuildContext94);
 end;
procedure InitVector4(var V:TVector4;X,Y,Z,W:Single);
implementation
constructor TNativeList94.Create;begin raise Exception.Create('Retained TPersistentObjectList allocation');end;
function TNativeList94.Add(Item:TObject):Integer;begin raise Exception.Create('Retained native list Add');end;
function TNativeList94.Get(Index:Integer):TObject;begin raise Exception.Create('Retained native list Get');end;
constructor TNativeDisplayList94.Create;begin raise Exception.Create('Retained TOSWListHandle allocation');end;
function TMaterialCollection94.GetCount:Integer;begin raise Exception.Create('Retained material collection count');end;
procedure InitVector4(var V:TVector4;X,Y,Z,W:Single);begin raise Exception.Create('Retained vector initialization');end;
constructor TFaceGroup94.Create;
begin Material:=-1;DisplayList:=nil;Sector:=nil;end;
constructor TSector94.Create;
begin
 Groups:=TNativeList94.Create;Groups.OwnsObjects:=False;
 DisplayList:=nil;Dirty:=True;MinX:=0;MinY:=0;MaxX:=0;MaxY:=0;Columns:=0;Rows:=0;Triangles:=0;VertexCount:=0;
end;
function TSector94.AddGroup:TFaceGroup94;
begin Result:=TFaceGroup94.Create;Result.Sector:=Self;Groups.Add(Result);end;
function TSector94.GetGroup(Index:Integer):TFaceGroup94;
begin Result:=TFaceGroup94(Groups.Get(Index));end;
function TSector94.ListHandle:Cardinal;
begin if DisplayList=nil then DisplayList:=TNativeDisplayList94.Create;Result:=DisplayList.Handle;end;
procedure TBuildContext94.AppendVertex(Value:TSourceVertex);
begin
 Inc(VertexCount);if Length(Vertices)<VertexCount then SetLength(Vertices,VertexCount+100);
 InitVector4(Vertices[VertexCount-1].Position,Value.Position.X,Value.Position.Y,Value.Position.Z,1);
 Vertices[VertexCount-1].Color:=Value.Color;Vertices[VertexCount-1].Normal:=Value.Normal;
end;
procedure TBuildContext94.AppendQuad(Value:TQuad;Material:Integer;Flag:Boolean);
var I:Integer;
begin
 if Material<Owner.LibraryRef.Materials.GetCount then begin
  Inc(Buckets[Material].Count);
  if Length(Buckets[Material].Quads)<Buckets[Material].Count then SetLength(Buckets[Material].Quads,Buckets[Material].Count);
  Buckets[Material].Flag:=Flag;
  for I:=0 to 3 do begin
   Buckets[Material].Quads[Buckets[Material].Count-1].Indices[I]:=Value.Indices[I];
   Buckets[Material].Quads[Buckets[Material].Count-1].UV[I]:=Value.UV[I];
   Buckets[Material].Quads[Buckets[Material].Count-1].UV2[I]:=Value.UV2[I];
  end;
 end;
end;
procedure TBuildContext94.Query(var Count:Byte;X,Y:Single);
begin OnFaceQuery(Faces,Count,X,Y);end;
procedure TSector94.Stitch(Count:Integer;Current,Previous:PSourceRow;Info:TBuildContext94);
var I,J:Integer;N:Byte;Quad:TQuad;
begin
 Info.AppendVertex(Previous[1]);Info.AppendVertex(Current[1]);
 for I:=2 to Count do begin
  Info.Query(N,Previous[I-1].Position.X,Previous[I].Position.Y);
  Info.AppendVertex(Previous[I]);Info.AppendVertex(Current[I]);
  for J:=0 to N-1 do begin
   Quad.Indices[0]:=Info.VertexCount-4;Quad.Indices[1]:=Info.VertexCount-2;
   Quad.Indices[2]:=Info.VertexCount-1;Quad.Indices[3]:=Info.VertexCount-3;
   Quad.UV:=Info.Faces[J].UV;Quad.UV2:=Info.Faces[J].UV2;
   Info.AppendQuad(Quad,Info.Faces[J].Material,Info.Faces[J].Flag);
  end;
 end;
end;
end.
