unit C3PlayerPayload;
interface
uses Classes,SysUtils,C3MapState,C3MachineState,C3StateWire;
type
 TPlayerPayload=class;
 TBaseView=class
  Gap004:array[0..$B]of Byte;Name:AnsiString;Gap014:array[0..$B]of Byte;StartName,EndName:AnsiString;Flag28,Flag29:Boolean;Pad02A:Word;Value2C,Value30:Integer;
 end;
 TBaseLibrary=class
  function Find(const Name:AnsiString):TBaseView;
 end;
 TPlayerServicesView=class
  function Bases:TBaseLibrary;
 end;
 TPositionView=class
  Gap004:array[0..$17]of Byte;X,Y,Z:Single;
 end;
 TObjectPayload=class
  Gap004:array[0..$3F]of Byte;Position:TPositionView;
  function ClassName:AnsiString;function BaseName:AnsiString;
  procedure Save(Stream:TStream);procedure Load(Stream:TStream);
 end;
 TObjectSet=class
  Gap004:array[0..$F]of Byte;Slots:Pointer;
  function Count:Integer;function Item(Index:Integer):TObjectPayload;
 end;
 TCommands=class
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
  Services:TPlayerServicesView;Base:TBaseView;Name:AnsiString;
  Friends,Enemies:Pointer;Objects:TObjectSet;Side:Byte;Pad01D:array[0..2]of Byte;
  Value20:Integer;StartMachine,EndMachine:TMachine;
  Flag2C,Flag2D:Boolean;Pad02E:Word;Commands:TCommands;
  Value34,Value38,Value3C,Value40:Integer;Flag44:Boolean;Pad045:array[0..6]of Byte;
  Value4C,Value50,Value54:Integer;Text58,Text5C,Text60,Text64:AnsiString;Extras:TExtraList;
  Gap06C:array[0..$10]of Byte;Flag7D,Flag7E,Flag7F:Boolean;
  function FriendCount:Integer;function EnemyCount:Integer;
  function ObjectCount:Integer;function ObjectAt(Index:Integer):TObjectPayload;
  procedure SetBase(Value:TBaseView);procedure SetStartName(const Value:AnsiString);procedure SetEndName(const Value:AnsiString);procedure SetValue34(Value:Integer);procedure SetValue38(Value:Integer);procedure Clear;procedure DeleteObject(Value:TObjectPayload);
  function CreateObject(const ClassName,BaseName:AnsiString;Position:PVector3;Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7:Integer):TObjectPayload;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
type TCurrentSide=record Value:Byte;end;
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
var CurrentSide:array[0..0]of PByte;
procedure SetCapacity(Slots:Pointer;Count:Integer);
procedure SaveCommands(Commands:TCommands;Stream:TStream;Side:Byte);
procedure LoadCommands(Commands:TCommands;Stream:TStream;Side:Byte);
implementation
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
function TObjectPayload.ClassName:AnsiString;begin Boundary;Result:='';end;
function TObjectPayload.BaseName:AnsiString;begin Boundary;Result:='';end;
procedure TObjectPayload.Save(Stream:TStream);begin Boundary;end;
procedure TObjectPayload.Load(Stream:TStream);begin Boundary;end;
function TObjectSet.Count:Integer;begin Boundary;Result:=0;end;
function TObjectSet.Item(Index:Integer):TObjectPayload;begin Boundary;Result:=nil;end;
procedure TCommands.Save(Stream:TStream;Side:Byte);begin Boundary;end;
procedure TCommands.Load(Stream:TStream;Side:Byte);begin Boundary;end;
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
function TPlayerPayload.CreateObject(const ClassName,BaseName:AnsiString;Position:PVector3;Arg1,Arg2,Arg3,Arg4,Arg5,Arg6,Arg7:Integer):TObjectPayload;begin Boundary;Result:=nil;end;
procedure TExtraList.Save(Stream:TStream);
var N,I:Integer;
begin if Stream<>nil then begin N:=Count;Stream.Write(N,4);for I:=0 to N-1 do Item(I).Save(Stream);WriteZeros(Stream,8);end;end;
procedure TExtraList.Load(Stream:TStream);
var N,I:Integer;
begin if Stream<>nil then begin Clear;Stream.Read(N,4);for I:=0 to N-1 do Add.Load(Stream);Stream.Seek(Int64(8),soCurrent);end;end;
procedure TPlayerPayload.Save(Stream:TStream);
begin Boundary;end;
procedure TPlayerPayload.Load(Stream:TStream);
begin Boundary;end;
end.
