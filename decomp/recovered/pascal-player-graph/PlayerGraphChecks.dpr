program PlayerGraphChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3StateWire,C3GraphNames,C3ObjectGraph;
const DefaultKind:Byte=4;ExpectedFlag150:Boolean=False;
 TagNames:array[0..6]of AnsiString=('TXGameObject','TXGroup','TXPlayer','i','u','g','p');
type
 TStrictStream=class(TMemoryStream)
  function Read(var Buffer;Count:Longint):Longint;override;
 end;
 TOwnedGraph=class(TObjectPayload)
  procedure SetFlag86(Value:Boolean);override;
  function NewObject(Kind:TClass):TObjectPayload;override;
  procedure NotifyVector(Value:TVectorView);override;
 end;
var Checks,QueueCalls,ExpectedKind,NewCalls,Notifications,Flag86Calls,LastA9,VersionEvents,FactoryCalls:Integer;
 IncludeState,ReturnChild:Boolean;ChildObject:TOwnedGraph;Services:TGameServices;
 ExpectedNameLength:Integer;
procedure Check(Value:Boolean;const What:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create(What);end;
function TStrictStream.Read(var Buffer;Count:Longint):Longint;
begin if(Count<0)or(Size-Position<Count)then raise EReadError.Create('Owned short stream');Result:=inherited Read(Buffer,Count);end;
procedure TOwnedGraph.SetFlag86(Value:Boolean);begin Inc(Flag86Calls);Check(Value,'virtual bool+38');end;
function TOwnedGraph.NewObject(Kind:TClass):TObjectPayload;begin Inc(NewCalls);raise Exception.Create('Unexpected fixture native fallback');end;
procedure TOwnedGraph.NotifyVector(Value:TVectorView);begin Inc(Notifications);Check((Value=Rotation)or(Value=Position),'virtual vector+A4');end;
function HasModel(Parameters:TParameters;Value:TObject):Boolean;
begin Result:=IncludeState and(Value=Parameters.StateBase);end;
procedure OnEvent(Obj:TObject;const Operation:AnsiString;Value:Integer);
begin
 if Operation='SetName'then Check(Value=ExpectedNameLength,'name');
 if Operation='SetByte19'then Check(Value=17,'byte19');
 if(Operation='SetAnimation')or(Operation='SetFrame')or(Operation='SetCurrentFrame')then Check(Value=0,'clamped animation/frame');
 if Operation='SetVisible'then Check(Value=1,'visible');
 if(Operation='SetFlagA')or(Operation='SetFlagB')then begin Inc(VersionEvents);Check(Value=1,'version2 extension');end;
 if Operation='ApplyA9'then begin LastA9:=Value;Check(Value=DefaultKind,'kind default/read');end;
end;
procedure OnQueue(Manager:TObject;Obj:TObjectPayload;Kind:Byte;Index,SubIndex:Integer;const Name,Member:AnsiString);
begin
 Inc(QueueCalls);Check(Kind=ExpectedKind,'reference kind');Check(Manager=Services,'reference manager');
 case Kind of
  0:begin Check(Name='target','ref name');Check(Member='member','ref member');Check((Index=0)and(SubIndex=0),'ref zero indexes');end;
  1:Check(Name='command','command name');
  2:Check(Name='target','player name');
  3:Check((Index=12)and(SubIndex=34),'object indexes');
  4,5,6:Check((Index=12)and(SubIndex=0),'single index');
 end;
end;
function OnCreate(Obj:TObjectPayload;const ClassName,BaseName:AnsiString;Link:Boolean):TObjectPayload;
begin Inc(FactoryCalls);Check((ClassName='child-class')and(BaseName='child-base')and not Link,'child factory ABI');if ReturnChild then Result:=ChildObject else Result:=nil;end;
function MakeObject:TOwnedGraph;
begin
 Result:=TOwnedGraph.Create;
 Check(Integer(@Result.Position)-Integer(Result)=$44,'position offset');
 Check(Integer(@Result.Scene)-Integer(Result)=$5C,'scene offset');
 Check(Integer(@Result.Parameters)-Integer(Result)=$C8,'parameters offset');
 Check(Integer(@Result.Range)-Integer(Result)=$148,'scalar pair offset');
 Check(Integer(@Result.Flag150)-Integer(Result)=$150,'flag150 offset');
 Check(Integer(@Result.SkipChildren)-Integer(Result)=$1A8,'version flag offset');
 Check(SizeOf(TVector3)=12,'vector width');Check(SizeOf(TScalarPair)=8,'scalar pair width');
 Result.Position:=TVectorView.Create;Result.Rotation:=TVectorView.Create;Result.Vector4C:=TVectorView.Create;Result.Vector50:=TVectorView.Create;
 Result.Scene:=TSceneView.Create;Result.Scene.SourceModel:=TSourceModel.Create;Result.Scene.SourceModel.Range.Low:=12.5;Result.Scene.SourceModel.Range.High:=25;
 Result.Parameters:=TParameters.Create;Result.Parameters.StateBase:=TConfigView.Create;
 Result.Model:=TModelView.Create;Result.Model.Definition:=TModelDefinition.Create;
 Result.PartCC:=TPartCC.Create;Result.PartD0:=TPartD0.Create;Result.PartD4:=TArchivePart.Create;
 Result.Player:=TPlayerView.Create;Result.Player.Services:=Services;
end;
procedure DropObject(Obj:TOwnedGraph);
begin
 Obj.Position.Free;Obj.Rotation.Free;Obj.Vector4C.Free;Obj.Vector50.Free;Obj.Scene.SourceModel.Free;Obj.Scene.Free;
 Obj.Parameters.StateBase.Free;Obj.Parameters.Free;Obj.Model.Definition.Free;Obj.Model.Free;
 Obj.PartCC.Free;Obj.PartD0.Free;Obj.PartD4.Free;Obj.Player.Free;Obj.Free;
end;
procedure PutByte(S:TStream;Value:Byte);begin S.WriteBuffer(Value,1);end;
procedure PutInt(S:TStream;Value:Integer);begin S.WriteBuffer(Value,4);end;
procedure PutSingle(S:TStream;Value:Single);begin S.WriteBuffer(Value,4);end;
procedure PutString(S:TStream;const Value:AnsiString);var N:Integer;begin N:=Length(Value);PutInt(S,N);if N>0 then S.WriteBuffer(Value[1],N);end;
procedure PutVector(S:TStream;X,Y,Z:Single);begin PutSingle(S,X);PutSingle(S,Y);PutSingle(S,Z);end;
procedure Body(S:TStream;Version,Kind,Children,CacheKind:Integer;Skip:Boolean);
var I:Integer;
begin
 PutString(S,'unit');PutString(S,'class');PutString(S,'base');PutString(S,'unused');PutByte(S,17);
 PutInt(S,0);PutInt(S,0);
 if Kind<7 then PutString(S,TagNames[Kind])else PutString(S,'unknown');
 case Kind of
  0:begin PutString(S,'target');PutString(S,'ignored1');PutString(S,'ignored2');PutString(S,'member');end;
  1:PutString(S,'command');2:PutString(S,'target');3:begin PutInt(S,12);PutInt(S,34);end;4,5,6:PutInt(S,12);
 end;
 PutVector(S,1,2,3);PutInt(S,400);PutByte(S,1);PutString(S,'state');PutInt(S,999);PutInt(S,999);
 PutByte(S,1);PutByte(S,1);PutInt(S,0);PutInt(S,0);PutByte(S,1);PutInt(S,0);PutSingle(S,2);PutByte(S,1);PutInt(S,0);PutByte(S,1);
 PutString(S,'action');PutInt(S,42);PutString(S,'slot');PutInt(S,3);PutByte(S,1);PutInt(S,77);
 PutInt(S,1);PutInt(S,2);PutInt(S,3);PutString(S,'');PutVector(S,10,11,12);PutInt(S,0);
 PutVector(S,20,21,22);PutSingle(S,0);PutVector(S,30,31,32);PutByte(S,1);PutInt(S,1);PutVector(S,40,41,42);PutByte(S,1);
 PutVector(S,50,51,52);PutVector(S,60,61,62);PutString(S,'null');
 { Nineteen scalar parameter fields; all bytes are literal wire values. }
 PutByte(S,DefaultKind);PutSingle(S,1);PutByte(S,1);PutByte(S,4);PutSingle(S,2);PutByte(S,1);PutByte(S,4);PutSingle(S,3);PutByte(S,1);PutByte(S,4);PutSingle(S,4);PutByte(S,1);PutByte(S,1);PutByte(S,4);PutSingle(S,5);PutByte(S,1);PutByte(S,4);PutSingle(S,6);PutByte(S,1);
 PutString(S,'start');PutString(S,'end');
 PutInt(S,188);PutInt(S,189);PutByte(S,1);PutInt(S,170);PutInt(S,CacheKind);
 PutInt(S,Version);if Version>=1 then PutByte(S,Ord(Skip));if Version>=2 then begin PutByte(S,1);PutByte(S,1);end;if Version>=4 then PutInt(S,444);
 PutInt(S,Children);
 for I:=0 to Children-1 do begin
  PutString(S,'child-class');PutString(S,'child-base');PutString(S,'child-name');
  if ReturnChild and not Skip then Body(S,Version,7,0,0,False)else Break;
 end;
end;
procedure VerifyObject(O:TOwnedGraph;Version:Integer;Skip:Boolean);
begin
 Check((O.Index168=-1)and(O.Index16C=-1),'invalidated indexes');Check(O.Reference=nil,'unresolved reference');Check(O.ReferenceAux=nil,'aux reference');
 Check((O.VectorB8.X=1)and(O.VectorB8.Y=2)and(O.VectorB8.Z=3),'vectorB8');Check(O.Value140=400,'value140');Check(O.Flag150=ExpectedFlag150,'loaded flag150 policy');
 Check((O.Range.Low=12.5)and(O.Range.High=25),'definition scalar pair');Check(O.Value188=188,'value188');Check(O.Value18C=189,'value18C');Check(O.Flag190,'flag190');Check(O.Value170=170,'value170');
 if Version>=4 then Check(O.ValueC4=444,'version4 value');if Version>=1 then Check(O.SkipChildren=Skip,'skip flag');
 Check((O.Position.Value.X=20)and(O.Position.Value.Y=21)and(O.Position.Value.Z=22),'position');Check(O.Rotation.Value.X=10,'rotation');Check(O.Vector4C.Value.X=40,'vector4C');Check(O.Vector50.Value.X=30,'vector50');
 Check((O.VectorF4.X=60)and(O.VectorF4.Y=61)and(O.VectorF4.Z=62),'vectorF4');Check((O.VectorDC.X=50)and(O.VectorDC.Y=51)and(O.VectorDC.Z=52),'vectorDC');
 Check((O.Model.FrameBC=-1)and(O.Model.Frame12C=-1),'invalidated model frames');
end;
var O:TOwnedGraph;S,Truncated:TStrictStream;V,K,H,N:Integer;Good,Failed:Boolean;Mark:Int64;BaseCalls:Integer;
begin
 try
  Check(not GraphFixtureModels,'model opt-in');O:=nil;Check(O.Load(nil),'nil stream nil self');
  Failed:=False;try O.Machine;except on E:Exception do Failed:=True;end;Check(Failed,'native boundary closed');
  GraphFixtureModels:=True;StateFixtureModels:=True;GraphModelCalls:=0;GraphHasModel:=HasModel;GraphQueueModel:=OnQueue;GraphEvent:=OnEvent;GraphCreateChildModel:=OnCreate;
  Services:=TGameServices.Create;GameServices[0]:=@Services;GraphFrameItem:=TAnimFrame.Create;NativeObjectClass:=TOwnedGraph;NativeRenderClass:=TRenderView;NativeCacheClass:=TCache;
  for K:=0 to 6 do ReferenceTags[K]:=TagNames[K];
  ExpectedNameLength:=4;
  for V:=0 to 5 do for K:=0 to 7 do for H:=0 to 1 do begin
   IncludeState:=H=1;ExpectedKind:=K;QueueCalls:=0;VersionEvents:=0;LastA9:=-1;ReturnChild:=False;O:=MakeObject;S:=TStrictStream.Create;
   try
    Body(S,V,K,0,0,False);S.Position:=0;Mark:=S.Size;BaseCalls:=GraphModelCalls;Good:=O.Load(S);Check(Good,'complete load');Check(S.Position=Mark,'wire consumption');Check(GraphModelCalls>BaseCalls,'explicit models invoked');VerifyObject(O,V,False);
    Check(QueueCalls=Ord(K<7),'reference callback count');Check(VersionEvents=2*Ord(V>=2),'version gates');if IncludeState then Check(LastA9=DefaultKind,'state params applied')else Check(LastA9=-1,'state params absent');
   finally S.Free;DropObject(O);end;
  end;
  { Recursive source call and unresolved-child failure without skipping the caller-owned stream. }
  for H:=0 to 2 do begin
   IncludeState:=False;ReturnChild:=H=0;ExpectedKind:=7;ChildObject:=MakeObject;O:=MakeObject;S:=TStrictStream.Create;
   try
    Body(S,4,7,1,0,H=2);S.Position:=0;Good:=O.Load(S);Check(Good=(H=0),'child status');Check(S.Position=S.Size,'recursive/failure wire position');if H=0 then VerifyObject(ChildObject,4,False);VerifyObject(O,4,H=2);
   finally S.Free;DropObject(O);DropObject(ChildObject);ChildObject:=nil;end;
  end;
  IncludeState:=True;ReturnChild:=False;ExpectedKind:=7;O:=MakeObject;S:=TStrictStream.Create;
  try
   O.Render:=TRenderView.Create;O.Flag19C:=True;O.Parameters.StateBase.Enabled:=True;O.Parameters.StateBase.Flag4C:=True;O.Parameters.StateBase.Value40:=1234;
   Body(S,4,7,0,1,False);S.Position:=0;Check(O.Load(S),'owned render/cache dispatch');Check(S.Position=S.Size,'owned render/cache consumption');Check(O.Render.Value50=1234,'render definition field');O.Render.Free;O.Render:=nil;
  finally S.Free;DropObject(O);end;
  ReturnChild:=False;IncludeState:=False;ExpectedKind:=7;S:=TStrictStream.Create;
  try
   Body(S,4,7,0,0,False);
   for N:=0 to S.Size-1 do begin
    O:=MakeObject;Truncated:=TStrictStream.Create;
    try
     S.Position:=0;Truncated.CopyFrom(S,N);Truncated.Size:=N;Truncated.Position:=0;Failed:=False;
     try O.Load(Truncated);except on E:EStreamError do Failed:=True;end;Check(Failed,'truncated owned stream '+IntToStr(N));Check(Truncated.Size=N,'caller retains truncated stream');
    finally Truncated.Free;DropObject(O);end;
   end;
  finally S.Free;end;
  Check(Notifications>0,'native virtual notifications');Check(Flag86Calls>0,'native virtual flags');Check(NewCalls=0,'no implicit fallback allocations');
  for K:=0 to 6 do ReferenceTags[K]:='';GraphFrameItem.Free;Services.Free;
  Writeln('checks ',Checks,' models ',GraphModelCalls);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
