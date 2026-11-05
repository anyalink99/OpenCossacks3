unit C3ImportNative;
{ Borrowed native views plus explicit CPU-only service models.
  None of these implementations or VMTs is installed or credited. }
{$C-}{$ALIGN ON}{$R-}
interface
uses Classes,SysUtils,C3File3DS,C3Types3DS,C3MeshNative,C3MeshGeometry;
type
 TTexPoint=record U,V:Single;end;PTexPoint=^TTexPoint;
 TDataFileCapability=(dfcRead,dfcWrite);TDataFileCapabilities=set of TDataFileCapability;
 TNormalsOrientation=(mnoDefault,mnoInvert);
 TImportOwner=class(TPersistent)
 public
  NativePrefix:array[0..167]of Byte;MaterialLibrary:Pointer;
  NativeTail:array[0..21]of Byte;IgnoreMissingTextures:Boolean;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure V38;virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;
  procedure V4C;virtual;abstract;
  procedure V50;virtual;abstract;
  procedure V54;virtual;abstract;
  procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;
  procedure V60;virtual;abstract;
  procedure V64;virtual;abstract;
  procedure V68;virtual;abstract;
  procedure V6C;virtual;abstract;
  procedure V70;virtual;abstract;
  procedure V74;virtual;abstract;
  procedure V78;virtual;abstract;
  procedure V7C;virtual;abstract;
  procedure V80;virtual;abstract;
  procedure V84;virtual;abstract;
  procedure V88;virtual;abstract;
  procedure V8C;virtual;abstract;
  procedure V90;virtual;abstract;
  procedure V94;virtual;abstract;
  procedure V98;virtual;abstract;
  procedure V9C;virtual;abstract;
  procedure VA0;virtual;abstract;
  procedure VA4;virtual;abstract;
  procedure VA8;virtual;abstract;
  procedure VAC;virtual;abstract;
  procedure VB0;virtual;abstract;
  procedure VB4;virtual;abstract;
  procedure VB8;virtual;abstract;
  function GetMeshObjects:TMeshObjectList;virtual;abstract;
  property MeshObjects:TMeshObjectList read GetMeshObjects;
 end;
 TImportDataFile=class(TPersistent)
 public
  FOwner:TPersistent;FResourceName:AnsiString;
  function GetOwner:TPersistent;override;
  constructor Create(AOwner:TPersistent);virtual;
  class function Capabilities:TDataFileCapabilities;virtual;
  function CreateCopy(AOwner:TPersistent):TImportDataFile;virtual;abstract;
  procedure LoadFromFile(const Name:AnsiString);virtual;abstract;
  procedure SaveToFile(const Name:AnsiString);virtual;abstract;
  procedure LoadFromStream(aStream:TStream);virtual;abstract;
  procedure SaveToStream(aStream:TStream);virtual;abstract;
 end;
 TImportVectorFile=class(TImportDataFile)
 public
  NormalsOrientation:TNormalsOrientation;NativePadding:array[0..2]of Byte;NativeReserved10:Cardinal;
  function OwnerMesh:TImportOwner;
  property Owner:TImportOwner read OwnerMesh;
  procedure SetNormalsOrientation(const Value:TNormalsOrientation);virtual;abstract;
 end;
 TImportList=class(TAffineVectorList)
 public procedure AddNulls(N:Integer);function AddTex(const Value:TTexPoint):Integer;
 end;
 TImportNormalizer=class(TBaseList)
 public
  List:PVectorArray;
  procedure GetExtents(var Min,Max:TAffineVector);virtual;abstract;
  function Sum:TAffineVector;virtual;abstract;
  procedure Normalize;virtual;abstract;
 end;
 TImportMesh=class(TMeshObject)
 public constructor CreateOwned(AOwner:TMeshObjectList);
 end;
 TImportGroup=class(TFGVertexIndexList)
 public constructor CreateOwned(AOwner:TFaceGroups);procedure Add(Index:Integer);
 end;
 TMaterialCallback=function(Reader:TImportVectorFile;Materials:TMaterialList;const Name:AnsiString):AnsiString;
var MaterialCallback:TMaterialCallback;
function MaterialBoundary(Reader:TImportVectorFile;Materials:TMaterialList;const Name:AnsiString):AnsiString;
function IsVertexMarked(P:Pointer;Index:Integer):Boolean;
function MarkVertex(P:Pointer;Index:Integer):Boolean;
procedure StoreSmoothIndex(ThisIndex,SmoothingGroup,NewIndex:Cardinal;P:Pointer);
function GetSmoothIndex(ThisIndex,SmoothingGroup:Cardinal;P:Pointer):Integer;
procedure VectorSubtract(const A,B:TAffineVector;var Result:TAffineVector);
function VectorCrossProduct(const A,B:TAffineVector):TAffineVector;
function VectorAdd(const A,B:TAffineVector):TAffineVector;
implementation
type
 TFixtureList=class(TAffineVectorList)procedure SetCapacity(Value:Integer);override;procedure V4C;override;end;
 TWords=array[0..MaxInt div 8-1]of Cardinal;PWords=^TWords;
 TBytes=array[0..MaxInt div 2-1]of Byte;PBytes=^TBytes;
function TImportDataFile.GetOwner:TPersistent;begin Result:=FOwner;end;
constructor TImportDataFile.Create(AOwner:TPersistent);begin inherited Create;FOwner:=AOwner;end;
function TImportVectorFile.OwnerMesh:TImportOwner;begin Result:=TImportOwner(GetOwner);end;
class function TImportDataFile.Capabilities:TDataFileCapabilities;begin Result:=[dfcRead];end;
function MaterialBoundary(Reader:TImportVectorFile;Materials:TMaterialList;const Name:AnsiString):AnsiString;
begin if not Assigned(MaterialCallback)then raise Exception.Create('Explicit material fixture callback required');Result:=MaterialCallback(Reader,Materials,Name);end;
procedure TFixtureList.SetCapacity(Value:Integer);
begin if Value<Count then raise ERangeError.Create('Fixture capacity');ReallocMem(List,Value*12);FCapacity:=Value;end;
procedure TFixtureList.V4C;begin Normalize;end;
procedure TImportList.AddNulls(N:Integer);var Before:Integer;
begin Before:=Count;Count:=Count+N;FillChar(List[Before],N*12,0);end;
function TImportList.AddTex(const Value:TTexPoint):Integer;var V:TAffineVector;
begin V[0]:=Value.U;V[1]:=Value.V;V[2]:=0;Result:=Add(V);end;
constructor TImportMesh.CreateOwned(AOwner:TMeshObjectList);
begin inherited CreateOwned(AOwner);FVertices.Free;FVertices:=TFixtureList.Create;FNormals.Free;FNormals:=TFixtureList.Create;FTexCoords.Free;FTexCoords:=TFixtureList.Create;end;
constructor TImportGroup.CreateOwned(AOwner:TFaceGroups);
begin inherited Create;Owner:=AOwner;VertexIndices:=TIntegerList.Create;AOwner.Add(Self);end;
procedure TImportGroup.Add(Index:Integer);begin VertexIndices.Add(Index);end;
function IsVertexMarked(P:Pointer;Index:Integer):Boolean;
begin Result:=(PBytes(P)[Index shr 3]and(Byte(1 shl(Index and 7))))<>0;end;
function MarkVertex(P:Pointer;Index:Integer):Boolean;
begin Result:=IsVertexMarked(P,Index);PBytes(P)[Index shr 3]:=PBytes(P)[Index shr 3]or Byte(1 shl(Index and 7));end;
function GroupBit(Value:Cardinal):Integer;
begin Result:=0;if Value=0 then raise Exception.Create('Zero smoothing group has no defined index');while(Value and 1)=0 do begin Inc(Result);Value:=Value shr 1;end;end;
procedure StoreSmoothIndex(ThisIndex,SmoothingGroup,NewIndex:Cardinal;P:Pointer);
begin PWords(P)[ThisIndex*32+Cardinal(GroupBit(SmoothingGroup))]:=NewIndex;end;
function GetSmoothIndex(ThisIndex,SmoothingGroup:Cardinal;P:Pointer):Integer;
begin Result:=Integer(PWords(P)[ThisIndex*32+Cardinal(GroupBit(SmoothingGroup))]);end;
procedure VectorSubtract(const A,B:TAffineVector;var Result:TAffineVector);var I:Integer;
begin for I:=0 to 2 do Result[I]:=A[I]-B[I];end;
function VectorCrossProduct(const A,B:TAffineVector):TAffineVector;
begin Result[0]:=A[1]*B[2]-A[2]*B[1];Result[1]:=A[2]*B[0]-A[0]*B[2];Result[2]:=A[0]*B[1]-A[1]*B[0];end;
function VectorAdd(const A,B:TAffineVector):TAffineVector;var I:Integer;
begin for I:=0 to 2 do Result[I]:=A[I]+B[I];end;
end.
