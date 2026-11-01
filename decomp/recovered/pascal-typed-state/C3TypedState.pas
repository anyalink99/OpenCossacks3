unit C3TypedState;
interface
uses Classes,SysUtils,C3StateWire;
type
 TTypeView=class;TContext=class;TVariableView=class;TCallbackTable=class;TTypeFlags=set of 0..31;
 TNativeFunctionInfo=class
 Gap004:array[0..15]of Byte;Code:Pointer;
 function ArgumentCount:Integer;function ArgumentAt(Index:Integer):TVariableView;
 end;
 TSizeCallback=class
 Gap004:Integer;TypeName:AnsiString;ValueType:TTypeView;
 WriteName,ReadName,MeasureName,PostName,SeekName:AnsiString;
 WriteFunc,ReadFunc,MeasureFunc,PostFunc,SeekFunc:TNativeFunctionInfo;SkipFields:Boolean;
 function Measure(Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView):Integer;
 procedure WriteData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView);
 procedure ReadData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;DestType,SourceType:TTypeView;Mode:Pointer);
 procedure SkipData(Stream:TStream;Name:Pointer;Owner:Pointer;Value:TTypeView);
 end;
 TVariableView=class
  Name:AnsiString;Gap008:array[0..11]of Byte;Data:Pointer;ValueType:TTypeView;
 end;
 TTypeView=class
  Name:AnsiString;Owner:Pointer;Gap00C:Integer;Flags:Byte;Gap011:array[0..$1A]of Byte;Kind:Byte;Gap02D:array[0..6]of Byte;Low,High:Integer;Element:TTypeView;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;function Size:Integer;virtual;abstract;
  procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  function KindTag:Byte;virtual;abstract;
  function TypeText:AnsiString;virtual;abstract;procedure CompleteType;virtual;abstract;
  function Find(const Name:AnsiString;Category:Byte;Flags:Integer):Pointer;virtual;abstract;
  function MemberCount:Integer;function Member(Index:Integer):TVariableView;
  function ArrayName:AnsiString;function Description:AnsiString;function MemberNamed(const Name:AnsiString):TVariableView;
 end;
 TSerialTypes=class
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
  function NewClass(const Name:AnsiString;Flags:TTypeFlags;A,B:Integer):TTypeView;virtual;abstract;
  procedure CollectArrays(Value:TTypeView);procedure Remove(Value:TTypeView);function IndexOf(Value:TTypeView):Integer;function FindName(const Name:AnsiString):Integer;procedure Add(Value:TTypeView);
  function Count:Integer;function Item(Index:Integer):TTypeView;
 end;
 TParserNode=class
  Gap004:array[0..11]of Byte;Name,Value:AnsiString;
  function Count:Integer;function Item(Index:Integer):TParserNode;function Section(Index:Integer):TParserNode;
  function Add(const Name:AnsiString):TParserNode;procedure Clear;
  function Child(const Name:AnsiString):TParserNode;
  function GetString(const Key,Default:AnsiString):AnsiString;function GetInteger(const Key:AnsiString;Default:Integer):Integer;
  procedure SetInteger(Value:Integer);procedure SetFloat(Value:Single);procedure SetBoolean(Value:Boolean);function AsInteger:Integer;function AsFloat:Single;function AsBoolean:Boolean;
  procedure PutString(const Key,Value:AnsiString);procedure PutInteger(const Key:AnsiString;Value:Integer);
 end;
 TParserDocument=class
  constructor Create;
  function Count:Integer;function Item(Index:Integer):TParserNode;

  procedure ReadBinary(Stream:TStream);

 end;
 TDocumentClass=class of TParserDocument;
 TContext=class
  Gap004:array[0..143]of Byte;ParentTable:TSerialTypes;Gap098:Integer;FilterNames,ExternalNames:TStrings;Variables:TStrings;Gap0A8:array[0..11]of Byte;Types:TSerialTypes;Callbacks:TCallbackTable;
 BeforeWriteName,AfterWriteName,FinalWriteName,BeforeReadName,AfterReadName,FinalReadName:AnsiString;
 BeforeWriteFunc,AfterWriteFunc,FinalWriteFunc,BeforeReadFunc,AfterReadFunc,FinalReadFunc:TNativeFunctionInfo;
 Gap0EC:array[0..19]of Byte;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  function Find(const Name:AnsiString;Category:Byte;Flags:Integer):Pointer;virtual;
  function VariableCount:Integer;function VariableAt(Index:Integer):TVariableView;function VariableNamed(const Name:AnsiString):TVariableView;function Filtered(const Name:AnsiString):Boolean;
  function UsesType(Value:TTypeView):Boolean;
  procedure SaveValueNode(Node:TParserNode;const AName:AnsiString;Value:TTypeView;Source:Pointer;ExpandArrays,MakeChild:Boolean);
  procedure LoadValueNode(Node:TParserNode;Value:TTypeView;Data:Pointer);
  procedure SaveNodes(Node:TParserNode;const Filter:AnsiString;ExpandArrays,SkipFiltered,MakeChild:Boolean);

  function DataByName(const VariableName,MemberName:AnsiString):Pointer;
  procedure EnsureTypes;procedure ClearTypes;
  function TypeCount:Integer;function TypeAt(Index:Integer):TTypeView;
  function FindArray(Value:TTypeView):Integer;function FindClass(Value:TTypeView):Integer;
  function AddType(Value:TTypeView):Integer;

  function SameType(A,B:TTypeView;SkipFields:Boolean):Boolean;



  function CreateClass(const Value:AnsiString):TTypeView;
  function FindClassName(const Value:AnsiString):TTypeView;function FindClassNameIndex(const Value:AnsiString):Integer;

  procedure PrepareCallbacks;
  procedure UntrackArrays(Value:TTypeView);
  function IsExternal(const Name:AnsiString):Boolean;
  procedure ReadSerialized(Stream:TStream;Value:TTypeView;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean);


  procedure SaveArray(Value:TTypeView;Node:TParserNode);procedure SaveClass(Value:TTypeView;Node:TParserNode);
  procedure LoadTypes(const Stream:TStream;Clear:Boolean);
  procedure ReadTypes(Node:TParserNode;const Clear:Boolean);
  function BaseType(Value:TTypeView):TTypeView;
  function SizeCallback(Value:TTypeView):TSizeCallback;
  function NameCallback(const Name:AnsiString):TSizeCallback;
  function PrepareRead(const Name:AnsiString;UseCallback:Boolean;out Skip:Boolean;out Callback:TSizeCallback):Boolean;
  function PrepareWrite(Value:TTypeView;UseCallback:Boolean;out Skip:Boolean;out Callback:TSizeCallback):Boolean;
  function ValueSize(Value:TTypeView;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean):Integer;
  procedure WriteValue(Stream:TStream;Value:TTypeView;Data:Pointer;const AName:AnsiString;Owner:Pointer;UseCallback:Boolean);
  procedure ReadValue(Stream:TStream;Value:TTypeView;DestType:TTypeView;Dest:Pointer;const AName:AnsiString;Owner:Pointer;UseCallback,Compatible:Boolean);

 end;
 TCallbackEntries=array[0..$FFFFFF]of TSizeCallback;PCallbackEntries=^TCallbackEntries;
 TCallbackTable=class
 Gap004:Integer;Data:PCallbackEntries;Count:Integer;
 function Item(Index:Integer):TSizeCallback;function FindName(const Name:AnsiString):Integer;function FindType(Value:TTypeView):Integer;
 end;
const ClassFlags:TTypeFlags=[7,8];
const DirectReadFlag:Boolean=True;ConvertedReadFlag:Boolean=False;
var DocumentClass:TDocumentClass;
function NameEquals(const A,B:AnsiString):Boolean;
function LogText(const Text:AnsiString):AnsiString;
type TModelOperation=(moMemberCount,moMember,moArrayName,moDescription,moMemberNamed,moTypeCount,moTypeItem,moTypeIndex,moTypeFind,moTypeAdd,moTypeRemove,moNodeCount,moNodeItem,moNodeAdd,moNodeClear,moNodeChild,moNodeGetString,moNodeGetInteger,moNodePutString,moNodePutInteger,moNodeSetInteger,moNodeSetFloat,moNodeSetBoolean,moNodeAsInteger,moNodeAsFloat,moNodeAsBoolean,moDocumentCreate,moDocumentCount,moDocumentItem,moDocumentRead,moEnsureTypes,moClearTypes,moReadTypes,moVariableCount,moVariableAt,moVariableNamed,moFindType,moFindFunction,moFunctionCount,moFunctionArgument,moCallbackItem,moCallbackByType,moCallbackByName,moMeasure,moWrite,moRead,moSkip,moSkipString,moLog);
 TModelHook=function(Operation:TModelOperation;Instance,A,B,C,D,E,F,G:Pointer):Pointer;
var ModelHook:TModelHook;ModelCalls:Integer;
var ScriptFixtureModels:Boolean=False;
implementation
procedure Boundary;begin raise Exception.Create('Retained native script archive boundary');end;
function Model(Operation:TModelOperation;Instance,A,B,C,D,E,F,G:Pointer):Pointer;begin if not ScriptFixtureModels or not Assigned(ModelHook)then Boundary;Inc(ModelCalls);Result:=ModelHook(Operation,Instance,A,B,C,D,E,F,G);end;
function NameEquals(const A,B:AnsiString):Boolean;begin if not ScriptFixtureModels then Boundary;Result:=SameText(A,B);end;
function LogText(const Text:AnsiString):AnsiString;begin Model(moLog,nil,@Text,@Result,nil,nil,nil,nil,nil);end;
function TTypeView.MemberCount:Integer;begin Result:=Integer(Model(moMemberCount,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TTypeView.Member(Index:Integer):TVariableView;begin Result:=TVariableView(Model(moMember,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function TTypeView.ArrayName:AnsiString;begin Model(moArrayName,Self,@Result,nil,nil,nil,nil,nil,nil);end;
function TTypeView.Description:AnsiString;begin Model(moDescription,Self,@Result,nil,nil,nil,nil,nil,nil);end;
function TSerialTypes.IndexOf(Value:TTypeView):Integer;begin Result:=Integer(Model(moTypeIndex,Self,Value,nil,nil,nil,nil,nil,nil));end;
function TSerialTypes.FindName(const Name:AnsiString):Integer;begin Result:=Integer(Model(moTypeFind,Self,@Name,nil,nil,nil,nil,nil,nil));end;
procedure TSerialTypes.Add(Value:TTypeView);begin Model(moTypeAdd,Self,Value,nil,nil,nil,nil,nil,nil);end;
function CallbackFor(Table:TCallbackTable;Value:TTypeView):TSizeCallback;var I:Integer;begin I:=Table.FindType(Value);if I=-1 then Result:=nil else Result:=Table.Data[I];end;
function TSerialTypes.Count:Integer;begin Result:=Integer(Model(moTypeCount,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TSerialTypes.Item(Index:Integer):TTypeView;begin Result:=TTypeView(Model(moTypeItem,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function TParserNode.Count:Integer;begin Result:=Integer(Model(moNodeCount,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TParserNode.Item(Index:Integer):TParserNode;begin Result:=TParserNode(Model(moNodeItem,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function TParserNode.Section(Index:Integer):TParserNode;begin Result:=TParserNode(Model(moNodeItem,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function TParserNode.Add(const Name:AnsiString):TParserNode;begin Result:=TParserNode(Model(moNodeAdd,Self,@Name,nil,nil,nil,nil,nil,nil));end;
procedure TParserNode.Clear;begin Model(moNodeClear,Self,nil,nil,nil,nil,nil,nil,nil);end;
constructor TParserDocument.Create;begin Model(moDocumentCreate,Self,nil,nil,nil,nil,nil,nil,nil);end;
function TParserNode.Child(const Name:AnsiString):TParserNode;begin Result:=TParserNode(Model(moNodeChild,Self,@Name,nil,nil,nil,nil,nil,nil));end;
function TParserNode.GetString(const Key,Default:AnsiString):AnsiString;begin Model(moNodeGetString,Self,@Key,@Default,@Result,nil,nil,nil,nil);end;
function TParserNode.GetInteger(const Key:AnsiString;Default:Integer):Integer;begin Result:=Integer(Model(moNodeGetInteger,Self,@Key,Pointer(Default),nil,nil,nil,nil,nil));end;
procedure TParserNode.PutString(const Key,Value:AnsiString);begin Model(moNodePutString,Self,@Key,@Value,nil,nil,nil,nil,nil);end;
procedure TParserNode.PutInteger(const Key:AnsiString;Value:Integer);begin Model(moNodePutInteger,Self,@Key,Pointer(Value),nil,nil,nil,nil,nil);end;
function TParserDocument.Count:Integer;begin Result:=Integer(Model(moDocumentCount,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TParserDocument.Item(Index:Integer):TParserNode;begin Result:=TParserNode(Model(moDocumentItem,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
procedure TParserDocument.ReadBinary(Stream:TStream);begin Model(moDocumentRead,Self,Stream,nil,nil,nil,nil,nil,nil);end;
function TContext.Find(const Name:AnsiString;Category:Byte;Flags:Integer):Pointer;begin Boundary;Result:=nil;end;
function TContext.VariableCount:Integer;begin Result:=Integer(Model(moVariableCount,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TContext.VariableAt(Index:Integer):TVariableView;begin Result:=TVariableView(Model(moVariableAt,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function TContext.VariableNamed(const Name:AnsiString):TVariableView;begin Result:=TVariableView(Model(moVariableNamed,Self,@Name,nil,nil,nil,nil,nil,nil));end;
function TContext.Filtered(const Name:AnsiString):Boolean;begin Result:=FilterNames.IndexOf(Name)>-1;end;
function TContext.IsExternal(const Name:AnsiString):Boolean;begin Result:=ExternalNames.IndexOf(Name)>-1;end;
procedure TParserNode.SetInteger(Value:Integer);begin Model(moNodeSetInteger,Self,Pointer(Value),nil,nil,nil,nil,nil,nil);end;
procedure TParserNode.SetFloat(Value:Single);begin Model(moNodeSetFloat,Self,@Value,nil,nil,nil,nil,nil,nil);end;
procedure TParserNode.SetBoolean(Value:Boolean);begin Model(moNodeSetBoolean,Self,Pointer(Ord(Value)),nil,nil,nil,nil,nil,nil);end;
function TParserNode.AsInteger:Integer;begin Result:=Integer(Model(moNodeAsInteger,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TParserNode.AsFloat:Single;begin Model(moNodeAsFloat,Self,@Result,nil,nil,nil,nil,nil,nil);end;
function TParserNode.AsBoolean:Boolean;begin Result:=Boolean(Integer(Model(moNodeAsBoolean,Self,nil,nil,nil,nil,nil,nil,nil)));end;
function TContext.UsesType(Value:TTypeView):Boolean;var I:Integer;M:TVariableView;begin Result:=False;for I:=0 to VariableCount-1 do begin M:=VariableAt(I);if M.ValueType=Value then begin Result:=True;Break;end;end;end;
procedure TContext.SaveValueNode(Node:TParserNode;const AName:AnsiString;Value:TTypeView;Source:Pointer;ExpandArrays,MakeChild:Boolean);
var I:Integer;N:TParserNode;ArrayValue:TTypeView;
begin if(Node<>nil)and(Value<>nil)then case Value.Kind of
1,2:begin if MakeChild then N:=Node.Add(AName)else N:=Node;
 if Value.Size=1 then N.SetInteger(PByte(Source)^)else if Value.Size=2 then N.SetInteger(PSmallInt(Source)^)else N.SetInteger(PInteger(Source)^);end;
3:begin if MakeChild then N:=Node.Add(AName)else N:=Node;N.SetFloat(PSingle(Source)^);end;
4:begin if MakeChild then N:=Node.Add(AName)else N:=Node;N.Name:=PAnsiString(Source)^;end;
5:begin if MakeChild then N:=Node.Add(AName)else N:=Node;N.SetBoolean(PBoolean(Source)^);end;
6:begin if MakeChild then N:=Node.Add(AName)else N:=Node;
if ExpandArrays then begin ArrayValue:=Value;for I:=0 to ArrayValue.High-ArrayValue.Low do SaveValueNode(N,'*',Value.Element,Pointer(Integer(Source)+I*Value.Element.Size),ExpandArrays,True);end
else N.Name:=Value.TypeText;end;
7:begin if MakeChild then N:=Node.Add(AName)else N:=Node;
for I:=0 to Value.MemberCount-1 do with Value.Member(I)do SaveValueNode(N,Name,ValueType,Pointer(Integer(Source)+Integer(Data)),ExpandArrays,True);
end;end;end;
procedure TContext.LoadValueNode(Node:TParserNode;Value:TTypeView;Data:Pointer);
var I:Integer;N:TParserNode;M:TVariableView;
begin case Value.Kind of
1,2:if Value.Size=1 then PByte(Data)^:=Node.AsInteger else if Value.Size=2 then PSmallInt(Data)^:=Node.AsInteger else PInteger(Data)^:=Node.AsInteger;
3:PSingle(Data)^:=Node.AsFloat;
4:PAnsiString(Data)^:=Node.Name;
5:PBoolean(Data)^:=Node.AsBoolean;
6:for I:=0 to Node.Count-1 do begin N:=Node.Item(I);if I<=Value.High-Value.Low then LoadValueNode(N,Value.Element,Pointer(Integer(Data)+I*Value.Element.Size));end;
7:for I:=0 to Node.Count-1 do begin N:=Node.Item(I);M:=Value.MemberNamed(N.Value);if M<>nil then LoadValueNode(N,M.ValueType,Pointer(Integer(Data)+Integer(M.Data)));end;
end;end;
procedure TContext.SaveNodes(Node:TParserNode;const Filter:AnsiString;ExpandArrays,SkipFiltered,MakeChild:Boolean);
var I:Integer;M:TVariableView;
begin if Node<>nil then for I:=0 to VariableCount-1 do begin M:=VariableAt(I);
if not SkipFiltered or not Filtered(M.Name)then if(Filter='')or NameEquals(Filter,M.Name)then SaveValueNode(Node,M.Name,M.ValueType,M.Data,ExpandArrays,MakeChild);
end;end;
function TContext.DataByName(const VariableName,MemberName:AnsiString):Pointer;
var V:TTypeView;Base:Pointer;M:TVariableView;I,Count:Integer;
begin Result:=nil;V:=nil;Base:=nil;
if VariableName<>''then begin M:=VariableNamed(VariableName);if M<>nil then begin V:=M.ValueType;Base:=M.Data;end;end;
if V<>nil then Count:=V.MemberCount else Count:=VariableCount;
for I:=0 to Count-1 do begin if V<>nil then M:=V.Member(I)else M:=VariableAt(I);
if(MemberName='')or NameEquals(M.Name,MemberName)then begin Result:=Pointer(Integer(M.Data)+Integer(Base));Break;end;end;
end;
procedure TContext.EnsureTypes;begin Model(moEnsureTypes,Self,nil,nil,nil,nil,nil,nil,nil);end;
procedure TContext.ClearTypes;begin Model(moClearTypes,Self,nil,nil,nil,nil,nil,nil,nil);end;
function TContext.FindArray(Value:TTypeView):Integer;
var I:Integer;Candidate:TTypeView;begin Result:=-1;for I:=0 to Types.Count-1 do begin Candidate:=Types.Item(I);if SameType(Value,Candidate,False)then begin Result:=I;Break;end;end;end;
function TContext.FindClass(Value:TTypeView):Integer;begin if Types<>nil then Result:=Types.IndexOf(Value)else Result:=-1;end;
function TContext.AddType(Value:TTypeView):Integer;begin if Types=nil then EnsureTypes;Types.Add(Value);Result:=Types.Count-1;end;
function TContext.CreateClass(const Value:AnsiString):TTypeView;begin if Types=nil then EnsureTypes;Result:=Types.NewClass(Value,ClassFlags,3,0);end;
function TContext.FindClassNameIndex(const Value:AnsiString):Integer;begin if Types<>nil then Result:=Types.FindName(Value)else Result:=-1;end;
function TContext.FindClassName(const Value:AnsiString):TTypeView;var I:Integer;begin I:=FindClassNameIndex(Value);if(I>=0)and(I<Types.Count)then Result:=Types.Item(I)else Result:=nil;end;
procedure TContext.SaveArray(Value:TTypeView;Node:TParserNode);begin Node.Value:=Value.ArrayName;Node.Name:=Value.Description;end;
procedure TContext.SaveClass(Value:TTypeView;Node:TParserNode);var I:Integer;begin for I:=0 to Value.MemberCount-1 do if Value.Member(I).ValueType.Kind=6 then Node.PutString(Value.Member(I).Name,Value.Member(I).ValueType.Description)else Node.PutString(Value.Member(I).Name,Value.Member(I).ValueType.Name);end;
function TSizeCallback.Measure(Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView):Integer;begin Result:=Integer(Model(moMeasure,Self,Data,Name,Owner,Value,nil,nil,nil));end;
procedure TSizeCallback.WriteData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView);begin Model(moWrite,Self,Stream,Data,Name,Owner,Value,nil,nil);end;
function TContext.BaseType(Value:TTypeView):TTypeView;begin if Value.Element.Kind=6 then Result:=BaseType(Value.Element)else Result:=Value.Element;end;
function CallbackForName(Table:TCallbackTable;const Name:AnsiString):TSizeCallback;var I:Integer;begin I:=Table.FindName(Name);if I=-1 then Result:=nil else Result:=Table.Data[I];end;
function TTypeView.MemberNamed(const Name:AnsiString):TVariableView;begin Result:=TVariableView(Model(moMemberNamed,Self,@Name,nil,nil,nil,nil,nil,nil));end;
procedure SkipString(Stream:TStream);begin Model(moSkipString,Stream,nil,nil,nil,nil,nil,nil,nil);end;
procedure TSizeCallback.ReadData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;DestType,SourceType:TTypeView;Mode:Pointer);begin Model(moRead,Self,Stream,Data,Name,Owner,DestType,SourceType,Mode);end;
procedure TSizeCallback.SkipData(Stream:TStream;Name:Pointer;Owner:Pointer;Value:TTypeView);begin Model(moSkip,Self,Stream,Name,Owner,Value,nil,nil,nil);end;
function TContext.NameCallback(const Name:AnsiString):TSizeCallback;begin if Callbacks<>nil then Result:=CallbackForName(TCallbackTable(Callbacks),Name)else Result:=nil;end;
function TContext.PrepareRead(const Name:AnsiString;UseCallback:Boolean;out Skip:Boolean;out Callback:TSizeCallback):Boolean;begin if UseCallback then Callback:=NameCallback(Name)else Callback:=nil;if Callback<>nil then Skip:=Callback.SkipFields else Skip:=False;Result:=Callback<>nil;end;
function TContext.SizeCallback(Value:TTypeView):TSizeCallback;begin if Callbacks<>nil then Result:=CallbackFor(TCallbackTable(Callbacks),Value)else Result:=nil;end;
function TContext.PrepareWrite(Value:TTypeView;UseCallback:Boolean;out Skip:Boolean;out Callback:TSizeCallback):Boolean;begin if UseCallback then Callback:=SizeCallback(Value)else Callback:=nil;if Callback<>nil then Skip:=Callback.SkipFields else Skip:=False;Result:=Callback<>nil;end;
function TContext.ValueSize(Value:TTypeView;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean):Integer;
var Size:Integer;I:Integer;Member:TVariableView;Extra:Integer;Callback:TSizeCallback;Skip:Boolean;
begin Size:=0;case Value.Kind of
1,2,3,5:Size:=Value.Size;
4:begin Size:=Value.Size;Inc(Size,Length(PAnsiString(Data)^));end;
6:case BaseType(Value).Kind of
1,2,3,5:Size:=Value.Size;
4,7:for I:=0 to Value.High-Value.Low do Inc(Size,ValueSize(Value.Element,Pointer(Integer(Data)+I*Value.Element.Size),Name,Owner,True));end;
7:begin if UseCallback then Callback:=SizeCallback(Value)else Callback:=nil;if Callback<>nil then begin Extra:=Callback.Measure(Data,@Name,Owner,Value);Skip:=Callback.SkipFields;end else begin Extra:=0;Skip:=False;end;
if not Skip then for I:=0 to Value.MemberCount-1 do begin Member:=Value.Member(I);Inc(Size,ValueSize(Member.ValueType,Pointer(Integer(Data)+Integer(Member.Data)),Member.Name,Owner,True));end;Inc(Size,Extra);end;end;Result:=Size;end;
procedure TContext.WriteValue(Stream:TStream;Value:TTypeView;Data:Pointer;const AName:AnsiString;Owner:Pointer;UseCallback:Boolean);
var I:Integer;Skip:Boolean;Callback:TSizeCallback;M:TVariableView;ArrayValue:TTypeView;
begin case Value.Kind of
1,2,3,5:Stream.Write(Data^,Value.Size);
4:C3StateWire.WriteString(Stream,PAnsiString(Data)^);
6:begin ArrayValue:=Value;case BaseType(ArrayValue).Kind of
1,2,3,5:Stream.Write(Data^,Value.Size);
4,7:for I:=0 to ArrayValue.High-ArrayValue.Low do WriteValue(Stream,Value.Element,Pointer(Integer(Data)+I*Value.Element.Size),AName,Owner,True);end;end;
7:begin PrepareWrite(Value,UseCallback,Skip,Callback);if not Skip then for I:=0 to Value.MemberCount-1 do begin M:=Value.Member(I);WriteValue(Stream,M.ValueType,Pointer(Integer(Data)+Integer(M.Data)),M.Name,Owner,True);end;if Callback<>nil then Callback.WriteData(Stream,Data,@AName,Owner,Value);end;end;end;
procedure TContext.ReadValue(Stream:TStream;Value:TTypeView;DestType:TTypeView;Dest:Pointer;const AName:AnsiString;Owner:Pointer;UseCallback,Compatible:Boolean);
var I:Integer;ElementCompatible:Boolean;Member,TargetMember:TVariableView;Skip:Boolean;Callback:TSizeCallback;SkipArray,DestArray:TTypeView;
begin
 if(Value=nil)and(DestType=nil)then Exit;
 if(DestType=nil)or(Dest=nil)then begin
 case Value.Kind of
 1,2,3,5:Stream.Seek(Int64(Value.Size),soCurrent);
 4:SkipString(Stream);
 7:begin PrepareRead(Value.Name,UseCallback,Skip,Callback);
 if not Skip then for I:=0 to Value.MemberCount-1 do begin Member:=Value.Member(I);ReadValue(Stream,Member.ValueType,nil,nil,Member.Name,Owner,True,False);end;
 if Callback<>nil then Callback.SkipData(Stream,@AName,Owner,Value);
 end;
 6:begin SkipArray:=Value;case BaseType(SkipArray).Kind of
 1,2,3,5:Stream.Seek(Int64(Value.Size),soCurrent);
 4,7:for I:=0 to SkipArray.High-SkipArray.Low do ReadValue(Stream,Value.Element,nil,nil,AName,Owner,True,False);
 end;end;end;
 end else begin
 if(Value=nil)or SameType(Value,DestType,Compatible)then begin
 case DestType.Kind of
 1:Stream.Seek(Int64(DestType.Size),soCurrent);
 2,3,5:Stream.Read(Dest^,DestType.Size);
 4:PAnsiString(Dest)^:=C3StateWire.ReadString(Stream);
 7:begin PrepareRead(DestType.Name,UseCallback,Skip,Callback);
 if not Skip then for I:=0 to DestType.MemberCount-1 do with DestType.Member(I)do ReadValue(Stream,nil,ValueType,Pointer(Integer(Dest)+Integer(Data)),Name,Owner,True,True);
 if Callback<>nil then Callback.ReadData(Stream,Dest,@AName,Owner,DestType,Value,@DirectReadFlag);
 end;
 6:begin DestArray:=DestType;case BaseType(DestArray).Kind of
 1:Stream.Seek(Int64(DestType.Size),soCurrent);
 2,3,5:Stream.Read(Dest^,DestType.Size);
 4,7:for I:=0 to DestArray.High-DestArray.Low do ReadValue(Stream,nil,DestType.Element,Pointer(Integer(Dest)+I*DestType.Element.Size),AName,Owner,True,True);
 end;end;end;
 end else begin
 if Value.Kind=DestType.Kind then begin
 if Value.Kind=7 then begin
 PrepareRead(Value.Name,UseCallback,Skip,Callback);
 if not Skip then for I:=0 to Value.MemberCount-1 do begin Member:=Value.Member(I);
 TargetMember:=DestType.MemberNamed(Member.Name);begin
 if TargetMember<>nil then ReadValue(Stream,Member.ValueType,TargetMember.ValueType,Pointer(Integer(Dest)+Integer(TargetMember.Data)),TargetMember.Name,Owner,True,False)
 else ReadValue(Stream,Member.ValueType,nil,nil,Member.Name,Owner,True,False);
 end;end;
 if Callback<>nil then Callback.ReadData(Stream,Dest,@AName,Owner,DestType,Value,@ConvertedReadFlag);
 end else if Value.Kind=6 then begin
 if Value.Element.Kind=DestType.Element.Kind then begin
 ElementCompatible:=SameType(Value.Element,DestType.Element,False);
 for I:=0 to Value.High-Value.Low do
 if(DestType.Low<=I)and(DestType.High>=I)then ReadValue(Stream,Value.Element,DestType.Element,Pointer(Integer(Dest)+I*DestType.Element.Size),AName,Owner,True,ElementCompatible)
 else ReadValue(Stream,Value.Element,nil,nil,AName,Owner,True,False);
 end else for I:=0 to Value.High-Value.Low do ReadValue(Stream,Value.Element,nil,nil,AName,Owner,True,False);
 end else ReadValue(Stream,Value,nil,nil,AName,Owner,UseCallback,False);
 end else ReadValue(Stream,Value,nil,nil,AName,Owner,UseCallback,False);
 end;
 end;
end;
procedure TSerialTypes.Remove(Value:TTypeView);begin Model(moTypeRemove,Self,Value,nil,nil,nil,nil,nil,nil);end;
procedure TSerialTypes.CollectArrays(Value:TTypeView);begin if Value.Kind=6 then if IndexOf(Value)=-1 then begin Add(Value);CollectArrays(Value.Element);end;end;
procedure TContext.UntrackArrays(Value:TTypeView);begin if Value.Kind=6 then begin ParentTable.Remove(Value);Value.Owner:=Self;UntrackArrays(Value.Element);end;end;
procedure TContext.ReadSerialized(Stream:TStream;Value:TTypeView;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean);begin ReadValue(Stream,Value,nil,nil,Name,Owner,UseCallback,False);end;
function TNativeFunctionInfo.ArgumentCount:Integer;begin Result:=Integer(Model(moFunctionCount,Self,nil,nil,nil,nil,nil,nil,nil));end;
function TNativeFunctionInfo.ArgumentAt(Index:Integer):TVariableView;begin Result:=TVariableView(Model(moFunctionArgument,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function TCallbackTable.Item(Index:Integer):TSizeCallback;begin Result:=TSizeCallback(Model(moCallbackItem,Self,Pointer(Index),nil,nil,nil,nil,nil,nil));end;
function FindNamedType(Table:Pointer;const Name:AnsiString):TTypeView;begin Result:=TTypeView(Model(moFindType,Table,@Name,nil,nil,nil,nil,nil,nil));end;
function FindNamedFunction(Table:Pointer;const Name:AnsiString):TNativeFunctionInfo;begin Result:=TNativeFunctionInfo(Model(moFindFunction,Table,@Name,nil,nil,nil,nil,nil,nil));end;
procedure TContext.PrepareCallbacks;
var I:Integer;C:TSizeCallback;
begin
 if TCallbackTable(Callbacks)<>nil then for I:=0 to TCallbackTable(Callbacks).Count-1 do begin
 C:=TCallbackTable(Callbacks).Item(I);C.ValueType:=FindNamedType(Self,C.TypeName);
 if(C.ValueType=nil)and(ParentTable<>nil)then C.ValueType:=FindNamedType(ParentTable,C.TypeName);
 if C.ValueType=nil then LogText('PrepareSerialProcList() - unknown serialized type: '+C.TypeName)else begin
 if C.WriteName<>''then begin
 C.WriteFunc:=FindNamedFunction(Self,C.WriteName);
 if(C.WriteFunc=nil)and(ParentTable<>nil)then C.WriteFunc:=FindNamedFunction(ParentTable,C.WriteName);
 if C.WriteFunc=nil then LogText('PrepareSerialProcList() - unknown serialize function: '+C.WriteName)else
 if C.WriteFunc.ArgumentCount>5then LogText('PrepareSerialProcList() - incorrect serialize arguments: '+C.WriteName);
 end else C.WriteFunc:=nil;
 if C.ReadName<>''then begin
 C.ReadFunc:=FindNamedFunction(Self,C.ReadName);
 if(C.ReadFunc=nil)and(ParentTable<>nil)then C.ReadFunc:=FindNamedFunction(ParentTable,C.ReadName);
 if C.ReadFunc=nil then LogText('PrepareSerialProcList() - unknown unserialize function: '+C.ReadName)else
 if C.ReadFunc.ArgumentCount>7then LogText('PrepareSerialProcList() - incorrect unserialize arguments: '+C.ReadName);
 end else C.ReadFunc:=nil;
 if C.MeasureName<>''then begin
 C.MeasureFunc:=FindNamedFunction(Self,C.MeasureName);
 if(C.MeasureFunc=nil)and(ParentTable<>nil)then C.MeasureFunc:=FindNamedFunction(ParentTable,C.MeasureName);
 if C.MeasureFunc=nil then LogText('PrepareSerialProcList() - unknown serialize size function: '+C.MeasureName)else
 if C.MeasureFunc.ArgumentCount>5then LogText('PrepareSerialProcList() - incorrect serialize size arguments: '+C.MeasureName);
 end else C.MeasureFunc:=nil;
 if C.PostName<>''then begin
 C.PostFunc:=FindNamedFunction(Self,C.PostName);
 if(C.PostFunc=nil)and(ParentTable<>nil)then C.PostFunc:=FindNamedFunction(ParentTable,C.PostName);
 if C.PostFunc=nil then LogText('PrepareSerialProcList() - unknown unserialize post function: '+C.PostName)else
 if C.PostFunc.ArgumentCount>3then LogText('PrepareSerialProcList() - incorrect unserialize post arguments: '+C.PostName);
 end else C.PostFunc:=nil;
 if C.SeekName<>''then begin
 C.SeekFunc:=FindNamedFunction(Self,C.SeekName);
 if(C.SeekFunc=nil)and(ParentTable<>nil)then C.SeekFunc:=FindNamedFunction(ParentTable,C.SeekName);
 if C.SeekFunc=nil then LogText('PrepareSerialProcList() - unknown unserialize seek function: '+C.SeekName)else
 if(C.SeekFunc.ArgumentCount>4)or(C.SeekFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect unserialize seek arguments: '+C.SeekName);
 end else C.SeekFunc:=nil;
 end;end;
 if BeforeWriteName=''then BeforeWriteFunc:=nil else begin
 BeforeWriteFunc:=FindNamedFunction(Self,BeforeWriteName);
 if(BeforeWriteFunc=nil)and(ParentTable<>nil)then BeforeWriteFunc:=FindNamedFunction(ParentTable,BeforeWriteName);
 if BeforeWriteFunc=nil then LogText('PrepareSerialProcList() - unknown before serialize function: '+BeforeWriteName)else
 if(BeforeWriteFunc.ArgumentCount<>1)or(BeforeWriteFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect before serialize arguments: '+BeforeWriteName);
 end;
 if AfterWriteName=''then AfterWriteFunc:=nil else begin
 AfterWriteFunc:=FindNamedFunction(Self,AfterWriteName);
 if(AfterWriteFunc=nil)and(ParentTable<>nil)then AfterWriteFunc:=FindNamedFunction(ParentTable,AfterWriteName);
 if AfterWriteFunc=nil then LogText('PrepareSerialProcList() - unknown after serialize function: '+AfterWriteName)else
 if(AfterWriteFunc.ArgumentCount<>1)or(AfterWriteFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect after serialize arguments: '+AfterWriteName);
 end;
 if FinalWriteName=''then FinalWriteFunc:=nil else begin
 FinalWriteFunc:=FindNamedFunction(Self,FinalWriteName);
 if(FinalWriteFunc=nil)and(ParentTable<>nil)then FinalWriteFunc:=FindNamedFunction(ParentTable,FinalWriteName);
 if FinalWriteFunc=nil then LogText('PrepareSerialProcList() - unknown final serialize function: '+FinalWriteName)else
 if(FinalWriteFunc.ArgumentCount<>1)or(FinalWriteFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect final serialize arguments: '+FinalWriteName);
 end;
 if BeforeReadName=''then BeforeReadFunc:=nil else begin
 BeforeReadFunc:=FindNamedFunction(Self,BeforeReadName);
 if(BeforeReadFunc=nil)and(ParentTable<>nil)then BeforeReadFunc:=FindNamedFunction(ParentTable,BeforeReadName);
 if BeforeReadFunc=nil then LogText('PrepareSerialProcList() - unknown before unserialize function: '+BeforeReadName)else
 if(BeforeReadFunc.ArgumentCount<>1)or(BeforeReadFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect before unserialize arguments: '+BeforeReadName);
 end;
 if AfterReadName=''then AfterReadFunc:=nil else begin
 AfterReadFunc:=FindNamedFunction(Self,AfterReadName);
 if(AfterReadFunc=nil)and(ParentTable<>nil)then AfterReadFunc:=FindNamedFunction(ParentTable,AfterReadName);
 if AfterReadFunc=nil then LogText('PrepareSerialProcList() - unknown after unserialize function: '+AfterReadName)else
 if(AfterReadFunc.ArgumentCount<>1)or(AfterReadFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect after unserialize arguments: '+AfterReadName);
 end;
 if FinalReadName=''then FinalReadFunc:=nil else begin
 FinalReadFunc:=FindNamedFunction(Self,FinalReadName);
 if(FinalReadFunc=nil)and(ParentTable<>nil)then FinalReadFunc:=FindNamedFunction(ParentTable,FinalReadName);
 if FinalReadFunc=nil then LogText('PrepareSerialProcList() - unknown final unserialize function: '+FinalReadName)else
 if(FinalReadFunc.ArgumentCount<>1)or(FinalReadFunc.ArgumentAt(0).ValueType.Kind<>2)then LogText('PrepareSerialProcList() - incorrect final unserialize arguments: '+FinalReadName);
 end;
end;
function TCallbackTable.FindName(const Name:AnsiString):Integer;var I:Integer;begin Result:=-1;for I:=0 to Count-1 do if NameEquals(Name,Data[I].TypeName)then begin Result:=I;Break;end;end;
function TCallbackTable.FindType(Value:TTypeView):Integer;var I:Integer;begin Result:=-1;for I:=0 to Count-1 do if Data[I].ValueType=Value then begin Result:=I;Break;end;end;
function TContext.TypeAt(Index:Integer):TTypeView;
begin if(Types<>nil)and(Index>=0)and(Index<Types.Count)then Result:=Types.Item(Index)else Result:=nil;end;
function TContext.TypeCount:Integer;begin if Types<>nil then Result:=Types.Count else Result:=0;end;
function TContext.SameType(A,B:TTypeView;SkipFields:Boolean):Boolean;
var I:Integer;
begin
 if A=B then Result:=True
 else if(A=nil)or(B=nil)then Result:=False
 else if A.Size<>B.Size then Result:=False else begin
 if A.Kind<>B.Kind then Result:=False else begin
 if A.Kind=7 then begin
 if A.MemberCount<>B.MemberCount then Result:=False else begin Result:=True;
 if not SkipFields then for I:=0 to A.MemberCount-1 do if not SameType(A.Member(I).ValueType,B.Member(I).ValueType,SkipFields)then begin Result:=False;Exit;end;
 end;
 end else if A.Kind=6 then begin if not SameType(A.Element,B.Element,SkipFields)then Result:=False else Result:=True;end
 else Result:=True;
 end;
 end;
end;
procedure TContext.ReadTypes(Node:TParserNode;const Clear:Boolean);
begin Model(moReadTypes,Self,Node,Pointer(Ord(Clear)),nil,nil,nil,nil,nil);end;
procedure TContext.LoadTypes(const Stream:TStream;Clear:Boolean);var I:Integer;Doc:TParserDocument;Node:TParserNode;begin if Types=nil then EnsureTypes;if Clear then ClearTypes;Doc:=DocumentClass.Create;Doc.ReadBinary(Stream);for I:=0 to Doc.Count-1 do begin Node:=Doc.Item(I);ReadTypes(Node,False);end;Doc.Free;end;
end.
