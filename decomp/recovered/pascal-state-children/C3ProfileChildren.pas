unit C3ProfileChildren;
// Borrowed OSW/globals views. Native storage, parser and services remain explicit.
interface
uses Classes,SysUtils,C3StateWire,C3ChildValues;
type TNode=class
 function Count:Integer;function Section(Index:Integer):TNode;function Add(const Name:AnsiString):TNode;
 function GetString(const Key,Default:AnsiString):AnsiString;function GetInteger(const Key:AnsiString;Default:Integer):Integer;
 function GetFloat(const Key:AnsiString;Default:Single):Single;
 procedure PutString(const Key,Value:AnsiString);procedure PutInteger(const Key:AnsiString;Value:Integer);
 procedure PutFloat(const Key:AnsiString;Value:Single);procedure PutBoolean(const Key:AnsiString;Value:Boolean);
 end;
 TGlobalValue=class Name:AnsiString;Size:Integer;Serialized:Boolean;Pad00D:array[0..2]of Byte;
  TypeName:AnsiString;Kind,ArchiveIndex:Integer;end;
 TGlobalsState=class;
 TScriptType=class
  Gap004:array[0..39]of Byte;Kind:Byte;
  procedure V00;virtual;procedure V04;virtual;function Size:Integer;virtual;end;
 TTypeRegistry=class function Find(const Name:AnsiString):TScriptType;end;
 TGlobalLibraries=class function IndexOf(Key:Pointer):Integer;function StateAt(Index:Integer):TGlobalsState;end;
 TScriptContext=class
 Gap004:array[0..175]of Byte;Types:TTypeRegistry;
 function Libraries:TGlobalLibraries;function TypeCount:Integer;function TypeAt(Index:Integer):TScriptType;
 function SameType(A,B:TScriptType;Skip:Boolean):Boolean;
 procedure ReadValue(Stream:TStream;Value,DestType:TScriptType;Dest:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback,Compatible:Boolean);
 function FindType(const Name:AnsiString;Mode:Byte):TScriptType;
 function ValueSize(Value:TScriptType;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean):Integer;
 procedure WriteValue(Stream:TStream;Value:TScriptType;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean);end;
 TGlobalsState=class OwnerID:Pointer;
 procedure Clear;function Count:Integer;function ValueAt(Index:Integer):TGlobalValue;
 function Add(const Name,TypeName:AnsiString;Size:Integer):Integer;
 function RawCount:Integer;function SerialCount:Integer;function DataAt(Index:Integer):Pointer;
 procedure WriteCore(Stream:TStream);procedure ReadCore(Stream:TStream);
 function LibraryKey:Pointer;function Resolve(const Name,TypeName:AnsiString;Size:Integer):Pointer;
 procedure ReadParser(Parser:TNode);procedure WriteParser(Parser:TNode);
 end;
 THAlign=(halLeft,halRight,halMiddle,halRightWidth,halParentLeft,halParentRight,halParentMiddle,halParentRightWidth);
 TVAlign=(valTop,valBottom,valMiddle,valBottomHeight);
 TGUIState=class
 Gap004:array[0..95]of Byte;
 Visible:Boolean;
 Gap065:array[0..58]of Byte;
 Width:Integer;
 Height:Integer;
 LogicWidth:Integer;
 LogicHeight:Integer;
 Cursor:Integer;
 VAlign:TVAlign;
 HAlign:THAlign;
 Gap0B6:array[0..1]of Byte;
 PositionX:Integer;
 PositionY:Integer;
 Rotation:Single;
 NoZWrite:Boolean;
 AllowScroll:Boolean;
 Gap0C6:array[0..21]of Byte;
 UserBlend:Single;
 Gap0E0:array[0..27]of Byte;
 StringTag:AnsiString;
 procedure Save(Node:TNode);end;
 TCycleState=class
 Gap004:array[0..19]of Byte;
 MoveStep:Single;
 TurnStep:Single;
 IdleName:AnsiString;
 Gap024:array[0..7]of Byte;
 ExecuteStateName:AnsiString;
 Gap030:array[0..3]of Byte;
 Mode:Byte;
 procedure SetAction(Value:Integer);procedure SetAnimation(const Name:AnsiString);procedure SetNumber(Value:Integer);procedure SetPreset(const Name:AnsiString);
 procedure Load(Node:TNode);end;
 TModeNames=array[0..5]of AnsiString;PModeNames=^TModeNames;
 TProfileOperation=(prCount,prSection,prAddNode,prString,prInteger,prFloat,prPutString,prPutInteger,prPutFloat,prPutBoolean,
 prClear,prGlobalsCount,prValue,prAddGlobal,prAction,prAnimation,prNumber,prPreset,prNameIndex,prContext,prFindType,prValueSize,prWriteValue,prRawCount,prSerialCount,prData,prLibraries,prTypeCount,prTypeAt,prSameType,prReadValue,prLibraryKey,prResolve,prFindBuiltin,prRegistryFind,prLog,prTypeSize);
 TValueCall=record Stream:TStream;Value,DestType:TScriptType;Data:Pointer;Name:AnsiString;Owner:Pointer;UseCallback,Compatible:Boolean;end;
 TResolveCall=record Name,TypeName:AnsiString;Size:Integer;end;
 TProfileHook=function(Op:TProfileOperation;Instance:TObject;A,B,C,D:Pointer):Pointer;
var ProfileHook:TProfileHook;HAlignNames:array[THAlign]of AnsiString;VAlignNames:array[TVAlign]of AnsiString;
 ActionNames:array[0..3]of AnsiString;ModeNames:PModeNames;
function NameIndex(const Names:array of AnsiString;const Value:AnsiString;CaseFlag:Boolean):Integer;
function Context:TScriptContext;
function FindBuiltin(const Name:AnsiString):TScriptType;
function LogText(const Text:AnsiString):AnsiString;
implementation
function Service(Op:TProfileOperation;Instance:TObject;A,B,C,D:Pointer):Pointer;
begin if not Assigned(ProfileHook)then raise Exception.Create('Profile fixture hook required');Result:=ProfileHook(Op,Instance,A,B,C,D);end;
function TNode.Count:Integer;begin Result:=Integer(Service(prCount,Self,nil,nil,nil,nil));end;
function TNode.Section(Index:Integer):TNode;begin Result:=TNode(Service(prSection,Self,Pointer(Index),nil,nil,nil));end;
function TNode.Add(const Name:AnsiString):TNode;begin Result:=TNode(Service(prAddNode,Self,@Name,nil,nil,nil));end;
function TNode.GetString(const Key,Default:AnsiString):AnsiString;begin Service(prString,Self,@Key,@Default,@Result,nil);end;
function TNode.GetInteger(const Key:AnsiString;Default:Integer):Integer;begin Result:=Integer(Service(prInteger,Self,@Key,Pointer(Default),nil,nil));end;
function TNode.GetFloat(const Key:AnsiString;Default:Single):Single;begin Service(prFloat,Self,@Key,@Default,@Result,nil);end;
procedure TNode.PutString(const Key,Value:AnsiString);begin Service(prPutString,Self,@Key,@Value,nil,nil);end;
procedure TNode.PutInteger(const Key:AnsiString;Value:Integer);begin Service(prPutInteger,Self,@Key,Pointer(Value),nil,nil);end;
procedure TNode.PutFloat(const Key:AnsiString;Value:Single);begin Service(prPutFloat,Self,@Key,@Value,nil,nil);end;
procedure TNode.PutBoolean(const Key:AnsiString;Value:Boolean);begin Service(prPutBoolean,Self,@Key,Pointer(Ord(Value)),nil,nil);end;
procedure TGlobalsState.Clear;begin Service(prClear,Self,nil,nil,nil,nil);end;
function TGlobalsState.Count:Integer;begin Result:=Integer(Service(prGlobalsCount,Self,nil,nil,nil,nil));end;
function TGlobalsState.ValueAt(Index:Integer):TGlobalValue;begin Result:=TGlobalValue(Service(prValue,Self,Pointer(Index),nil,nil,nil));end;
function TGlobalsState.Add(const Name,TypeName:AnsiString;Size:Integer):Integer;begin Result:=Integer(Service(prAddGlobal,Self,@Name,@TypeName,Pointer(Size),nil));end;
procedure TCycleState.SetAction(Value:Integer);begin Service(prAction,Self,Pointer(Value),nil,nil,nil);end;
procedure TCycleState.SetAnimation(const Name:AnsiString);begin Service(prAnimation,Self,@Name,nil,nil,nil);end;
procedure TCycleState.SetNumber(Value:Integer);begin Service(prNumber,Self,Pointer(Value),nil,nil,nil);end;
procedure TCycleState.SetPreset(const Name:AnsiString);begin Service(prPreset,Self,@Name,nil,nil,nil);end;
function NameIndex(const Names:array of AnsiString;const Value:AnsiString;CaseFlag:Boolean):Integer;
begin Result:=Integer(Service(prNameIndex,nil,@Names,Pointer(High(Names)),@Value,Pointer(Ord(CaseFlag))));end;
procedure TGlobalsState.ReadParser(Parser:TNode);
var Name,TypeName:AnsiString;I,Size,Index:Integer;Node:TNode;
begin Clear;for I:=0 to Parser.Count-1 do begin
 Node:=Parser.Section(I);Name:=Node.GetString('k','');Size:=Node.GetInteger('s',0);TypeName:=Node.GetString('t','');
 Index:=Add(Name,TypeName,Size);ValueAt(Index).Kind:=Node.GetInteger('i',0);ValueAt(Index).ArchiveIndex:=Node.GetInteger('a',0);
end;end;
procedure TGlobalsState.WriteParser(Parser:TNode);
var Serial,I:Integer;Value:TGlobalValue;Node:TNode;
begin Serial:=0;for I:=0 to Count-1 do begin Value:=ValueAt(I);if Value.Serialized then begin
 Node:=Parser.Add('*');Node.PutString('k',Value.Name);Node.PutInteger('s',Value.Size);Node.PutString('t',Value.TypeName);
 Node.PutInteger('i',Value.Kind);Value.ArchiveIndex:=Serial;Node.PutInteger('a',Value.ArchiveIndex);Inc(Serial);
end;end;end;
procedure TGUIState.Save(Node:TNode);
begin if Node<>nil then begin
 Node.PutFloat('Width',Width);Node.PutFloat('Height',Height);Node.PutInteger('Cursor',Cursor);
 Node.PutFloat('PositionX',PositionX);Node.PutFloat('PositionY',PositionY);
 Node.PutString('HAlign',HAlignNames[HAlign]);Node.PutString('VAlign',VAlignNames[VAlign]);
 Node.PutInteger('LogicWidth',LogicWidth);Node.PutInteger('LogicHeight',LogicHeight);
 Node.PutBoolean('NoZWrite',NoZWrite);Node.PutFloat('Rotation',Rotation);Node.PutBoolean('Visible',Visible);
 Node.PutBoolean('AllowScroll',AllowScroll);Node.PutFloat('UserBlend',UserBlend);Node.PutString('StringTag',StringTag);
end;end;
procedure TCycleState.Load(Node:TNode);
begin if Node<>nil then begin
 SetAction(NameIndex(ActionNames,Node.GetString('Action',''),False));SetAnimation(Node.GetString('AnimationName',''));
 SetNumber(Node.GetInteger('NumberCycle',0));MoveStep:=Node.GetFloat('TrackPointMoveStep',0);TurnStep:=Node.GetFloat('TrackPointTurnStep',0);
 IdleName:=Node.GetString('TrackPointIdleName','');SetPreset(Node.GetString('TrackPointPreset',''));
 Mode:=Byte(NameIndex(ModeNames^,Node.GetString('TrackPointMode',''),False));ExecuteStateName:=Node.GetString('ExecuteStateName','');
end;end;
function Context:TScriptContext;begin Result:=TScriptContext(Service(prContext,nil,nil,nil,nil,nil));end;
function TGlobalsState.RawCount:Integer;begin Result:=Integer(Service(prRawCount,Self,nil,nil,nil,nil));end;
function TGlobalsState.SerialCount:Integer;begin Result:=Integer(Service(prSerialCount,Self,nil,nil,nil,nil));end;
function TGlobalsState.DataAt(Index:Integer):Pointer;begin Result:=Service(prData,Self,Pointer(Index),nil,nil,nil);end;
function TScriptContext.FindType(const Name:AnsiString;Mode:Byte):TScriptType;begin Result:=TScriptType(Service(prFindType,Self,@Name,Pointer(Mode),nil,nil));end;
function TScriptContext.ValueSize(Value:TScriptType;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean):Integer;
var C:TValueCall;
begin C.Value:=Value;C.Data:=Data;C.Name:=Name;C.Owner:=Owner;C.UseCallback:=UseCallback;Result:=Integer(Service(prValueSize,Self,@C,nil,nil,nil));end;
procedure TScriptContext.WriteValue(Stream:TStream;Value:TScriptType;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean);
var C:TValueCall;
begin C.Stream:=Stream;C.Value:=Value;C.Data:=Data;C.Name:=Name;C.Owner:=Owner;C.UseCallback:=UseCallback;Service(prWriteValue,Self,@C,nil,nil,nil);end;
procedure TScriptContext.ReadValue(Stream:TStream;Value,DestType:TScriptType;Dest:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback,Compatible:Boolean);
var C:TValueCall;
begin C.Stream:=Stream;C.Value:=Value;C.DestType:=DestType;C.Data:=Dest;C.Name:=Name;C.Owner:=Owner;C.UseCallback:=UseCallback;C.Compatible:=Compatible;Service(prReadValue,Self,@C,nil,nil,nil);end;
procedure TScriptType.V00;begin end;
procedure TScriptType.V04;begin end;
function TScriptType.Size:Integer;begin Result:=Integer(Service(prTypeSize,Self,nil,nil,nil,nil));end;
function TTypeRegistry.Find(const Name:AnsiString):TScriptType;begin Result:=TScriptType(Service(prRegistryFind,Self,@Name,nil,nil,nil));end;
function TGlobalLibraries.IndexOf(Key:Pointer):Integer;begin Result:=Integer(Service(prLibraryKey,Self,Key,nil,nil,nil));end;
function TGlobalLibraries.StateAt(Index:Integer):TGlobalsState;begin Result:=TGlobalsState(Service(prValue,Self,Pointer(Index),nil,nil,nil));end;
function TScriptContext.Libraries:TGlobalLibraries;begin Result:=TGlobalLibraries(Service(prLibraries,Self,nil,nil,nil,nil));end;
function TScriptContext.TypeCount:Integer;begin Result:=Integer(Service(prTypeCount,Self,nil,nil,nil,nil));end;
function TScriptContext.TypeAt(Index:Integer):TScriptType;begin Result:=TScriptType(Service(prTypeAt,Self,Pointer(Index),nil,nil,nil));end;
function TScriptContext.SameType(A,B:TScriptType;Skip:Boolean):Boolean;begin Result:=Service(prSameType,Self,A,B,Pointer(Ord(Skip)),nil)<>nil;end;
function TGlobalsState.LibraryKey:Pointer;begin Result:=Service(prLibraryKey,Self,nil,nil,nil,nil);end;
function TGlobalsState.Resolve(const Name,TypeName:AnsiString;Size:Integer):Pointer;
var C:TResolveCall;begin C.Name:=Name;C.TypeName:=TypeName;C.Size:=Size;Result:=Service(prResolve,Self,@C,nil,nil,nil);end;
function FindBuiltin(const Name:AnsiString):TScriptType;begin Result:=TScriptType(Service(prFindBuiltin,nil,@Name,nil,nil,nil));end;
function LogText(const Text:AnsiString):AnsiString;begin Service(prLog,nil,@Text,@Result,nil,nil);end;
procedure TGlobalsState.WriteCore(Stream:TStream);
var Data:Pointer;ValueType:TScriptType;Count,Size,I:Integer;Value:TGlobalValue;
begin
 if RawCount=0 then Count:=0 else Count:=SerialCount;Stream.Write(Count,4);
 for I:=0 to RawCount-1 do begin Value:=ValueAt(I);if Value.Serialized then begin
  Data:=DataAt(I);
  if(Data=nil)or(Value.Size=0)or(Context=nil)then WriteZeros(Stream,4)
  else begin ValueType:=Context.FindType(Value.TypeName,0);
   if ValueType=nil then WriteZeros(Stream,4)else begin
    Size:=Context.ValueSize(ValueType,Data,Value.Name,OwnerID,True);
    Stream.Write(Value.Size,4);Stream.Write(Size,4);Stream.Write(Value.ArchiveIndex,4);
    if Value.ArchiveIndex=-1 then begin WriteString(Stream,Value.Name);WriteString(Stream,Value.TypeName);end;
    Context.WriteValue(Stream,ValueType,Data,Value.Name,OwnerID,True);
   end;
  end;
 end;end;
end;
procedure TGlobalsState.ReadCore(Stream:TStream);
var Entry:TGlobalValue;Data:Pointer;SavedType:TScriptType;Name,TypeName:AnsiString;States:TGlobalsState;Count,Index,TypeSize,DataSize,I:Integer;Current:TScriptType;
begin Stream.Read(Count,4);if Count>0 then begin
 if(Context<>nil)and(Context.Libraries<>nil)then States:=Context.Libraries.StateAt(Context.Libraries.IndexOf(LibraryKey))else States:=nil;
 for I:=0 to Count-1 do begin Stream.Read(TypeSize,4);if TypeSize>0 then begin
 Stream.Read(DataSize,4);Stream.Read(Index,4);
 if Index=-1 then begin Name:=ReadString(Stream);TypeName:=ReadString(Stream);
  if Context<>nil then Current:=Context.FindType(TypeName,0)else Current:=nil;
  if(Current=nil)or(Current.Size<>TypeSize)then begin Stream.Seek(Int64(DataSize),soCurrent);LogText('LoadDataFromStream() - serialized type of argument not found: '+Name+'='+TypeName);end else begin
   Data:=Resolve(Name,TypeName,Current.Size);Context.ReadValue(Stream,nil,Current,Data,Name,OwnerID,True,True);end;
 end else begin
  if States<>nil then Entry:=States.ValueAt(Index)else Entry:=nil;
  if(Context<>nil)and(Entry<>nil)then Current:=Context.FindType(Entry.TypeName,0)else Current:=nil;
  if(Current=nil)or((Entry<>nil)and(Entry.Size<>TypeSize))then begin Stream.Seek(Int64(DataSize),soCurrent);LogText('LoadDataFromStream() - serialized type of argument not found: '+Name+'='+TypeName);end else begin
   if Entry.Kind=-2 then SavedType:=FindBuiltin(Entry.TypeName)
   else if(Entry.Kind>=0)and(Entry.Kind<Context.TypeCount)then SavedType:=Context.TypeAt(Entry.Kind)
   else if Context.Types<>nil then SavedType:=Context.Types.Find(Entry.TypeName)else SavedType:=nil;
   if SavedType=nil then begin if Current.Size<>TypeSize then begin Stream.Seek(Int64(DataSize),soCurrent);LogText('LoadDataFromStream() - invalid serialized type of argument: '+Name+'='+TypeName);end else begin Data:=Resolve(Entry.Name,Entry.TypeName,Current.Size);
 Context.ReadValue(Stream,nil,Current,Data,Entry.Name,OwnerID,True,True);end;end
   else begin if SavedType.Size<>TypeSize then begin Stream.Seek(Int64(DataSize),soCurrent);LogText('LoadDataFromStream() - invalid serialized type of argument: '+Name+'='+TypeName);end
    else if Context.SameType(Current,SavedType,False)then begin Data:=Resolve(Entry.Name,Entry.TypeName,Current.Size);
 Context.ReadValue(Stream,nil,Current,Data,Entry.Name,OwnerID,True,True);end
    else if Current.Kind=SavedType.Kind then begin Data:=Resolve(Entry.Name,Entry.TypeName,Current.Size);
     Context.ReadValue(Stream,SavedType,Current,Data,Entry.Name,OwnerID,True,False);end
    else begin Stream.Seek(Int64(DataSize),soCurrent);LogText('LoadDataFromStream() - invalid serialized type of argument: '+Name+'='+TypeName);end;
   end;
  end;
 end;
 end;end;
end;end;
end.
