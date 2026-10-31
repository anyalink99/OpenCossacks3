unit C3ScriptArchive;
interface
uses Classes,SysUtils,C3StateWire;
type
 TTypeView=class;TContext=class;
 TSizeCallback=class
 Gap004:array[0..$33]of Byte;SkipFields:Boolean;
 function Measure(Data:Pointer;var Name:AnsiString;Owner:Pointer;Value:TTypeView):Integer;
 procedure WriteData(Stream:TStream;Data:Pointer;Value:TTypeView;Owner:Pointer;var Name:AnsiString);
 end;
 TVariableView=class
  Name:AnsiString;Gap008:array[0..11]of Byte;Data:Pointer;ValueType:TTypeView;
 end;
 TTypeView=class
  Name:AnsiString;Gap008:array[0..$23]of Byte;Kind:Byte;Gap02D:array[0..6]of Byte;Low,High:Integer;Element:TTypeView;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;function Size:Integer;virtual;abstract;
  procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  function KindTag:Byte;virtual;abstract;
  procedure V1C;virtual;abstract;procedure V20;virtual;abstract;
  function Find(const Name:AnsiString;Category:Byte;Flags:Integer):Pointer;virtual;abstract;
  function MemberCount:Integer;function Member(Index:Integer):TVariableView;
  function ArrayName:AnsiString;
 end;
 TSerialTypes=class
  function Count:Integer;function Item(Index:Integer):TTypeView;
 end;
 TParserNode=class
  Gap004:array[0..11]of Byte;Name,Value:AnsiString;
  function Count:Integer;function Item(Index:Integer):TParserNode;function Section(Index:Integer):TParserNode;
  function Add(const Name:AnsiString):TParserNode;procedure Clear;
  function Child(const Name:AnsiString):TParserNode;
  function GetString(const Key,Default:AnsiString):AnsiString;function GetInteger(const Key:AnsiString;Default:Integer):Integer;
  procedure PutString(const Key,Value:AnsiString);procedure PutInteger(const Key:AnsiString;Value:Integer);
 end;
 TParserDocument=class
  constructor Create;
  function Count:Integer;function Item(Index:Integer):TParserNode;
  function Add(A,B,C,D:Integer):TParserNode;
  procedure ReadBinary(Stream:TStream);procedure ReadText(Stream:TStream);
  procedure WriteBinary(Stream:TStream);procedure WriteText(Stream:TStream);
 end;
 TDocumentClass=class of TParserDocument;
 TContext=class
  Gap004:array[0..159]of Byte;Variables:TStrings;Gap0A8:array[0..11]of Byte;Types:TSerialTypes;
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
  procedure EnsureTypes;procedure ClearTypes;
  function TypeCount:Integer;function TypeAt(Index:Integer):TTypeView;
  function FindArray(Value:TTypeView):Integer;function FindClass(Value:TTypeView):Integer;
  function AddType(Value:TTypeView):Integer;
  function CollectType(Value:TTypeView):Integer;
  function SameType(A,B:TTypeView;SkipFields:Boolean):Boolean;
  function FindVariable(const Name:AnsiString):TVariableView;
  function IsArrayFormat(const Value:AnsiString):Boolean;
  function CreateArray(Node:TParserNode):TTypeView;
  function CreateClass(const Value:AnsiString):TTypeView;
  function FindClassName(const Value:AnsiString):TTypeView;
  procedure LoadClass(Value:TTypeView;Node:TParserNode);
  procedure PrepareTypes;
  procedure SaveArray(Value:TTypeView;Node:TParserNode);procedure SaveClass(Value:TTypeView;Node:TParserNode);
  procedure LoadTypes(const Stream:TStream;Clear:Boolean);procedure SaveTypes(Stream:TStream);
  procedure ReadTypes(Node:TParserNode;const Clear:Boolean);procedure WriteTypes(Node:TParserNode;const Clear:Boolean);
  function BaseType(Value:TTypeView):TTypeView;
  function SizeCallback(Value:TTypeView):TSizeCallback;
  procedure PrepareWrite(Value:TTypeView;UseCallback:Boolean;out Callback:TSizeCallback;out Skip:Boolean);
  function ValueSize(Value:TTypeView;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean):Integer;
  procedure WriteValue(Stream:TStream;Value:TTypeView;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean);
  procedure ReadValue(Stream:TStream;Value:TTypeView;DestType:TTypeView;Data:Pointer;const Name:AnsiString;A,B,C:Boolean);
  procedure SaveVariables(Stream:TStream);procedure LoadVariables(Stream:TStream);
 end;
 TCacheSlots=class
  Gap004:Integer;Data:Pointer;Count:Integer;
 end;
 TCacheEntry=class
  Items:TCacheSlots;
  procedure ReleaseItem(Index:Integer);procedure Finish;procedure Clear;
 end;
 TCacheEntries=array[0..$FFFFFF]of TCacheEntry;PCacheEntries=^TCacheEntries;
 TScriptCache=class
  Gap004:Integer;Data:PCacheEntries;Count:Integer;
  function Item(Index:Integer):TCacheEntry;procedure Clear;
 end;
var DocumentClass:TDocumentClass;Builtin0,Builtin1,Builtin2,Builtin3,Builtin4,Builtin5,Builtin6,Builtin7,Builtin8,Builtin9:TTypeView;
function FindBuiltin(const Name:AnsiString):TTypeView;
function IsArrayType(Value:TTypeView):Boolean;
function FindType(Table:TTypeView;const Name:AnsiString):TTypeView;
function FindVariable(Table:TContext;const Name:AnsiString):TVariableView;
function NameEquals(const A,B:AnsiString):Boolean;
function LogText(const Text:AnsiString):AnsiString;
var ScriptFixtureModels:Boolean=False;
implementation
procedure Boundary;begin raise Exception.Create('Retained native script archive boundary');end;
function NameEquals(const A,B:AnsiString):Boolean;begin if not ScriptFixtureModels then Boundary;Result:=SameText(A,B);end;
function LogText(const Text:AnsiString):AnsiString;begin Boundary;Result:='';end;
function TTypeView.MemberCount:Integer;begin Boundary;Result:=0;end;
function TTypeView.Member(Index:Integer):TVariableView;begin Boundary;Result:=nil;end;
function TTypeView.ArrayName:AnsiString;begin Boundary;Result:='';end;
function TSerialTypes.Count:Integer;begin Boundary;Result:=0;end;
function TSerialTypes.Item(Index:Integer):TTypeView;begin Boundary;Result:=nil;end;
function TParserNode.Count:Integer;begin Boundary;Result:=0;end;
function TParserNode.Item(Index:Integer):TParserNode;begin Boundary;Result:=nil;end;
function TParserNode.Section(Index:Integer):TParserNode;begin Boundary;Result:=nil;end;
function TParserNode.Add(const Name:AnsiString):TParserNode;begin Boundary;Result:=nil;end;
procedure TParserNode.Clear;begin Boundary;end;
constructor TParserDocument.Create;begin Boundary;end;
function TParserNode.Child(const Name:AnsiString):TParserNode;begin Boundary;Result:=nil;end;
function TParserNode.GetString(const Key,Default:AnsiString):AnsiString;begin Boundary;Result:='';end;
function TParserNode.GetInteger(const Key:AnsiString;Default:Integer):Integer;begin Boundary;Result:=0;end;
procedure TParserNode.PutString(const Key,Value:AnsiString);begin Boundary;end;
procedure TParserNode.PutInteger(const Key:AnsiString;Value:Integer);begin Boundary;end;
function TParserDocument.Count:Integer;begin Boundary;Result:=0;end;
function TParserDocument.Item(Index:Integer):TParserNode;begin Boundary;Result:=nil;end;
function TParserDocument.Add(A,B,C,D:Integer):TParserNode;begin Boundary;Result:=nil;end;
procedure TParserDocument.ReadBinary(Stream:TStream);begin Boundary;end;
procedure TParserDocument.ReadText(Stream:TStream);begin Boundary;end;
procedure TParserDocument.WriteBinary(Stream:TStream);begin Boundary;end;
procedure TParserDocument.WriteText(Stream:TStream);begin Boundary;end;
function TContext.Find(const Name:AnsiString;Category:Byte;Flags:Integer):Pointer;begin Boundary;Result:=nil;end;
procedure TContext.EnsureTypes;begin Boundary;end;
procedure TContext.ClearTypes;begin Boundary;end;
function TContext.FindArray(Value:TTypeView):Integer;begin Boundary;Result:=0;end;
function TContext.FindClass(Value:TTypeView):Integer;begin Boundary;Result:=0;end;
function TContext.AddType(Value:TTypeView):Integer;begin Boundary;Result:=0;end;
function TContext.IsArrayFormat(const Value:AnsiString):Boolean;begin Boundary;Result:=False;end;
function TContext.CreateArray(Node:TParserNode):TTypeView;begin Boundary;Result:=nil;end;
function TContext.CreateClass(const Value:AnsiString):TTypeView;begin Boundary;Result:=nil;end;
function TContext.FindClassName(const Value:AnsiString):TTypeView;begin Boundary;Result:=nil;end;
procedure TContext.LoadClass(Value:TTypeView;Node:TParserNode);begin Boundary;end;
procedure TContext.PrepareTypes;begin Boundary;end;
procedure TContext.SaveArray(Value:TTypeView;Node:TParserNode);begin Boundary;end;
procedure TContext.SaveClass(Value:TTypeView;Node:TParserNode);begin Boundary;end;
function TSizeCallback.Measure(Data:Pointer;var Name:AnsiString;Owner:Pointer;Value:TTypeView):Integer;begin Boundary;Result:=0;end;
procedure TSizeCallback.WriteData(Stream:TStream;Data:Pointer;Value:TTypeView;Owner:Pointer;var Name:AnsiString);begin Boundary;end;
function TContext.BaseType(Value:TTypeView):TTypeView;begin Boundary;Result:=nil;end;
function TContext.SizeCallback(Value:TTypeView):TSizeCallback;begin Boundary;Result:=nil;end;
procedure TContext.PrepareWrite(Value:TTypeView;UseCallback:Boolean;out Callback:TSizeCallback;out Skip:Boolean);begin Boundary;end;
function TContext.ValueSize(Value:TTypeView;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean):Integer;begin Boundary;end;
procedure TContext.WriteValue(Stream:TStream;Value:TTypeView;Data:Pointer;const Name:AnsiString;Owner:Pointer;UseCallback:Boolean);begin Boundary;end;
procedure TContext.ReadValue(Stream:TStream;Value:TTypeView;DestType:TTypeView;Data:Pointer;const Name:AnsiString;A,B,C:Boolean);begin Boundary;end;
procedure TCacheEntry.ReleaseItem(Index:Integer);begin Boundary;end;
procedure TCacheEntry.Finish;begin Boundary;end;
function IsArrayType(Value:TTypeView):Boolean;begin Result:=(Value<>nil)and(Value.KindTag=6)and((Value.Kind>=1)or(Value.Kind<=5));end;
function FindType(Table:TTypeView;const Name:AnsiString):TTypeView;begin Result:=TTypeView(Table.Find(Name,6,0));end;
function FindVariable(Table:TContext;const Name:AnsiString):TVariableView;begin Result:=TVariableView(Table.Find(Name,4,0));end;
function TContext.FindVariable(const Name:AnsiString):TVariableView;begin Result:=C3ScriptArchive.FindVariable(Self,Name);end;
function TContext.TypeAt(Index:Integer):TTypeView;
begin if(Types<>nil)and(Index>=0)and(Index<Types.Count)then Result:=Types.Item(Index)else Result:=nil;end;
function TContext.TypeCount:Integer;begin if Types<>nil then Result:=Types.Count else Result:=0;end;
function TContext.CollectType(Value:TTypeView):Integer;
var I:Integer;
begin
 if(Value.Kind<>7)and(Value.Kind<>6)then Result:=-1 else begin
 if Value.Kind=7 then Result:=FindClass(Value)else Result:=FindArray(Value);
 if Result=-1 then begin EnsureTypes;
 if Value.Kind=7 then for I:=0 to Value.MemberCount-1 do CollectType(Value.Member(I).ValueType)
 else if Value.Kind=6 then CollectType(Value.Element);
 Result:=AddType(Value);end;
 end;
end;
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
function FindBuiltin(const Name:AnsiString):TTypeView;
begin
 Result:=Builtin0;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin1;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin2;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin3;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin4;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin5;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin6;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin7;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin8;if NameEquals(Result.Name,Name)then Exit;
 Result:=Builtin9;if NameEquals(Result.Name,Name)then Exit;
 Result:=nil;
end;
procedure TContext.ReadTypes(Node:TParserNode;const Clear:Boolean);
var I:Integer;Item:TParserNode;Value:TTypeView;
begin
 if Types=nil then EnsureTypes;if Clear then ClearTypes;
 for I:=0 to Node.Count-1 do begin
 Item:=Node.Section(I);
 if Item.Count>0 then begin
 Value:=FindClassName(Item.Value);if Value=nil then Value:=CreateClass(Item.Value);
 if Value<>nil then LoadClass(Value,Item)else LogText('LoadSerialFromParser() - failed to create class: '+Item.Value);
 end else begin
 if IsArrayFormat(Item.Name)then begin if CreateArray(Item)=nil then LogText('LoadSerialFromParser() - failed to create array: '+Item.Value);end
 else LogText('LoadSerialFromParser() - invalid format of array: '+Item.Value);
 end;end;
 PrepareTypes;
end;
procedure TContext.WriteTypes(Node:TParserNode;const Clear:Boolean);
var I:Integer;Value:TTypeView;
begin
 if Clear then Node.Clear;
 if Types<>nil then for I:=0 to Types.Count-1 do begin
 Value:=TypeAt(I);
 if Value.Kind=7 then SaveClass(Value,Node.Add(Value.Name))
 else if Value.Kind=6 then SaveArray(Value,Node.Add(Value.ArrayName));
 end;
end;
procedure TContext.LoadTypes(const Stream:TStream;Clear:Boolean);begin Boundary;end;
procedure TContext.SaveTypes(Stream:TStream);
var Doc:TParserDocument;Node:TParserNode;
begin Doc:=DocumentClass.Create;Node:=Doc.Add(0,0,0,0);WriteTypes(Node,False);Doc.WriteBinary(Stream);Doc.Free;end;
procedure TContext.SaveVariables(Stream:TStream);
var Name:AnsiString;I,N,Index,Size,Bytes:Integer;Variable:TVariableView;
begin
 if Variables=nil then N:=0 else begin N:=0;for I:=0 to Variables.Count-1 do if FindVariable(Variables[I])<>nil then Inc(N);end;
 Stream.Write(N,4);
 if N>0 then for I:=0 to Variables.Count-1 do begin
 Name:=Variables[I];Variable:=FindVariable(Name);
 if Variable<>nil then begin
 Index:=CollectType(Variable.ValueType);if Index=-1 then if IsArrayType(Variable.ValueType)then Index:=-2;
 Size:=Variable.ValueType.Size;Bytes:=ValueSize(Variable.ValueType,Variable.Data,Variable.Name,nil,True);
 WriteString(Stream,Variable.Name);WriteString(Stream,Variable.ValueType.Name);Stream.Write(Index,4);Stream.Write(Size,4);Stream.Write(Bytes,4);
 WriteValue(Stream,Variable.ValueType,Variable.Data,Variable.Name,nil,True);
 end;end;
end;
procedure TContext.LoadVariables(Stream:TStream);
var DestType:TTypeView;Name,TypeName:AnsiString;N,Index,Size,Bytes,I:Integer;Value:TTypeView;Variable:TVariableView;Data:Pointer;
begin
 Stream.Read(N,4);
 for I:=0 to N-1 do begin
 Name:=ReadString(Stream);TypeName:=ReadString(Stream);Stream.Read(Index,4);Stream.Read(Size,4);Stream.Read(Bytes,4);
 Variable:=FindVariable(Name);
 if Variable<>nil then begin
 if Index=-2 then Value:=FindBuiltin(TypeName)
 else if(Index>=0)and(Index<TypeCount)and(TypeAt(Index).Kind=Variable.ValueType.Kind)then Value:=TypeAt(Index)
 else begin if Types<>nil then Value:=FindType(TTypeView(Types),TypeName)else Value:=nil;end;
 if(Value=nil)or(Value.Size<>Size)then begin Stream.Seek(Int64(Bytes),soCurrent);LogText('LoadSerializedFromBinStream() - serialized type not found: '+Name+'='+TypeName);end
 else begin
 DestType:=Variable.ValueType;Data:=Variable.Data;
 if SameType(Value,DestType,False)then ReadValue(Stream,nil,DestType,Data,Name,False,True,True)
 else if Value.Kind=DestType.Kind then ReadValue(Stream,Value,DestType,Data,Name,False,True,False)
 else begin Stream.Seek(Int64(Bytes),soCurrent);LogText('LoadSerializedFromBinStream() - invalid serialized type: '+Name+'='+TypeName);end;
 end;
 end else begin Stream.Seek(Int64(Bytes),soCurrent);LogText('LoadSerializedFromBinStream() - unknown serialized variable: '+Name+'='+TypeName);end;
 end;
end;
procedure TCacheEntry.Clear;var I:Integer;
begin for I:=0 to Items.Count-1 do ReleaseItem(I);Finish;end;
function TScriptCache.Item(Index:Integer):TCacheEntry;
begin if(Index>=0)and(Index<Count)then Result:=Data^[Index]else Result:=nil;end;
procedure TScriptCache.Clear;var I:Integer;begin for I:=0 to Count-1 do Item(I).Clear;end;
end.
