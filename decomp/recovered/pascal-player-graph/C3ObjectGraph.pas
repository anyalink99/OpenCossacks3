unit C3ObjectGraph;
interface
uses Classes,SysUtils,C3StateWire,C3MachineState,C3GraphNames;
type
 TScalarPair=packed record Low,High:Single;end;
 TVector3=packed record X,Y,Z:Single;end;PVector3=^TVector3;
 TObjectPayload=class;TPlayerView=class;TDefinitions=class;TDefinition=class;
 TAnimFrame=class function Count:Integer;end;

 TModelNames=class function Count:Integer;function IndexOf(const Name:AnsiString):Integer;end;
 TModelLibrary=class Gap004:array[0..$2F]of Byte;Names:TModelNames;end;
 TModelDefinition=class Gap004:array[0..$1B3]of Byte;Identity:Integer;function Count:Integer;function Item(Index:Integer):TAnimFrame;end;
 TModelView=class
  Gap004:array[0..$9B]of Byte;Definition:TModelDefinition;
  Gap0A4:array[0..$17]of Byte;FrameBC:Integer;Gap0C0:array[0..$F]of Byte;FlagD0:Boolean;
  Gap0D1:array[0..$5A]of Byte;Frame12C:Integer;
  function LibraryView:TModelLibrary;
 end;
 TSourceModel=class Gap004:array[0..$4B]of Byte;Range:TScalarPair;end;
 TSceneView=class Gap004:array[0..$63]of Byte;SourceModel:TSourceModel;end;
 TConfigView=class
  Gap004:array[0..7]of Byte;Enabled:Boolean;Gap00D:array[0..6]of Byte;
  Mode14,Mode15,Mode16:Byte;Pad017:Byte;Vector18:TVector3;
  Gap024:array[0..$B]of Byte;Scale30:Single;Gap034:array[0..7]of Byte;
  Mode3C,Mode3D,Mode3E,Mode3F:Byte;Value40:Integer;Gap044:array[0..7]of Byte;Flag4C,Flag4D:Boolean;
 end;
 TAttachmentConfig=class Gap004:array[0..$C]of Byte;Mode:Byte;end;
 TFlagsConfig=class Gap004:array[0..$20]of Byte;Flag25:Boolean;end;
 TLoadConfig=class Gap004:array[0..$23]of Byte;LoadA,LoadB:Boolean;end;
 TRenderBase=class Gap004:array[0..$1B]of Byte;Source:TObject;end;
 TParameters=class
  Gap004:array[0..3]of Byte;Flags:TFlagsConfig;Gap00C:array[0..$B]of Byte;
  RenderBase:TRenderBase;StateBase:TConfigView;Gap020:array[0..7]of Byte;StateSelector:TObject;
  Gap02C:array[0..$B]of Byte;LoadConfig:TLoadConfig;Attachment:TAttachmentConfig;
  function Has(Value:TObject):Boolean;function Frozen(Value:TObject):Boolean;
 end;
 TVectorView=class Gap004:array[0..$17]of Byte;Value:TVector3;procedure Assign(const Value:TVector3);end;
 TRenderView=class
  Gap004:array[0..$4B]of Byte;Value50:Integer;
  procedure Load(Stream:TStream);procedure SetMode14(Value:Byte);procedure SetMode15(Value:Byte);procedure SetMode16(Value:Byte);
  procedure SetVector(const Value:TVector3);procedure SetScale(Value:Single);procedure SetEnabled(Value:Boolean);
  procedure SetMode3C(Value:Byte);procedure SetMode3D(Value:Byte);procedure SetMode3E(Value:Byte);procedure SetMode3F(Value:Byte);
 end;
 TArchivePart=class procedure Load(Stream:TStream);procedure SetSource(Value:TObject);end;
 TPartCC=class procedure Load(Stream:TStream);end;
 TPartD0=class(TArchivePart) procedure Load(Stream:TStream);end;
 TDecal=class Gap004:array[0..7]of Byte;Owner:TObjectPayload;Gap010:array[0..$97]of Byte;Name:AnsiString;procedure Load(Stream:TStream);end;
 TCache=class constructor Create;procedure Load(Stream:TStream);procedure CopyFrom(Value:TCache);end;
 TRestoreManager=class procedure SetIndex(Obj:TObjectPayload;Index:Integer);end;
 TGameServices=class function RestoreManager:TRestoreManager;function Decals:TObject;function Definitions:TDefinitions;end;
 TPlayerView=class Services:TObject;procedure ApplyTime(Obj:TObjectPayload;Index:Integer;Time:Single);end;
 TDefinition=class function FindObject(const Name:AnsiString):TDefinition;function Payload:TObject;function Settings:TObject;end;
 TDefinitions=class function Find(const Name:AnsiString):TDefinition;end;
 TObjectPayload=class
  Gap004:array[0..$3F]of Byte;Position,Rotation,Vector4C,Vector50:TVectorView;
  Gap054:array[0..7]of Byte;Scene:TSceneView;Gap060:array[0..$37]of Byte;Render:TRenderView;
  Gap09C:array[0..3]of Byte;Active:Boolean;Pad0A1:array[0..2]of Byte;Model:TModelView;Player:TPlayerView;Gap0AC:Integer;
  Reference,ReferenceAux:TObject;VectorB8:TVector3;ValueC4:Integer;Parameters:TParameters;
  PartCC:TPartCC;PartD0:TPartD0;PartD4:TArchivePart;Decal:TDecal;VectorDC:TVector3;
  Gap0E8:array[0..$B]of Byte;VectorF4:TVector3;Gap100:array[0..$3F]of Byte;
  Value140:Integer;Gap144:Integer;Range:TScalarPair;Flag150:Boolean;
  Gap151:array[0..$16]of Byte;Index168,Index16C,Value170,Index174:Integer;
  Gap178:array[0..$F]of Byte;Value188,Value18C:Integer;Flag190:Boolean;Pad191:array[0..2]of Byte;Cache:TCache;
  Gap198:Integer;Flag19C:Boolean;Gap19D:array[0..$A]of Byte;SkipChildren:Boolean;
  function Machine:TMachine;
  function Load(Stream:TStream):Boolean;
  function CreateChild(const ClassName,BaseName:AnsiString;Link:Boolean):TObjectPayload;
  procedure SetPayload(Value:TObject);procedure SetPlayer(Value:TPlayerView);
  procedure Initialize(Settings:TObject;Position:PVector3;Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7:Integer);
  procedure SetStartName(const Value:AnsiString);procedure SetEndName(const Value:AnsiString);
  procedure PrepareSkippedChildren;procedure SetFlagA(Value:Boolean);procedure SetFlagB(Value:Boolean);
  procedure SetName(const Value:AnsiString);procedure SetByte19(Value:Byte);
  function ModelName:AnsiString;procedure SetModelName(const Value:AnsiString);
  procedure ChangedDefinition(Value:TModelView;Old:TModelDefinition);
  procedure SetAnimation(Value:Integer);procedure SetFrame(Value:Integer);
  function FirstFrame:Integer;function LastFrame:Integer;function CurrentFrame:Integer;procedure SetCurrentFrame(Value:Integer);
  procedure SetRate(Value:Single);procedure SetLoop(Value:Boolean);procedure SelectState(Value:Integer);
  function ChildCount:Integer;function Child(Index:Integer):TObjectPayload;
  procedure LoadAttachmentA(Stream:TStream);procedure LoadAttachmentB(Stream:TStream);
  function Mode:Byte;procedure SetActionName(const Value:AnsiString;Mode2:Boolean;Option:Boolean);
  procedure SetModelSlot(Value:Integer);procedure SetVisible(Value:Boolean);procedure SetSubtype(Value:Integer);procedure SetSubtypeFlag(Value:Boolean);
  procedure RefreshActive;procedure Refresh;procedure UpdateActive;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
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
  procedure SetFlag86(Value:Boolean);virtual;abstract;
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
  function NewObject(Kind:TClass):TObjectPayload;virtual;abstract;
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
  procedure NotifyVector(Value:TVectorView);virtual;abstract;
  procedure ApplyA9(Value:Byte);
  procedure ApplyB0(Value:Single);
  procedure ApplyB1(Value:Byte);
  procedure ApplyB2(Value:Byte);
  procedure ApplyB8(Value:Single);
  procedure ApplyB9(Value:Byte);
  procedure ApplyBA(Value:Byte);
  procedure ApplyC0(Value:Single);
  procedure ApplyC1(Value:Byte);
  procedure ApplyC2(Value:Byte);
  procedure ApplyC8(Value:Single);
  procedure ApplyCA(Value:Byte);
  procedure ApplyC9(Value:Byte);
  procedure ApplyCB(Value:Byte);
  procedure ApplyD0(Value:Single);
  procedure ApplyD1(Value:Byte);
  procedure ApplyD2(Value:Byte);
  procedure ApplyD8(Value:Single);
  procedure ApplyD9(Value:Byte);
 end;
type TCacheClass=class of TCache;
var GameServices:array[0..0]of ^TGameServices;
 NativeRenderClass,NativeObjectClass,NativeCacheClass:TClass;
 Origin:array[0..0]of PVector3;
procedure QueueReference(Manager:TObject;Obj:TObjectPayload;Kind:Byte;Index,SubIndex:Integer;const Name,Member:AnsiString);
function CreateDecal(Manager,RestoreManager:TObject;const Name:AnsiString):TDecal;
function StateSelectorIndex(Selector:TObject):Integer;
function RoundSingle(Value:Single):Integer;
procedure RestoreMachineIndex(Machine:TMachine;Index:Integer);
function EqualNames(const A,B:AnsiString):Boolean;
function ReferenceTagsAddress:Pointer;
type
 TCreateChildModel=function(Obj:TObjectPayload;const ClassName,BaseName:AnsiString;Link:Boolean):TObjectPayload;
 THasModel=function(Parameters:TParameters;Value:TObject):Boolean;
 TQueueModel=procedure(Manager:TObject;Obj:TObjectPayload;Kind:Byte;Index,SubIndex:Integer;const Name,Member:AnsiString);
 TGraphEvent=procedure(Obj:TObject;const Operation:AnsiString;Value:Integer);
var GraphFixtureModels:Boolean;GraphModelCalls:Integer;GraphFrameItem:TAnimFrame;
 GraphCreateChildModel:TCreateChildModel;GraphHasModel:THasModel;GraphQueueModel:TQueueModel;GraphEvent:TGraphEvent;
implementation
function ReferenceTagsAddress:Pointer;begin Result:=@ReferenceTags;end;
procedure Boundary;begin raise Exception.Create('Retained native object-graph boundary');end;
procedure FixtureBoundary;begin if not GraphFixtureModels then Boundary;Inc(GraphModelCalls);end;
procedure Event(Obj:TObject;const Operation:AnsiString;Value:Integer);begin if Assigned(GraphEvent)then GraphEvent(Obj,Operation,Value);end;
function TAnimFrame.Count:Integer;begin FixtureBoundary;Result:=1;end;
function TModelDefinition.Count:Integer;begin FixtureBoundary;Result:=1;end;
function TModelDefinition.Item(Index:Integer):TAnimFrame;begin FixtureBoundary;Result:=GraphFrameItem;end;
function TModelNames.Count:Integer;begin FixtureBoundary;Result:=0;end;
function TModelNames.IndexOf(const Name:AnsiString):Integer;begin FixtureBoundary;Result:=0;end;
function TModelView.LibraryView:TModelLibrary;begin FixtureBoundary;Result:=nil;end;
function TParameters.Has(Value:TObject):Boolean;begin FixtureBoundary;Result:=Assigned(GraphHasModel)and GraphHasModel(Self,Value);end;
function TParameters.Frozen(Value:TObject):Boolean;begin FixtureBoundary;Result:=False;end;
function TGameServices.RestoreManager:TRestoreManager;begin FixtureBoundary;Result:=nil;end;
function TGameServices.Decals:TObject;begin FixtureBoundary;Result:=nil;end;
function TGameServices.Definitions:TDefinitions;begin FixtureBoundary;Result:=nil;end;
function TDefinitions.Find(const Name:AnsiString):TDefinition;begin FixtureBoundary;Result:=nil;end;
function TDefinition.FindObject(const Name:AnsiString):TDefinition;begin FixtureBoundary;Result:=nil;end;
function TDefinition.Payload:TObject;begin FixtureBoundary;Result:=nil;end;
function TDefinition.Settings:TObject;begin FixtureBoundary;Result:=nil;end;
function TObjectPayload.Machine:TMachine;begin FixtureBoundary;Result:=nil;end;
function TObjectPayload.CreateChild(const ClassName,BaseName:AnsiString;Link:Boolean):TObjectPayload;begin FixtureBoundary;if Assigned(GraphCreateChildModel)then Result:=GraphCreateChildModel(Self,ClassName,BaseName,Link)else Result:=nil;end;
function TObjectPayload.ModelName:AnsiString;begin FixtureBoundary;Result:='';end;
function TObjectPayload.FirstFrame:Integer;begin FixtureBoundary;Result:=0;end;
function TObjectPayload.LastFrame:Integer;begin FixtureBoundary;Result:=0;end;
function TObjectPayload.CurrentFrame:Integer;begin FixtureBoundary;Result:=0;end;
function TObjectPayload.ChildCount:Integer;begin FixtureBoundary;Result:=0;end;
function TObjectPayload.Child(Index:Integer):TObjectPayload;begin FixtureBoundary;Result:=nil;end;
function TObjectPayload.Mode:Byte;begin FixtureBoundary;Result:=0;end;
function StateSelectorIndex(Selector:TObject):Integer;begin FixtureBoundary;Result:=0;end;
function CreateDecal(Manager,RestoreManager:TObject;const Name:AnsiString):TDecal;begin FixtureBoundary;Result:=nil;end;
function RoundSingle(Value:Single):Integer;begin FixtureBoundary;Result:=0;end;
procedure TVectorView.Assign(const Value:TVector3);begin FixtureBoundary;Self.Value:=Value;end;
procedure TRenderView.Load(Stream:TStream);begin FixtureBoundary;end;
procedure TRenderView.SetMode14(Value:Byte);begin FixtureBoundary;end;
procedure TRenderView.SetMode15(Value:Byte);begin FixtureBoundary;end;
procedure TRenderView.SetMode16(Value:Byte);begin FixtureBoundary;end;
procedure TRenderView.SetVector(const Value:TVector3);begin FixtureBoundary;end;
procedure TRenderView.SetScale(Value:Single);begin FixtureBoundary;end;
procedure TRenderView.SetEnabled(Value:Boolean);begin FixtureBoundary;end;
procedure TRenderView.SetMode3C(Value:Byte);begin FixtureBoundary;end;
procedure TRenderView.SetMode3D(Value:Byte);begin FixtureBoundary;end;
procedure TRenderView.SetMode3E(Value:Byte);begin FixtureBoundary;end;
procedure TRenderView.SetMode3F(Value:Byte);begin FixtureBoundary;end;
procedure TArchivePart.Load(Stream:TStream);begin FixtureBoundary;end;
procedure TArchivePart.SetSource(Value:TObject);begin FixtureBoundary;end;
procedure TDecal.Load(Stream:TStream);begin FixtureBoundary;end;
constructor TCache.Create;begin FixtureBoundary;end;
procedure TCache.Load(Stream:TStream);begin FixtureBoundary;end;
procedure TCache.CopyFrom(Value:TCache);begin FixtureBoundary;end;
procedure TPlayerView.ApplyTime(Obj:TObjectPayload;Index:Integer;Time:Single);begin FixtureBoundary;end;
procedure QueueReference(Manager:TObject;Obj:TObjectPayload;Kind:Byte;Index,SubIndex:Integer;const Name,Member:AnsiString);begin FixtureBoundary;if Assigned(GraphQueueModel)then GraphQueueModel(Manager,Obj,Kind,Index,SubIndex,Name,Member);end;
procedure TObjectPayload.SetPayload(Value:TObject);begin FixtureBoundary;end;
procedure TObjectPayload.SetPlayer(Value:TPlayerView);begin FixtureBoundary;end;
procedure TObjectPayload.Initialize(Settings:TObject;Position:PVector3;Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7:Integer);begin FixtureBoundary;end;
procedure TObjectPayload.SetStartName(const Value:AnsiString);begin FixtureBoundary;end;
procedure TObjectPayload.SetEndName(const Value:AnsiString);begin FixtureBoundary;end;
procedure TObjectPayload.PrepareSkippedChildren;begin FixtureBoundary;end;
procedure TObjectPayload.SetFlagA(Value:Boolean);begin FixtureBoundary;Event(Self,'SetFlagA',Ord(Value));end;
procedure TObjectPayload.SetFlagB(Value:Boolean);begin FixtureBoundary;Event(Self,'SetFlagB',Ord(Value));end;
procedure TObjectPayload.SetName(const Value:AnsiString);begin FixtureBoundary;Event(Self,'SetName',Length(Value));end;
procedure TObjectPayload.SetByte19(Value:Byte);begin FixtureBoundary;Event(Self,'SetByte19',Value);end;
procedure TObjectPayload.SetModelName(const Value:AnsiString);begin FixtureBoundary;end;
procedure TObjectPayload.ChangedDefinition(Value:TModelView;Old:TModelDefinition);begin FixtureBoundary;end;
procedure TObjectPayload.SetAnimation(Value:Integer);begin FixtureBoundary;Event(Self,'SetAnimation',Value);end;
procedure TObjectPayload.SetFrame(Value:Integer);begin FixtureBoundary;Event(Self,'SetFrame',Value);end;
procedure TObjectPayload.SetCurrentFrame(Value:Integer);begin FixtureBoundary;Event(Self,'SetCurrentFrame',Value);end;
procedure TObjectPayload.SetRate(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.SetLoop(Value:Boolean);begin FixtureBoundary;end;
procedure TObjectPayload.SelectState(Value:Integer);begin FixtureBoundary;end;
procedure TObjectPayload.LoadAttachmentA(Stream:TStream);begin FixtureBoundary;end;
procedure TObjectPayload.LoadAttachmentB(Stream:TStream);begin FixtureBoundary;end;
procedure TObjectPayload.SetActionName(const Value:AnsiString;Mode2:Boolean;Option:Boolean);begin FixtureBoundary;end;
procedure TObjectPayload.SetModelSlot(Value:Integer);begin FixtureBoundary;Event(Self,'SetModelSlot',Value);end;
procedure TObjectPayload.SetVisible(Value:Boolean);begin FixtureBoundary;Event(Self,'SetVisible',Ord(Value));end;
procedure TObjectPayload.SetSubtype(Value:Integer);begin FixtureBoundary;Event(Self,'SetSubtype',Value);end;
procedure TObjectPayload.SetSubtypeFlag(Value:Boolean);begin FixtureBoundary;Event(Self,'SetSubtypeFlag',Ord(Value));end;
procedure TObjectPayload.RefreshActive;begin FixtureBoundary;end;
procedure TObjectPayload.Refresh;begin FixtureBoundary;end;
procedure TObjectPayload.UpdateActive;begin FixtureBoundary;end;
procedure TObjectPayload.ApplyA9(Value:Byte);begin FixtureBoundary;Event(Self,'ApplyA9',Value);end;
procedure TObjectPayload.ApplyB0(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyB1(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyB2(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyB8(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyB9(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyBA(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyC0(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyC1(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyC2(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyC8(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyCA(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyC9(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyCB(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyD0(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyD1(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyD2(Value:Byte);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyD8(Value:Single);begin FixtureBoundary;end;
procedure TObjectPayload.ApplyD9(Value:Byte);begin FixtureBoundary;end;
procedure TPartCC.Load(Stream:TStream);begin FixtureBoundary;end;
procedure TPartD0.Load(Stream:TStream);begin FixtureBoundary;end;

procedure RestoreMachineIndex(Machine:TMachine;Index:Integer);begin FixtureBoundary;end;
function EqualNames(const A,B:AnsiString):Boolean;begin FixtureBoundary;Result:=AnsiSameText(A,B);end;
procedure TRestoreManager.SetIndex(Obj:TObjectPayload;Index:Integer);begin FixtureBoundary;end;
function TObjectPayload.Load(Stream:TStream):Boolean;
var
 ModelClass,BaseName,Name,Discard14,ReferenceKind:AnsiString;
 Byte19:Byte;
 ReferenceName,Discard24,Discard28,ReferenceMember,GroupName,DecalName,StateName,ActionName:AnsiString;
 ActionIndex:Integer;SlotName:AnsiString;SlotIndex,Animation:Integer;AlternateModel:AnsiString;Frame:Integer;
 Flag55,Flag56:Boolean;OldFirst,OldLast:Integer;Flag61:Boolean;OldFrame:Integer;Rate:Single;Flag6D:Boolean;Value74:Integer;Looping:Boolean;
 Value7C,Value80,Value84:Integer;Visible,Flag86:Boolean;ChildTotal,I,J:Integer;
 ChildClass,ChildBase,ChildName:AnsiString;BaseDefinition:TDefinition;Loaded:TObjectPayload;Definition:TDefinition;
 A9:Byte;B0:Single;B1,B2:Byte;B8:Single;B9,BA:Byte;C0:Single;C1,C2:Byte;C8:Single;C9,CA,CB:Byte;D0:Single;D1,D2:Byte;D8:Single;D9:Byte;
 ReservedE8:Int64;ExtensionFlag:Boolean;Time:Single;TimeIndex,Subtype:Integer;SubtypeMode:Byte;
 OldDefinition:TModelDefinition;LoadedCache:TCache;Version:Integer;RotationValue,Vector4CValue,PositionValue,Vector50Value,VectorF4Value,VectorDCValue:TVector3;
begin
 Result:=True;
 if Stream<>nil then begin
  Result:=True;
  A9:=4;B2:=4;BA:=4;C2:=4;CB:=4;D2:=4;
  Index168:=-1;Index16C:=-1;
  Name:=ReadString(Stream);ModelClass:=ReadString(Stream);BaseName:=ReadString(Stream);Discard14:=ReadString(Stream);
  Stream.Read(Byte19,1);
  if Machine<>nil then Machine.Load(Stream);
  if Parameters.Has(Parameters.RenderBase)then PartD0.SetSource(Parameters.RenderBase.Source)else PartD0.SetSource(nil);
  Stream.Read(ReservedE8,8);
  Range:=Scene.SourceModel.Range;
  ReferenceKind:=ReadString(Stream);
  Reference:=nil;ReferenceAux:=nil;
  if EqualNames(ReferenceKind,ReferenceTags[0])then begin
   ReferenceName:=ReadString(Stream);Discard24:=ReadString(Stream);Discard28:=ReadString(Stream);ReferenceMember:=ReadString(Stream);
   if Player<>nil then QueueReference(Player.Services,Self,0,0,0,ReferenceName,ReferenceMember);
  end else if EqualNames(ReferenceKind,ReferenceTags[1])then begin
   GroupName:=ReadString(Stream);if Player<>nil then QueueReference(Player.Services,Self,1,0,0,GroupName,'');
  end else if EqualNames(ReferenceKind,ReferenceTags[2])then begin
   ReferenceName:=ReadString(Stream);if Player<>nil then QueueReference(Player.Services,Self,2,0,0,ReferenceName,'');
  end else if EqualNames(ReferenceKind,ReferenceTags[3])then begin
   Stream.Read(I,4);Stream.Read(J,4);if Player<>nil then QueueReference(Player.Services,Self,3,I,J,'','');
  end else if EqualNames(ReferenceKind,ReferenceTags[4])then begin
   Stream.Read(I,4);if Player<>nil then QueueReference(Player.Services,Self,4,I,0,'','');
  end else if EqualNames(ReferenceKind,ReferenceTags[5])then begin
   Stream.Read(I,4);if Player<>nil then QueueReference(Player.Services,Self,5,I,0,'','');
  end else if EqualNames(ReferenceKind,ReferenceTags[6])then begin
   Stream.Read(I,4);if Player<>nil then QueueReference(Player.Services,Self,6,I,0,'','');
  end;
  Stream.Read(VectorB8,12);Stream.Read(Value140,4);Stream.Read(Flag150,1);Flag150:=False;
  StateName:=ReadString(Stream);
  Stream.Read(Animation,4);Stream.Read(Frame,4);Stream.Read(Flag55,1);Stream.Read(Flag56,1);
  Stream.Read(OldFirst,4);Stream.Read(OldLast,4);Stream.Read(Flag61,1);Stream.Read(OldFrame,4);Stream.Read(Rate,4);Stream.Read(Flag6D,1);Stream.Read(Value74,4);Stream.Read(Looping,1);
  ActionName:=ReadString(Stream);Stream.Read(ActionIndex,4);SlotName:=ReadString(Stream);Stream.Read(SlotIndex,4);
  Stream.Read(SubtypeMode,1);Stream.Read(Subtype,4);Stream.Read(Value7C,4);Stream.Read(Value80,4);Stream.Read(Value84,4);
  AlternateModel:=ReadString(Stream);Stream.Read(RotationValue,12);
  Stream.Read(I,4);
  if(GameServices[0]^.RestoreManager<>nil)and(I<>Index174)then GameServices[0]^.RestoreManager.SetIndex(Self,I);
  Stream.Read(PositionValue,12);Stream.Read(Time,4);Stream.Read(Vector50Value,12);Stream.Read(Visible,1);Stream.Read(TimeIndex,4);Stream.Read(Vector4CValue,12);Stream.Read(Flag86,1);Stream.Read(VectorDCValue,12);Stream.Read(VectorF4Value,12);
  PartD4.Load(Stream);
  DecalName:=ReadString(Stream);
  if(DecalName<>'')and(DecalName<>'null')then begin
   if Decal=nil then begin
    Decal:=CreateDecal(GameServices[0]^.Decals,GameServices[0]^.RestoreManager,DecalName);Decal.Owner:=Self;DecalName:=Decal.Name;
   end;
   Decal.Load(Stream);Decal.Name:=DecalName;
  end;
  PartD0.Load(Stream);PartCC.Load(Stream);
  Stream.Read(A9,1);Stream.Read(B0,4);Stream.Read(B1,1);Stream.Read(B2,1);Stream.Read(B8,4);Stream.Read(B9,1);Stream.Read(BA,1);Stream.Read(C0,4);Stream.Read(C1,1);Stream.Read(C2,1);Stream.Read(C8,4);Stream.Read(CA,1);Stream.Read(C9,1);Stream.Read(CB,1);Stream.Read(D0,4);Stream.Read(D1,1);Stream.Read(D2,1);Stream.Read(D8,4);Stream.Read(D9,1);
  if not Parameters.Has(Parameters.StateBase)then begin ReadString(Stream);ReadString(Stream);end
  else begin SetStartName(ReadString(Stream));SetEndName(ReadString(Stream));end;
  if Render is NativeRenderClass then begin
   Render.Load(Stream);
   if Parameters.Has(Parameters.StateBase)and Parameters.StateBase.Enabled and Parameters.StateBase.Flag4C and not Parameters.StateBase.Flag4D and Flag19C then begin
    Render.SetMode14(Parameters.StateBase.Mode14);Render.SetMode15(Parameters.StateBase.Mode15);Render.SetMode16(Parameters.StateBase.Mode16);Render.SetVector(Parameters.StateBase.Vector18);Render.SetScale(Parameters.StateBase.Scale30);Render.SetEnabled(Parameters.StateBase.Enabled);
    Render.Value50:=Parameters.StateBase.Value40;Render.SetMode3C(Parameters.StateBase.Mode3C);Render.SetMode3D(Parameters.StateBase.Mode3D);Render.SetMode3E(Parameters.StateBase.Mode3E);Render.SetMode3F(Parameters.StateBase.Mode3F);
   end;
  end;
  Stream.Read(Value188,4);Stream.Read(Value18C,4);Stream.Read(Flag190,1);Stream.Read(Value170,4);
  LoadedCache:=nil;Stream.Read(I,4);if I=1 then begin LoadedCache:=TCacheClass(NativeCacheClass).Create;LoadedCache.Load(Stream);end;
  Stream.Read(Version,4);
  if Version>=1 then begin Stream.Read(SkipChildren,1);if SkipChildren then PrepareSkippedChildren;end;
  if Version>=2 then begin Stream.Read(ExtensionFlag,1);SetFlagA(ExtensionFlag);Stream.Read(ExtensionFlag,1);SetFlagB(ExtensionFlag);end;
  if Version>=4 then Stream.Read(ValueC4,4);
  SetName(Name);SetByte19(Byte19);
  if(AlternateModel<>'')and not EqualNames(ModelName,AlternateModel)then begin
   { The old definition is a borrowed view; SetModelName retains ownership. }
   OldDefinition:=Model.Definition;SetModelName(AlternateModel);
   if Model.Definition.Identity<>OldDefinition.Identity then ChangedDefinition(Model,OldDefinition);
  end;
  if Animation>Model.Definition.Count-1 then Animation:=0;
  SetAnimation(Animation);
  if Frame>Model.Definition.Item(Animation).Count-1 then Frame:=0;
  SetFrame(Frame);SetRate(Rate);SetLoop(Looping);
  Model.FrameBC:=-1;Model.Frame12C:=-1;
  if Active and(Machine<>nil)then begin
   J:=StateSelectorIndex(Parameters.StateSelector);
   if J>=0 then begin I:=Machine.CurrentIndex;SelectState(J);RestoreMachineIndex(Machine,I);end;
  end;
  Stream.Read(ChildTotal,4);
  for I:=0 to ChildTotal-1 do begin
   ChildClass:=ReadString(Stream);ChildBase:=ReadString(Stream);ChildName:=ReadString(Stream);
   if not SkipChildren then Loaded:=CreateChild(ChildClass,ChildBase,False)else Loaded:=nil;
   if Loaded<>nil then Result:=Loaded.Load(Stream)
   else begin
    BaseDefinition:=GameServices[0]^.Definitions.Find(ChildClass);
    if BaseDefinition<>nil then begin
     Definition:=BaseDefinition.FindObject(ChildBase);
     if Definition<>nil then begin
      Loaded:=NewObject(NativeObjectClass);Loaded.SetPayload(Definition.Payload);Loaded.SetPlayer(Player);
      Loaded.Initialize(Definition.Settings,Origin[0],0,0,0,0,0,0,0);Result:=Loaded.Load(Stream);
     end;
    end;
    if Loaded=nil then Result:=False;
    if not Result then Break;
   end;
  end;
  if(Version>=2)and Parameters.Has(Parameters.LoadConfig)then begin
   if Parameters.LoadConfig.LoadA then begin Stream.Read(I,4);if I>0 then LoadAttachmentA(Stream);end;
   if Parameters.LoadConfig.LoadB then begin Stream.Read(I,4);if I>0 then LoadAttachmentB(Stream);end;
  end;
  if Time>0 then Player.ApplyTime(Self,TimeIndex-1,Time);
  SetActionName(ActionName,Mode=2,False);
  if Animation>Model.Definition.Count-1 then begin Animation:=0;SetAnimation(Animation);end;
  if Frame>Model.Definition.Item(Animation).Count-1 then Frame:=0;
  SetFrame(Frame);
  if OldLast>OldFirst then SetCurrentFrame(RoundSingle(FirstFrame+(LastFrame-FirstFrame)*((OldFrame-OldFirst)/(OldLast-OldFirst))))else SetCurrentFrame(OldFrame);
  if Active and(LastFrame-FirstFrame>0)and not Model.FlagD0 then
   for I:=0 to ChildCount-1 do
    if(Child(I) is NativeObjectClass)and Child(I).Parameters.Flags.Flag25 and Child(I).Parameters.Has(Child(I).Parameters.Attachment)and(Child(I).Parameters.Attachment.Mode=2)and(Child(I).LastFrame-Child(I).FirstFrame>0)then
     Child(I).SetCurrentFrame(Child(I).FirstFrame+RoundSingle((Child(I).LastFrame-Child(I).FirstFrame)*((CurrentFrame-FirstFrame)/(LastFrame-FirstFrame))));
  if Model.LibraryView<>nil then begin
   I:=Model.LibraryView.Names.IndexOf(SlotName);
   if(I>=0)and(I<Model.LibraryView.Names.Count)then SetModelSlot(I);
  end;
  SetVisible(Visible);SetFlag86(Flag86);
  Rotation.Assign(RotationValue);Vector4C.Assign(Vector4CValue);Position.Assign(PositionValue);Vector50.Assign(Vector50Value);
  VectorF4.X:=VectorF4Value.X;VectorF4.Y:=VectorF4Value.Y;VectorF4.Z:=VectorF4Value.Z;
  VectorDC.X:=VectorDCValue.X;VectorDC.Y:=VectorDCValue.Y;VectorDC.Z:=VectorDCValue.Z;
  if SubtypeMode>0 then begin SetSubtype(Subtype);SetSubtypeFlag(SubtypeMode=1);end;
  if Active then RefreshActive;
  NotifyVector(Rotation);NotifyVector(Position);Refresh;
  if(Cache<>nil)and(LoadedCache<>nil)then begin Cache.CopyFrom(LoadedCache);LoadedCache.Free;end
  else if LoadedCache<>nil then LoadedCache.Free;
  if Active then UpdateActive;
  if Parameters.Has(Parameters.StateBase)and not Parameters.Frozen(Parameters.StateBase)then begin
   ApplyA9(A9);ApplyB0(B0);ApplyB1(B1);ApplyB2(B2);ApplyB8(B8);ApplyB9(B9);ApplyBA(BA);ApplyC0(C0);ApplyC1(C1);ApplyC2(C2);ApplyC8(C8);ApplyCA(CA);ApplyC9(C9);ApplyCB(CB);ApplyD0(D0);ApplyD1(D1);ApplyD2(D2);ApplyD8(D8);ApplyD9(D9);
  end;
 end;
end;

end.
