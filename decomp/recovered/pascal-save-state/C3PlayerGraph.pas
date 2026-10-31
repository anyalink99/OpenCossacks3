unit C3PlayerGraph;
interface
uses Classes,SysUtils,C3MapState,C3MachineState,C3StateWire,C3ObjectGraph,C3PlayerGraphGlobals;
type
 TPlayerPayload=class;TPlayers=class;
 TBaseLibrary=class;
 TBaseView=class
  Gap004:array[0..$B]of Byte;Name:AnsiString;Gap014:array[0..$B]of Byte;StartName,EndName:AnsiString;Flag28,Flag29:Boolean;Pad02A:Word;Value2C,Value30:Integer;Subtypes:TBaseLibrary;
 end;
 TBaseLibrary=class
  function Find(const Name:AnsiString):TBaseView;
  function FindObject(const Name:AnsiString):C3ObjectGraph.TDefinition;
 end;
 TPlayerServicesView=class
  function Bases:TBaseLibrary;
 end;
 TPositionView=class
  Gap004:array[0..$17]of Byte;X,Y,Z:Single;
 end;
 TObjectPayload=C3ObjectGraph.TObjectPayload;
 TObjectSet=class
  Gap004:array[0..$F]of Byte;Slots:Pointer;
  function Count:Integer;function Item(Index:Integer):TObjectPayload;function Find(Name:AnsiString):TObjectPayload;
 end;
 TGroupView=class procedure Load(Stream:TStream;Side:Byte);end;
 TCommands=class
  procedure Clear;function Add:TGroupView;
  procedure Save(Stream:TStream;Side:Byte);procedure Load(Stream:TStream;Side:Byte);
 end;
 TExtraItem=class
  procedure Save(Stream:TStream);procedure Load(Stream:TStream);
 end;
 TExtraList=class
  function Count:Integer;function Item(Index:Integer):TExtraItem;function Add:TExtraItem;
  procedure Clear;procedure Save(Stream:TStream);procedure Load(Stream:TStream);
 end;
 TVector3=array[0..2]of Single;
 PVector3=^TVector3;
 TPlayerPayload=class
  Services:TPlayers;Base:TBaseView;Name:AnsiString;
  Friends,Enemies:Pointer;Objects:TObjectSet;Side:Byte;Pad01D:array[0..2]of Byte;
  Value20:Integer;StartMachine,EndMachine:TMachine;
  Flag2C,Flag2D:Boolean;Pad02E:Word;Commands:TCommands;
  Value34,Value38,Value3C,Value40:Integer;Flag44:Boolean;Pad045:array[0..6]of Byte;
  Value4C,Value50,Value54:Integer;Text58,Text5C,Text60,Text64:AnsiString;Extras:TExtraList;
  Gap06C:array[0..$10]of Byte;Flag7D,Flag7E,Flag7F:Boolean;
  function FriendCount:Integer;function EnemyCount:Integer;
  function FindObject(Name:AnsiString):TObjectPayload;function Creator:TObjectPayload;function Definitions:TBaseLibrary;procedure Attach(Value:TObjectPayload);
  function ObjectCount:Integer;function ObjectAt(Index:Integer):TObjectPayload;
  procedure SetBase(Value:TBaseView);procedure SetStartName(const Value:AnsiString);procedure SetEndName(const Value:AnsiString);procedure SetValue34(Value:Integer);procedure SetValue38(Value:Integer);procedure Clear;procedure DeleteObject(Value:TObjectPayload);
  function CreateObject(const ClassName,BaseName:AnsiString;Position:TVector3;Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7:Integer):TObjectPayload;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
TCurrentSide=record Value:Byte;end;
 TScenario=class
  procedure Save(Stream:TStream);procedure Load(Stream:TStream;Merge:Boolean);
 end;
 TScenarioList=class
  function Item(Index:Integer):TScenario;property Entries[Index:Integer]:TScenario read Item;
 end;
 TPlayerScenarios=class
  Items:TScenarioList;Gap008:Integer;Machine:TMachine;Selected:TScenario;
  procedure Reset;procedure Clear;function Count:Integer;function Add:TScenario;
  function Find(const Name:AnsiString):TScenario;function CurrentName:AnsiString;
  procedure SelectName(const Name:AnsiString);function Item(Index:Integer):TScenario;
  procedure Save(Stream:TStream);procedure Load(Stream:TStream;Merge:Boolean);
 end;

 TReferenceEntry=class
  Owner:TObjectPayload;Kind:Byte;Pad009:array[0..2]of Byte;Index,SubIndex:Integer;Name,Member:AnsiString;
 end;
 TReferenceEntries=array[0..$1FFFFFF]of TReferenceEntry;PReferenceEntries=^TReferenceEntries;
 TReferenceQueue=class
  Gap004:Integer;Data:PReferenceEntries;Count:Integer;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;procedure V44;virtual;abstract;procedure V48;virtual;abstract;procedure Clear;virtual;abstract;
 end;
 TPlayerItems=class Gap004:Integer;Data:Pointer;Count:Integer;function Item(Index:Integer):TPlayerPayload;end;
 TViewerServices=class Gap004:array[0..$AB]of Byte;Services:TPlayerServicesView;end;
 TViewer=class Gap004:array[0..$2F]of Byte;Services:TViewerServices;end;
 TProject=class function Viewer:TViewer;end;
 TPlayers=class
  Gap004:array[0..$2B]of Byte;Items:TPlayerItems;Project:TProject;Gap038:array[0..$4F]of Byte;References:TReferenceQueue;
  function Count:Integer;function Item(Index:Integer):TPlayerPayload;function Bases:TBaseLibrary;
  function RuntimeServices:TPlayerServicesView;function FindPlayer(Name:AnsiString):TPlayerPayload;
  function FindObject(PlayerName,ObjectName:AnsiString):TObjectPayload;function GlobalObject(Index:Integer):TObject;
  procedure FinishLoad;
 end;
function DecodeGroupHandle(Handle:Integer;Players:TPlayers):TObject;
function FindGlobal(Service:TPlayerServicesView;Index:Integer):TObject;
function FindGroup(Commands:TCommands;const Name:AnsiString):TObject;
function GroupAt(Commands:TCommands;Index:Integer):TObject;
function CommandCount(Commands:TCommands):Integer;
var CurrentSide:array[0..0]of PByte;NativeObjectClass:TClass;
procedure SetCapacity(Slots:Pointer;Count:Integer);
procedure SaveCommands(Commands:TCommands;Stream:TStream;Side:Byte);
procedure LoadCommands(Commands:TCommands;Stream:TStream;Side:Byte);
function PlayerSideAddress:Pointer;
implementation
function PlayerSideAddress:Pointer;begin Result:=@PlayerSide;end;
procedure Boundary;begin raise Exception.Create('Native player payload boundary');end;
procedure SetCapacity(Slots:Pointer;Count:Integer);begin Boundary;end;
procedure SaveCommands(Commands:TCommands;Stream:TStream;Side:Byte);begin Boundary;end;
procedure LoadCommands(Commands:TCommands;Stream:TStream;Side:Byte);begin Boundary;end;
procedure TScenario.Save(Stream:TStream);begin Boundary;end;
procedure TScenario.Load(Stream:TStream;Merge:Boolean);begin Boundary;end;
function TScenarioList.Item(Index:Integer):TScenario;begin Boundary;Result:=nil;end;
procedure TPlayerScenarios.Reset;begin Boundary;end;
procedure TPlayerScenarios.Clear;begin Boundary;end;
function TPlayerScenarios.Count:Integer;begin Boundary;Result:=0;end;
function TPlayerScenarios.Add:TScenario;begin Boundary;Result:=nil;end;
function TPlayerScenarios.Find(const Name:AnsiString):TScenario;begin Boundary;Result:=nil;end;
function TPlayerScenarios.CurrentName:AnsiString;begin Boundary;Result:='';end;
procedure TPlayerScenarios.SelectName(const Name:AnsiString);begin Reset;Selected:=Find(Name);end;
function TPlayerScenarios.Item(Index:Integer):TScenario;begin Boundary;Result:=nil;end;
procedure TPlayerScenarios.Save(Stream:TStream);
var N:Integer;Name:AnsiString;
begin if Stream<>nil then begin N:=Count;Stream.Write(N,4);for N:=0 to Count-1 do Item(N).Save(Stream);Machine.Save(Stream);Name:=CurrentName;WriteString(Stream,Name);end;end;
procedure TPlayerScenarios.Load(Stream:TStream;Merge:Boolean);
var N,I:Integer;Name:AnsiString;
begin if Stream<>nil then begin if not Merge then Clear;Stream.Read(N,4);for I:=0 to N-1 do Add.Load(Stream,False);Machine.Load(Stream);Name:=ReadString(Stream);SelectName(Name);end;end;
function TBaseLibrary.Find(const Name:AnsiString):TBaseView;begin Boundary;Result:=nil;end;
function TPlayerServicesView.Bases:TBaseLibrary;begin Boundary;Result:=nil;end;
function TObjectSet.Count:Integer;begin Boundary;Result:=0;end;
function TObjectSet.Item(Index:Integer):TObjectPayload;begin Boundary;Result:=nil;end;
procedure TCommands.Save(Stream:TStream;Side:Byte);begin Boundary;end;
procedure TGroupView.Load(Stream:TStream;Side:Byte);begin Boundary;end;
procedure TCommands.Clear;begin Boundary;end;
function TCommands.Add:TGroupView;begin Boundary;Result:=nil;end;
procedure TCommands.Load(Stream:TStream;Side:Byte);
var SelfHome:TCommands absolute Self;StreamHome:TStream absolute Stream;N,I:Integer;
begin if Stream<>nil then begin Clear;ReadString(Stream);Stream.Read(N,4);for I:=0 to N-1 do Add.Load(Stream,Side);end;end;
procedure TExtraItem.Save(Stream:TStream);begin Boundary;end;
procedure TExtraItem.Load(Stream:TStream);begin Boundary;end;
function TExtraList.Count:Integer;begin Boundary;Result:=0;end;
function TExtraList.Item(Index:Integer):TExtraItem;begin Boundary;Result:=nil;end;
function TExtraList.Add:TExtraItem;begin Boundary;Result:=nil;end;
procedure TExtraList.Clear;begin Boundary;end;
function TPlayerPayload.FriendCount:Integer;begin Boundary;Result:=0;end;
function TPlayerPayload.EnemyCount:Integer;begin Boundary;Result:=0;end;
function TPlayerPayload.ObjectCount:Integer;begin Result:=Objects.Count;end;
function TPlayerPayload.ObjectAt(Index:Integer):TObjectPayload;begin Result:=Objects.Item(Index);end;
procedure TPlayerPayload.SetStartName(const Value:AnsiString);begin Boundary;end;
procedure TPlayerPayload.SetEndName(const Value:AnsiString);begin Boundary;end;
procedure TPlayerPayload.SetValue34(Value:Integer);begin Boundary;end;
procedure TPlayerPayload.SetValue38(Value:Integer);begin Boundary;end;
procedure TPlayerPayload.SetBase(Value:TBaseView);
begin if(Value<>Base)and(Value<>nil)then begin Base:=Value;SetStartName(Base.StartName);SetEndName(Base.EndName);Flag2C:=Base.Flag28;Flag2D:=Base.Flag29;SetValue34(Base.Value2C);SetValue38(Base.Value30);Value3C:=0;Value40:=0;end;end;
procedure TPlayerPayload.Clear;var I:Integer;begin for I:=Objects.Count-1 downto 0 do DeleteObject(ObjectAt(I));end;
procedure TPlayerPayload.DeleteObject(Value:TObjectPayload);begin Boundary;end;
function TPlayerPayload.CreateObject(const ClassName,BaseName:AnsiString;Position:TVector3;Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7:Integer):TObjectPayload;
var BaseValue:TBaseView;Subtypes:TBaseLibrary;Definition:C3ObjectGraph.TDefinition;
begin
 Result:=nil;
 if(Creator<>nil)and(Definitions<>nil)then begin
  BaseValue:=Definitions.Find(ClassName);if BaseValue<>nil then Subtypes:=BaseValue.Subtypes else Subtypes:=nil;
  if Subtypes<>nil then begin
   Definition:=Subtypes.FindObject(BaseName);
   if Definition<>nil then begin
    Result:=Creator.NewObject(NativeObjectClass);Result.SetPayload(Definition.Payload);Result.SetPlayer(C3ObjectGraph.TPlayerView(Self));
    Result.Initialize(Definition.Settings,C3ObjectGraph.PVector3(@Position),Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7);Attach(Result);
   end;
  end;
 end;
end;
procedure TExtraList.Save(Stream:TStream);
var N,I:Integer;
begin if Stream<>nil then begin N:=Count;Stream.Write(N,4);for I:=0 to N-1 do Item(I).Save(Stream);WriteZeros(Stream,8);end;end;
procedure TExtraList.Load(Stream:TStream);
var N,I:Integer;
begin if Stream<>nil then begin Clear;Stream.Read(N,4);for I:=0 to N-1 do Add.Load(Stream);Stream.Seek(Int64(8),soCurrent);end;end;
procedure TPlayerPayload.Save(Stream:TStream);
begin Boundary;end;
procedure TPlayerPayload.Load(Stream:TStream);
var N:Integer;BaseName,ClassName,ObjectName:AnsiString;I:Integer;Position:TVector3;BaseValue:TBaseView;Obj:TObjectPayload;
begin
 if Stream<>nil then begin
  Clear;
  if not ReadTag(Stream,'PlayerBegin')then Exit;
  BaseName:=ReadString(Stream);BaseValue:=Services.Bases.Find(BaseName);if BaseValue<>nil then SetBase(BaseValue);
  Name:=ReadString(Stream);Stream.Read(PlayerSide,1);Stream.Read(Flag7F,1);Stream.Read(Flag7E,1);Stream.Read(Flag7D,1);
  Stream.Read(N,4);Stream.Read(N,4);Stream.Read(Side,1);Stream.Read(Value20,4);
  StartMachine.Load(Stream);StartMachine.Owner:=Self;EndMachine.Load(Stream);EndMachine.Owner:=Self;
  Stream.Read(Flag2C,1);Stream.Read(Flag2D,1);Stream.Read(Value34,4);Stream.Read(Value38,4);Stream.Read(Value3C,4);Stream.Read(Value40,4);
  Stream.Read(N,4);SetCapacity(Objects.Slots,N);
  for I:=0 to N-1 do begin
   if not ReadTag(Stream,'GameObjectBegin')then Exit;
   ClassName:=ReadString(Stream);ObjectName:=ReadString(Stream);Stream.Read(Position,12);
   Obj:=CreateObject(ClassName,ObjectName,Position,0,0,0,0,0,0,0);
   if Obj<>nil then Obj.Load(Stream);
   if not ReadTag(Stream,'GameObjectEnd')then Exit;
  end;
  LoadCommands(Commands,Stream,PlayerSide);Stream.Read(Flag44,1);Stream.Read(Value4C,4);Stream.Seek(Int64(4),soCurrent);
  Stream.Read(Value50,4);Stream.Read(Value54,4);Text58:=ReadString(Stream);Text5C:=ReadString(Stream);Text60:=ReadString(Stream);Text64:=ReadString(Stream);
  Stream.Seek(Int64(16),soCurrent);Extras.Load(Stream);ReadTag(Stream,'PlayerEnd');
 end;
end;
function TPlayerPayload.FindObject(Name:AnsiString):TObjectPayload;begin Result:=Objects.Find(Name);end;
function TPlayerPayload.Creator:TObjectPayload;begin Boundary;Result:=nil;end;
function TPlayerPayload.Definitions:TBaseLibrary;begin Boundary;Result:=nil;end;
procedure TPlayerPayload.Attach(Value:TObjectPayload);begin Boundary;end;
function TObjectSet.Find(Name:AnsiString):TObjectPayload;begin Boundary;Result:=nil;end;
function TBaseLibrary.FindObject(const Name:AnsiString):C3ObjectGraph.TDefinition;begin Boundary;Result:=nil;end;
function TPlayerItems.Item(Index:Integer):TPlayerPayload;begin Boundary;Result:=nil;end;
function TPlayers.Item(Index:Integer):TPlayerPayload;begin Boundary;Result:=nil;end;
function TPlayers.Count:Integer;begin Boundary;Result:=0;end;
function TPlayers.Bases:TBaseLibrary;begin Boundary;Result:=nil;end;
function TProject.Viewer:TViewer;begin Boundary;Result:=nil;end;
function TPlayers.RuntimeServices:TPlayerServicesView;begin Result:=Project.Viewer.Services.Services;end;
function TPlayers.FindPlayer(Name:AnsiString):TPlayerPayload;
var I:Integer;
begin Result:=nil;for I:=0 to Count-1 do if EqualNames(Item(I).Name,Name)then begin Result:=Item(I);Break;end;end;
function TPlayers.FindObject(PlayerName,ObjectName:AnsiString):TObjectPayload;
var Player:TPlayerPayload;
begin Player:=FindPlayer(PlayerName);if Player<>nil then Result:=Player.FindObject(ObjectName)else Result:=nil;end;
function FindGlobal(Service:TPlayerServicesView;Index:Integer):TObject;begin Boundary;Result:=nil;end;
function TPlayers.GlobalObject(Index:Integer):TObject;begin Result:=FindGlobal(RuntimeServices,Index);end;
function FindGroup(Commands:TCommands;const Name:AnsiString):TObject;begin Boundary;Result:=nil;end;
function GroupAt(Commands:TCommands;Index:Integer):TObject;begin Boundary;Result:=nil;end;
function CommandCount(Commands:TCommands):Integer;begin Boundary;Result:=0;end;
function DecodeGroupHandle(Handle:Integer;Players:TPlayers):TObject;begin Boundary;Result:=nil;end;
procedure TPlayers.FinishLoad;begin Boundary;end;
end.
