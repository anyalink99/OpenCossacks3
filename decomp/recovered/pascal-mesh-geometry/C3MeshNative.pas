unit C3MeshNative;
{ Native boundary declarations. These carrier models are never installed. }
{$C-}
interface
uses Classes,SysUtils;
type
 TAffineVector=array[0..2]of Single;PAffineVector=^TAffineVector;
 TVector=array[0..3]of Single;
 TVector4Array=array[0..MaxInt div 32-1]of TVector;PVector4Array=^TVector4Array;
 TVectorArray=array[0..MaxInt div 16-1]of TAffineVector;PVectorArray=^TVectorArray;
 TIntegerArray=array[0..MaxInt div 8-1]of Integer;PIntegerArray=^TIntegerArray;
 TObjectArray=array[0..MaxInt div 8-1]of TObject;PObjectArray=^TObjectArray;
 TVirtualWriter=class
  Stream:TStream;
  constructor Create(AStream:TStream);virtual;
  procedure Write(const Buffer;Count:Integer);virtual;abstract;
  procedure WriteInteger(Value:Integer);virtual;abstract;
  procedure WriteBoolean(Value:Boolean);virtual;abstract;
  procedure WriteString(const Value:AnsiString);virtual;abstract;
 end;
 TVirtualReader=class
  Stream:TStream;
  constructor Create(AStream:TStream);virtual;
  procedure Read(var Buffer;Count:Integer);virtual;abstract;
  function NextValue:Integer;virtual;abstract;
  function ReadInteger:Integer;virtual;abstract;
  function ReadBoolean:Boolean;virtual;abstract;
  function ReadString:AnsiString;virtual;abstract;
 end;
 TPersistentObject=class(TPersistent)
 public
  NativeInterfaceSlot:Pointer;
  constructor Create;virtual;
  destructor Destroy;override;
  function Clone:TPersistentObject;virtual;
  procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure WriteToFiler(Writer:TVirtualWriter);virtual;
  procedure ReadFromFiler(Reader:TVirtualReader);virtual;
  procedure V28;virtual;abstract;procedure V2C;virtual;abstract;procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
  procedure RaiseFilerException(Version:Integer);
 end;
 TPersistentObjectList=class(TPersistentObject)
 public
  List:PObjectArray;Count,Capacity,Growth:Integer;NativeFlag:Boolean;
  procedure Error;virtual;abstract;procedure AfterReader;virtual;abstract;
  destructor Destroy;override;
  procedure Clear;virtual;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure Notify;virtual;abstract;
  function Add(Item:TObject):Integer;
  function Remove(Item:TObject):Integer;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
 TBaseList=class(TPersistentObject)
 public
  FCount,FCapacity,FGrowth,FItemSize:Integer;Unknown18,Unknown1C,Unknown20:Cardinal;
  procedure SetCapacity(Value:Integer);virtual;abstract;
  procedure SetCount(Value:Integer);
  procedure Clear;
  property Count:Integer read FCount write SetCount;
 end;
 TAffineVectorList=class(TBaseList)
 public
  List:PVectorArray;
  procedure GetExtents(var Min,Max:TAffineVector);virtual;
  function Sum:TAffineVector;virtual;
  procedure V4C;virtual;abstract;
  procedure V50;virtual;abstract;procedure Translate(const Value:TAffineVector);virtual;
  procedure V58;virtual;abstract;procedure V5C;virtual;abstract;procedure V60;virtual;abstract;
  procedure V64;virtual;abstract;procedure V68;virtual;abstract;
  constructor Create;override;
  destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure Assign(Source:TPersistent);override;
  function Get(Index:Integer):TAffineVector;
  procedure SetItem(Index:Integer;const Value:TAffineVector);
  function Add(const Value:TAffineVector):Integer;overload;
  procedure Add(const Other:TAffineVectorList);overload;
  procedure TranslateItem(Index:Integer;const Value:TAffineVector);
  procedure Normalize;
  property Items[Index:Integer]:TAffineVector read Get write SetItem;default;
 end;
 TTexPointList=class(TBaseList)public List:Pointer;constructor Create;override;destructor Destroy;override;procedure WriteToFiler(Writer:TVirtualWriter);override;procedure ReadFromFiler(Reader:TVirtualReader);override;end;
 TVectorList=class(TBaseList)
 public
  List:PVector4Array;
  constructor Create;override;destructor Destroy;override;
  procedure Assign(Source:TPersistent);override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  function Get(Index:Integer):TVector;
  property Items[Index:Integer]:TVector read Get;default;
 end;
 TIntegerList=class(TBaseList)
 public
  List:PIntegerArray;
  constructor Create;override;
  destructor Destroy;override;
  function Get(Index:Integer):Integer;
  procedure Put(Index,Value:Integer);
  function Add(Value:Integer):Integer;
  procedure AddSerie(Start,Step,Number:Integer);
  property Items[Index:Integer]:Integer read Get write Put;default;
 end;
 TRenderContextInfo=packed record
  Unknown00:array[0..75]of Byte;MaterialLibrary:Pointer;
  Unknown50:array[0..15]of Byte;DrawState:Byte;Unknown61:array[0..160]of Byte;IgnoreMaterials:Boolean;
 end;
 TMeshMaterial=class
 public procedure PrepareBuildList;end;
 TFaceGroup=class(TPersistentObject)
 public
  Owner:Pointer;MaterialName:AnsiString;MaterialCache:TMeshMaterial;Unknown14,Unknown18:Cardinal;
  procedure V40;virtual;abstract;procedure V44;virtual;abstract;
  procedure Prepare;virtual;abstract;
  function TriangleCount:Integer;virtual;abstract;
  procedure V50;virtual;abstract;procedure V54;virtual;abstract;procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;procedure TriangleTexCoords(Index:Integer;var A,B,C:TAffineVector);virtual;abstract;
  procedure TriangleNormals(Index:Integer;var A,B,C:TAffineVector);virtual;abstract;
  procedure V68;virtual;abstract;procedure V6C;virtual;abstract;procedure V70;virtual;abstract;
 end;
 TFaceGroupMode=(fgmmTriangles,fgmmTriangleStrip,fgmmFlatTriangles,fgmmTriangleFan,fgmmQuads,fgmmQuadStrip,fgmmPolygon);
 TFGVertexIndexList=class(TFaceGroup)
 public
  VertexIndices:TIntegerList;Mode:TFaceGroupMode;
 end;
 TFaceGroups=class(TPersistentObjectList)
 public
  Owner:Pointer;
  constructor CreateOwned(AOwner:TObject);
  function Get(Index:Integer):TFaceGroup;
  procedure AddToTriangles(Vertices,TexCoords,Normals:TAffineVectorList);
  procedure PrepareMaterialLibraryCache(LibraryObject:TObject);
  procedure DropMaterialLibraryCache;
  property Items[Index:Integer]:TFaceGroup read Get;default;
 end;
procedure AddVector(var Dest:TAffineVector;const Value:TAffineVector);
procedure CalcPlaneNormal(const A,B,C:TAffineVector;var N:TAffineVector);
procedure NormalizeVector(var V:TAffineVector);
procedure ConvertStripToList(Source,Dest:TAffineVectorList);
function VectorLerp(const A,B:TAffineVector;Factor:Single):TAffineVector;
function VectorSubtract(const A,B:TAffineVector):TAffineVector;
function VectorNegate(const A:TAffineVector):TAffineVector;
function VectorDotProduct(const A,B:TAffineVector):Single;
function VectorNormalize(const A:TAffineVector):TAffineVector;
function VectorEquals(const A,B:TAffineVector):Boolean;
procedure SetVector(var Dest:TAffineVector;X,Y,Z:Single);
type TNativeFilerHook=procedure(IsRead:Boolean;Instance:TObject;Filer:TObject);
type TTrianglesFixtureHook=procedure(Instance:TFaceGroups;Vertices,TexCoords,Normals:TAffineVectorList);
var FixtureMode:Boolean;FilerHook:TNativeFilerHook;TrianglesHook:TTrianglesFixtureHook;
implementation
uses C3MeshSlots;
constructor TVirtualWriter.Create(AStream:TStream);begin inherited Create;Stream:=AStream;end;
constructor TVirtualReader.Create(AStream:TStream);begin inherited Create;Stream:=AStream;end;
procedure TMeshMaterial.PrepareBuildList;begin raise Exception.Create('Native material boundary');end;
procedure RequireFixture;begin if not FixtureMode then raise Exception.Create('Native mesh fixture boundary');end;
procedure Unavailable;begin raise Exception.Create('Native mesh boundary requires a fixture model');end;
constructor TPersistentObject.Create;begin inherited Create;end;
destructor TPersistentObject.Destroy;begin inherited;end;
function TPersistentObject.Clone:TPersistentObject;begin Unavailable;Result:=nil;end;
procedure TPersistentObject.WriteToFiler(Writer:TVirtualWriter);begin end;
procedure TPersistentObject.ReadFromFiler(Reader:TVirtualReader);begin end;
procedure TPersistentObject.RaiseFilerException(Version:Integer);begin raise Exception.CreateFmt('Archive version %d',[Version]);end;
destructor TPersistentObjectList.Destroy;begin FreeMem(List);inherited;end;
procedure TPersistentObjectList.Clear;begin RequireFixture;Count:=0;end;
procedure TPersistentObjectList.WriteToFiler(Writer:TVirtualWriter);begin RequireFixture;if Assigned(FilerHook)then FilerHook(False,Self,Writer);end;
procedure TPersistentObjectList.ReadFromFiler(Reader:TVirtualReader);begin RequireFixture;if Assigned(FilerHook)then FilerHook(True,Self,Reader);end;
function TPersistentObjectList.Add(Item:TObject):Integer;
begin RequireFixture;Result:=Count;if Count=Capacity then begin Capacity:=Capacity+8;ReallocMem(List,Capacity*4);end;List[Count]:=Item;Inc(Count);end;
function TPersistentObjectList.Remove(Item:TObject):Integer;
var I:Integer;begin RequireFixture;Result:=-1;for I:=0 to Count-1 do if List[I]=Item then begin Result:=I;Dec(Count);Move(List[I+1],List[I],(Count-I)*4);Break;end;end;
procedure TBaseList.SetCount(Value:Integer);
var Old:Integer;
begin RequireFixture;if Value<0 then raise ERangeError.Create('Negative fixture count');
 if Value>FCapacity then begin Old:=FCapacity;ReallocMem(TAffineVectorList(Self).List,Value*FItemSize);
 FillChar(PByteArray(TAffineVectorList(Self).List)[Old*FItemSize],(Value-Old)*FItemSize,0);FCapacity:=Value;end;FCount:=Value;end;
procedure TBaseList.Clear;begin RequireFixture;FCount:=0;end;
constructor TAffineVectorList.Create;begin inherited Create;FItemSize:=12;end;
constructor TTexPointList.Create;begin inherited Create;FItemSize:=8;end;
constructor TVectorList.Create;begin inherited Create;FItemSize:=16;end;
destructor TVectorList.Destroy;begin FreeMem(List);inherited;end;
function TVectorList.Get(Index:Integer):TVector;begin Result:=List[Index];end;
procedure TVectorList.Assign(Source:TPersistent);var Other:TVectorList;
begin RequireFixture;Other:=TVectorList(Source);Count:=Other.Count;Move(Other.List^,List^,Count*16);end;
procedure TVectorList.WriteToFiler(Writer:TVirtualWriter);begin RequireFixture;if Assigned(FilerHook)then FilerHook(False,Self,Writer);end;
procedure TVectorList.ReadFromFiler(Reader:TVirtualReader);begin RequireFixture;if Assigned(FilerHook)then FilerHook(True,Self,Reader);end;
destructor TTexPointList.Destroy;begin FreeMem(List);inherited;end;
procedure TTexPointList.WriteToFiler(Writer:TVirtualWriter);begin RequireFixture;if Assigned(FilerHook)then FilerHook(False,Self,Writer);end;
procedure TTexPointList.ReadFromFiler(Reader:TVirtualReader);begin RequireFixture;if Assigned(FilerHook)then FilerHook(True,Self,Reader);end;
procedure TAffineVectorList.WriteToFiler(Writer:TVirtualWriter);begin RequireFixture;if Assigned(FilerHook)then FilerHook(False,Self,Writer);end;
procedure TAffineVectorList.ReadFromFiler(Reader:TVirtualReader);begin RequireFixture;if Assigned(FilerHook)then FilerHook(True,Self,Reader);end;
destructor TAffineVectorList.Destroy;begin FreeMem(List);inherited;end;
procedure TAffineVectorList.Assign(Source:TPersistent);var Other:TAffineVectorList;
begin RequireFixture;Other:=TAffineVectorList(Source);Count:=Other.Count;Move(Other.List^,List^,Count*FItemSize);end;
function TAffineVectorList.Sum:TAffineVector;var I:Integer;
begin RequireFixture;Result:=NullVector;for I:=0 to Count-1 do AddVector(Result,List[I]);end;
procedure TAffineVectorList.GetExtents(var Min,Max:TAffineVector);var I,K:Integer;
begin RequireFixture;Min:=NullVector;Max:=NullVector;if Count=0 then Exit;Min:=List[0];Max:=List[0];
for I:=1 to Count-1 do for K:=0 to 2 do begin if List[I][K]<Min[K]then Min[K]:=List[I][K];if List[I][K]>Max[K]then Max[K]:=List[I][K];end;end;
procedure TAffineVectorList.Normalize;var I:Integer;begin RequireFixture;for I:=0 to Count-1 do NormalizeVector(List[I]);end;
function TAffineVectorList.Get(Index:Integer):TAffineVector;begin Result:=List[Index];end;
procedure TAffineVectorList.SetItem(Index:Integer;const Value:TAffineVector);begin List[Index]:=Value;end;
function TAffineVectorList.Add(const Value:TAffineVector):Integer;begin RequireFixture;Result:=Count;Count:=Count+1;List[Result]:=Value;end;
procedure TAffineVectorList.Add(const Other:TAffineVectorList);var N:Integer;begin RequireFixture;N:=Count;Count:=Count+Other.Count;Move(Other.List^,List[N],Other.Count*FItemSize);end;
procedure TAffineVectorList.TranslateItem(Index:Integer;const Value:TAffineVector);begin AddVector(List[Index],Value);end;
procedure TAffineVectorList.Translate(const Value:TAffineVector);var I:Integer;begin RequireFixture;for I:=0 to Count-1 do AddVector(List[I],Value);end;
constructor TIntegerList.Create;begin inherited;FItemSize:=4;end;
destructor TIntegerList.Destroy;begin FreeMem(List);inherited;end;
function TIntegerList.Get(Index:Integer):Integer;begin Result:=List[Index];end;
procedure TIntegerList.Put(Index,Value:Integer);begin List[Index]:=Value;end;
procedure TIntegerList.AddSerie(Start,Step,Number:Integer);var I:Integer;begin RequireFixture;for I:=1 to Number do begin Add(Start);Inc(Start,Step);end;end;
function TIntegerList.Add(Value:Integer):Integer;begin RequireFixture;Result:=Count;Count:=Count+1;List[Result]:=Value;end;
constructor TFaceGroups.CreateOwned(AOwner:TObject);begin inherited Create;Owner:=AOwner;end;
function TFaceGroups.Get(Index:Integer):TFaceGroup;begin Result:=TFaceGroup(List[Index]);end;
procedure TFaceGroups.AddToTriangles(Vertices,TexCoords,Normals:TAffineVectorList);begin RequireFixture;if not Assigned(TrianglesHook)then Unavailable;TrianglesHook(Self,Vertices,TexCoords,Normals);end;
procedure TFaceGroups.PrepareMaterialLibraryCache(LibraryObject:TObject);begin RequireFixture;end;
procedure TFaceGroups.DropMaterialLibraryCache;begin RequireFixture;end;
procedure AddVector(var Dest:TAffineVector;const Value:TAffineVector);var I:Integer;begin for I:=0 to 2 do Dest[I]:=Dest[I]+Value[I];end;
procedure CalcPlaneNormal(const A,B,C:TAffineVector;var N:TAffineVector);var U,V:TAffineVector;
begin RequireFixture;U:=VectorSubtract(B,A);V:=VectorSubtract(C,A);
N[0]:=U[1]*V[2]-U[2]*V[1];N[1]:=U[2]*V[0]-U[0]*V[2];N[2]:=U[0]*V[1]-U[1]*V[0];NormalizeVector(N);end;
procedure NormalizeVector(var V:TAffineVector);var I:Integer;L:Single;
begin RequireFixture;L:=Sqrt(V[0]*V[0]+V[1]*V[1]+V[2]*V[2]);if L<>0 then for I:=0 to 2 do V[I]:=V[I]/L;end;
procedure ConvertStripToList(Source,Dest:TAffineVectorList);var I:Integer;begin RequireFixture;Dest.Clear;for I:=0 to Source.Count-3 do begin Dest.Add(Source[I]);if I and 1=0 then begin Dest.Add(Source[I+1]);Dest.Add(Source[I+2]);end else begin Dest.Add(Source[I+2]);Dest.Add(Source[I+1]);end;end;end;
function VectorLerp(const A,B:TAffineVector;Factor:Single):TAffineVector;var I:Integer;begin RequireFixture;for I:=0 to 2 do Result[I]:=A[I]+(B[I]-A[I])*Factor;end;
function VectorSubtract(const A,B:TAffineVector):TAffineVector;var I:Integer;begin RequireFixture;for I:=0 to 2 do Result[I]:=A[I]-B[I];end;
function VectorNegate(const A:TAffineVector):TAffineVector;var I:Integer;begin RequireFixture;for I:=0 to 2 do Result[I]:=-A[I];end;
function VectorDotProduct(const A,B:TAffineVector):Single;begin RequireFixture;Result:=A[0]*B[0]+A[1]*B[1]+A[2]*B[2];end;
function VectorNormalize(const A:TAffineVector):TAffineVector;begin RequireFixture;Result:=A;NormalizeVector(Result);end;
function VectorEquals(const A,B:TAffineVector):Boolean;begin Result:=(A[0]=B[0])and(A[1]=B[1])and(A[2]=B[2]);end;
procedure SetVector(var Dest:TAffineVector;X,Y,Z:Single);begin Dest[0]:=X;Dest[1]:=Y;Dest[2]:=Z;end;
end.
