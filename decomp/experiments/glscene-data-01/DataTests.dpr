program DataTests;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, Math,
  {$IFDEF NATIVE_VIEWS}NativeDataLists,{$ENDIF}
  {$IFDEF LEGACY}Geometry,{$ELSE}VectorGeometry,{$ENDIF}
  GLMisc, VectorLists, PersistentClasses, Spline;
type
  TMarker = class(TObject)
    destructor Destroy; override;
  end;
  {$IFDEF NATIVE_VIEWS}
  TPointerProbe = class(NativeDataLists.TPtrList)
    function TypedBuffer: Pointer;
    function BaseBuffer: Pointer;
  end;
  TMatrixProbe = class(NativeDataLists.TMatrixList)
    constructor Create; override;
    function TypedBuffer: Pointer;
    function BaseBuffer: Pointer;
  end;
  {$ENDIF}
var Checks, Destroyed: Integer;
destructor TMarker.Destroy;
begin Inc(Destroyed); inherited; end;
procedure Check(Value: Boolean; const What: string);
begin
  Inc(Checks);
  if not Value then raise Exception.Create(What);
end;
procedure Near(A, B: Single; const What: string);
begin Check(Abs(A-B)<0.0002, What); end;
procedure TestCoordinates;
var C: TGLCoordinates; V, W: TVector; I: Integer;
begin
  V[0]:=1; V[1]:=2; V[2]:=3; V[3]:=1;
  C:=TGLCoordinates.CreateInitialized(nil,V,csPoint);
  try
    for I:=0 to 127 do begin
      V[0]:=I; V[1]:=-I; V[2]:=I*0.25; V[3]:=1;
      C.Initialize(V); W:=C.AsVector;
      Near(W[0],V[0],'coordinate X'); Near(W[1],V[1],'coordinate Y');
      Near(W[2],V[2],'coordinate Z'); Near(W[3],V[3],'coordinate W');
      C.X:=I+0.5; Near(C.X,I+0.5,'coordinate setter');
    end;
  finally C.Free; end;
end;
procedure TestNodesAndSpline;
var Nodes: TGLNodes; N: TGLNode; Curve: TCubicSpline;
    I: Integer; X,Y,Z,T: Single; V: TAffineVector;
begin
  Nodes:=TGLNodes.Create(nil,TGLNode);
  try
    Nodes.BeginUpdate;
    for I:=0 to 3 do begin
      N:=TGLNode(Nodes.Add); N.X:=I; N.Y:=2*I+1; N.Z:=-I;
    end;
    Nodes.EndUpdate;
    Check(Nodes.Count=4,'node count');
    for I:=0 to 3 do begin
      N:=TGLNode(Nodes.Items[I]); V:=N.AsAffineVector;
      Near(V[0],I,'node X'); Near(V[1],2*I+1,'node Y'); Near(V[2],-I,'node Z');
    end;
    Curve:=Nodes.CreateNewCubicSpline;
    try
      for I:=0 to 300 do begin
        T:=I*0.01; Curve.SplineXYZ(T,X,Y,Z);
        Near(X,T,'spline X'); Near(Y,2*T+1,'spline Y'); Near(Z,-T,'spline Z');
      end;
    finally Curve.Free; end;
  finally Nodes.Free; end;
end;
procedure TestTypedLists;
var Integers: TIntegerList; Singles: TSingleList; Vectors: TVectorList;
    I: Integer; V: TVector;
begin
  Integers:=TIntegerList.Create; Singles:=TSingleList.Create; Vectors:=TVectorList.Create;
  try
    Check(Integers.Count=0,'integer initial count'); Check(Singles.Count=0,'single initial count');
    Check(Vectors.Count=0,'vector initial count');
    for I:=0 to 511 do begin
      Integers.Add(I*17-9); Singles.Add(I*0.25);
      V[0]:=I; V[1]:=-I; V[2]:=I+1; V[3]:=1; Vectors.Add(V);
    end;
    for I:=0 to 511 do begin
      Check(Integers[I]=I*17-9,'integer value'); Near(Singles[I],I*0.25,'single value');
      V:=Vectors[I]; Near(V[0],I,'vector X'); Near(V[1],-I,'vector Y');
      Near(V[2],I+1,'vector Z'); Near(V[3],1,'vector W');
    end;
  finally Vectors.Free; Singles.Free; Integers.Free; end;
end;
procedure TestReferenceOwnership;
var L: TPersistentObjectList; Items: array[0..127] of TMarker; I: Integer;
begin
  Destroyed:=0; L:=TPersistentObjectList.Create;
  try
    for I:=0 to High(Items) do begin Items[I]:=TMarker.Create; L.Add(Items[I]); end;
    for I:=0 to High(Items) do Check(L[I]=Items[I],'reference list item');
    L.Clear; Check(L.Count=0,'reference list clear');
    Check(Destroyed=0,'Clear must not own items');
  finally L.Free; end;
  Check(Destroyed=0,'Destroy must not own items');
  for I:=0 to High(Items) do Items[I].Free;
  Check(Destroyed=Length(Items),'caller frees items once');
end;
{$IFNDEF LEGACY}
procedure TestByteAndQuaternionLists;
var Bytes: TByteList; Quaternions: TQuaternionList; Q: TQuaternion; I: Integer;
begin
  Bytes:=TByteList.Create; Quaternions:=TQuaternionList.Create;
  try
    FillChar(Q,SizeOf(Q),0); Q.RealPart:=1;
    for I:=0 to 511 do begin Bytes.Add(Byte(I and 255)); Quaternions.Add(Q); end;
    Check(Bytes.DataSize=512,'byte item width');
    Check(Quaternions.DataSize=512*SizeOf(TQuaternion),'quaternion item width');
    for I:=0 to 511 do begin
      Check(Bytes[I]=Byte(I and 255),'byte value');
      Q:=Quaternions[I]; Near(Q.RealPart,1,'quaternion value');
    end;
  finally Quaternions.Free; Bytes.Free; end;
end;
{$ENDIF}
procedure TestBooleanStream;
var Stream: TMemoryStream; W: TBinaryWriter; R: TBinaryReader; I: Integer;
begin
  Stream:=TMemoryStream.Create;
  try
    W:=TBinaryWriter.Create(Stream);
    try for I:=0 to 1023 do W.WriteBoolean((I mod 3)=0); finally W.Free; end;
    Stream.Position:=0; R:=TBinaryReader.Create(Stream);
    try for I:=0 to 1023 do Check(R.ReadBoolean=((I mod 3)=0),'Boolean stream round trip'); finally R.Free; end;
    Check(Stream.Position=Stream.Size,'Boolean stream consumed');
  finally Stream.Free; end;
end;
{$IFDEF NATIVE_VIEWS}
function TPointerProbe.TypedBuffer: Pointer; begin Result:=FList; end;
function TPointerProbe.BaseBuffer: Pointer; begin Result:=FBaseList; end;
constructor TMatrixProbe.Create; begin FItemSize:=64; inherited Create; GrowthDelta:=16; end;
function TMatrixProbe.TypedBuffer: Pointer; begin Result:=FList; end;
function TMatrixProbe.BaseBuffer: Pointer; begin Result:=FBaseList; end;
procedure TestNativeCompilerViews;
var P: TPointerProbe; M: TMatrixProbe; I: Integer;
begin
  Check(SizeOf(Pointer)=4,'native pointer width');
  Check(NativeDataLists.TPtrList.InstanceSize=40,'pointer view size');
  Check(NativeDataLists.TMatrixList.InstanceSize=40,'matrix view size');
  Check(TPersistentObject.InstanceSize=8,'persistent base size');
  P:=TPointerProbe.Create; M:=TMatrixProbe.Create;
  try
    P.AddNulls(7); M.AddNulls(3);
    Check(P.GrowthDelta=16,'pointer growth default');
    Check(P.DataSize=28,'pointer item width'); Check(M.DataSize=192,'matrix item width');
    for I:=8 to 64 do begin
      P.Capacity:=I; M.Capacity:=I;
      Check(P.TypedBuffer=P.BaseBuffer,'pointer typed buffer binding');
      Check(M.TypedBuffer=M.BaseBuffer,'matrix typed buffer binding');
      Check((P.Count=7) and (M.Count=3),'capacity preserves count');
    end;
  finally M.Free; P.Free; end;
end;
{$ENDIF}
begin
  Checks:=0;
  Check(SizeOf(TValueType)=1,'TValueType width');
  Check((Ord(vaFalse)=8) and (Ord(vaTrue)=9),'Boolean TValueType ordinals');
  TestCoordinates; TestNodesAndSpline; TestTypedLists; TestReferenceOwnership; TestBooleanStream;
  {$IFNDEF LEGACY}TestByteAndQuaternionLists;{$ENDIF}
  {$IFDEF NATIVE_VIEWS}TestNativeCompilerViews;{$ENDIF}
  Writeln('{"status":"passed","checks":',Checks,',"runtime_tested":false}');
end.
