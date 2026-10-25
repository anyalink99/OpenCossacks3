program Pilot;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, GLScene, GLTexture, GLMisc, GLSilhouette,
     VectorLists, VectorGeometry, VectorTypes, NativeCallbacks;
type
 PFixtureMethod=^TMethod;
 TListProbe=class(TBaseList)
  function ItemBytes: Integer;
 end;
 TFailingAffine=class(TAffineVectorList)
  constructor Create; override;
  destructor Destroy; override;
 end;
 TSink=class
  Calls: Integer; ExpectedSender: TObject;
  procedure Needed(Sender: TObject; var Name: AnsiString);
 end;
 TPictureFixture=class(TPictureView)
  Calls: Integer;
  procedure Invalidate; override;
 end;
var Checks,Destructions: Integer;
procedure Check(ok:Boolean;const what:string);
begin Inc(Checks);if not ok then raise Exception.Create(what);end;
procedure Near(a,b:Single;const what:string);
begin Check(Abs(a-b)<0.0001,what);end;
function TListProbe.ItemBytes:Integer;begin Result:=FItemSize;end;
constructor TFailingAffine.Create;
begin inherited;raise Exception.Create('Expected fixture constructor failure');end;
destructor TFailingAffine.Destroy;
begin Inc(Destructions);inherited;end;
procedure TSink.Needed(Sender:TObject;var Name:AnsiString);
begin Inc(Calls);Check(Sender=ExpectedSender,'callback sender');Name:='owned:'+Name;end;
procedure TPictureFixture.Invalidate;begin Inc(Calls);end;
procedure ListsAndGeometry;
var a:TAffineVectorList;t:TTexPointList;b:TByteList;s:TGLSilhouette;
    c:TConnectivity;base:TBaseConnectivity;x,y,z:TAffineVector;i,j:Integer;
begin
 for i:=1 to 64 do begin
  a:=TAffineVectorList.Create;t:=TTexPointList.Create;b:=TByteList.Create;
  try
   Check(TListProbe(a).ItemBytes=12,'affine item size');
   Check(TListProbe(t).ItemBytes=8,'texpoint item size');
   Check(TListProbe(b).ItemBytes=1,'byte item size');
   Check(a.GrowthDelta=16,'growth delta');Check(a.Count=0,'initial count');
   a.Count:=i;t.Count:=i;b.Count:=i;
   for j:=0 to i-1 do begin
    x[0]:=i;x[1]:=j;x[2]:=-j;a[j]:=x;b[j]:=(i+j)mod 256;
   end;
   for j:=0 to i-1 do begin x:=a[j];Near(x[0],i,'affine storage');Check(b[j]=(i+j)mod 256,'byte storage');end;
  finally b.Free;t.Free;a.Free;end;
  s:=TGLSilhouette.Create;
  try
   Check(Assigned(s.Vertices),'silhouette vertices');Check(Assigned(s.Indices),'silhouette indices');
   Check(Assigned(s.CapIndices),'silhouette cap indices');Check(s.Vertices.Count=0,'silhouette empty');
   s.Flush;Check(s.Indices.Count=0,'silhouette flush');
  finally s.Free;end;
  base:=TBaseConnectivity.Create(Odd(i));
  try Check(base.PrecomputeFaceNormal=Odd(i),'base connectivity flag');finally base.Free;end;
  c:=TConnectivity.Create(Odd(i));
  try
   Check(c.PrecomputeFaceNormal=Odd(i),'connectivity flag');Check(c.EdgeCount=0,'empty edges');Check(c.FaceCount=0,'empty faces');
   x[0]:=0;x[1]:=0;x[2]:=0;y:=x;z:=x;y[0]:=1;z[1]:=1;
   Check(c.AddFace(x,y,z)=0,'triangle index');Check(c.FaceCount=1,'triangle face');Check(c.EdgeCount=3,'triangle edges');
   c.Clear;Check(c.FaceCount=0,'clear faces');Check(c.EdgeCount=0,'clear edges');
  finally c.Free;end;
  try TFailingAffine.Create;Check(False,'expected inherited constructor failure');except on E:Exception do Check(E.Message='Expected fixture constructor failure','constructor exception');end;
  Check(Destructions=i,'constructor unwind destroys once');
 end;
end;
procedure ColorsTexturesAndScene;
var color:TGLColor;fog:TGLFogEnvironment;tex:TGLTexture;img:TGLPictureImage;
    shader:TGLShader;lib:TGLMaterialLibrary;direct:TGLDirectOpenGL;
    scene,restored:TGLScene;stream:TMemoryStream;i:Integer;defaults:Boolean;
begin
 defaults:=vUseDefaultSets;
 try
  for i:=1 to 64 do begin
   vUseDefaultSets:=Odd(i);
   color:=TGLColor.Create(nil);
   try Near(color.Red,0,'default red');Near(color.Alpha,1,'default alpha');finally color.Free;end;
   color:=TGLColor.CreateInitialized(nil,clrRed);
   try Near(color.Red,1,'initialized red');Near(color.Green,0,'initialized green');finally color.Free;end;
   fog:=TGLFogEnvironment.Create(nil);
   try Near(fog.FogStart,10,'fog start');Near(fog.FogEnd,1000,'fog end');finally fog.Free;end;
   tex:=TGLTexture.Create(nil);
   try
    img:=TGLPictureImage.Create(tex);
    try Check(Assigned(img.Picture),'lazy picture');Check(img.Picture=img.Picture,'cached picture');finally img.Free;end;
    tex.ImageClassName:=TGLPicFileImage.ClassName;
    Check(tex.Image is TGLPicFileImage,'image class setter');
    tex.Image:=nil;Check(tex.Image is TGLPersistentImage,'nil image reset');
    Check(FindGLTextureImageClass(TGLPicFileImage.ClassName)=TGLPicFileImage,'image registry');
    Check(FindGLTextureImageClass('MissingLifecycleFixtureImage')=nil,'registry miss');
   finally tex.Free;end;
   shader:=TGLShader.Create(nil);
   try Check(shader.Enabled,'shader default enabled');Check(shader.ShaderStyle=ssLowLevel,'shader style');finally shader.Free;end;
   lib:=TGLMaterialLibrary.Create(nil);
   try Check(Assigned(lib.Materials),'material collection');Check(lib.Materials.Count=0,'empty material collection');finally lib.Free;end;
   direct:=TGLDirectOpenGL.Create(nil);
   try Check(direct.Count=0,'direct object initialization');finally direct.Free;end;
   scene:=TGLScene.Create(nil);stream:=TMemoryStream.Create;
   try
    scene.Name:='OwnedLifecycleFixture';stream.WriteComponent(scene);stream.Position:=0;
    restored:=TGLScene(stream.ReadComponent(nil));
    try Check(restored.Name=scene.Name,'ReadState roundtrip name');Check(restored.Objects.Count=0,'ReadState roundtrip empty scene');finally restored.Free;end;
   finally stream.Free;scene.Free;end;
  end;
 finally vUseDefaultSets:=defaults;end;
end;
procedure BorrowedCallbackViews;
var tex:TTextureView;sink:TSink;picture:TPictureFixture;name:AnsiString;
begin
 tex:=TTextureView.Create;sink:=TSink.Create;picture:=TPictureFixture.Create;
 try
  Check(SizeOf(TMethod)=8,'method pointer width');
  name:='file';tex.DoOnTextureNeeded(tex,name);Check(name='file','nil callback');
  sink.ExpectedSender:=tex;tex.OnTextureNeeded:=sink.Needed;
  Check(PFixtureMethod(Pointer(Integer(tex)+$48))^.Data=sink,'native event Data offset');
  Check(PFixtureMethod(Pointer(Integer(tex)+$48))^.Code=TMethod(tex.OnTextureNeeded).Code,'native event Code offset');
  tex.DoOnTextureNeeded(tex,name);
  Check(name='owned:file','callback var string');Check(sink.Calls=1,'callback count');
  picture.PictureChanged(tex);Check(picture.Calls=1,'virtual invalidation slot');
 finally picture.Free;sink.Free;tex.Free;end;
end;
begin
 try ListsAndGeometry;ColorsTexturesAndScene;BorrowedCallbackViews;
  WriteLn('{"status":"passed","checks":',Checks,',"constructor_unwinds":',Destructions,'}');
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
