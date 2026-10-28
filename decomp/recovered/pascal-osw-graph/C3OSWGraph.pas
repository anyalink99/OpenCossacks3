unit C3OSWGraph;
interface
uses Classes,SysUtils,StrUtils;
type
 TOSWParserEx=class;
 TOSWParserStruct=class;
 TPersistentObject=class(TPersistent)
 public
  Tag:Integer;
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
  procedure V38;virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
 end;
 TPersistentObjectList=class(TPersistentObject)
 public
  Data:Pointer;Count,FCapacity,Growth:Integer;OwnsObjects:Boolean;
  function GetCapacity:Integer;
  property Capacity:Integer read GetCapacity;
  constructor Create;
  destructor Destroy;override;
  function Item(Index:Integer):TObject;
  property Items[Index:Integer]:TObject read Item;default;
  function Add(Value:TObject):Integer;
  function Remove(Value:TObject):Integer;
  procedure Clear;virtual;
 end;
 PObjectArray=^TObjectArray;
 TObjectArray=array[0..65535]of TObject;
 TReferenceParserList=class(TPersistentObjectList)
  procedure ClearOwned;virtual;
 end;
 TOSWParserRef=class
  FileName,Key:AnsiString;
 end;
 TOSWParserStruct=class
  Parent:TOSWParserStruct;Parser:TOSWParserEx;FChildren:TPersistentObjectList;
  Value,Name:AnsiString;Reference:TOSWParserRef;
  property Children:TPersistentObjectList read FChildren write FChildren;
  constructor Create(AParent:TOSWParserStruct);
  destructor Destroy;override;
  procedure Clear;
  procedure Attach(Node:TOSWParserStruct);
  procedure Detach(Node:TOSWParserStruct);
  function Count:Integer;
  function Item(Index:Integer):TOSWParserStruct;
  property Items[Index:Integer]:TOSWParserStruct read Item;default;
  function Find(Key:AnsiString):TOSWParserStruct;
  function FindExtended(Key:AnsiString):TOSWParserStruct;
  function FindOrCreate(Key:AnsiString):TOSWParserStruct;
  procedure CopyFrom(Source:TOSWParserStruct;ChildrenOnly:Boolean);
  function WriteBinary(Stream:TStream):Boolean;
  function ReadBinary(Stream:TStream):Boolean;
  function Capacity:Integer;
  function FindValue(Key:AnsiString):Boolean;
  function HasReference:Boolean;
  function ReferenceKey:AnsiString;
  function ReferenceFile:AnsiString;
  procedure SetReferenceKey(const Text:AnsiString);
  procedure SetReferenceFile(const Text:AnsiString);
 end;
 TOSWParserEx=class
  Nodes:TPersistentObjectList;Flag08,Writing:Boolean;Padding:Word;ErrorLine:Integer;
  constructor Create;
  destructor Destroy;override;
  procedure Clear;
  function Count:Integer;
  function Item(Index:Integer):TOSWParserStruct;
  property Items[Index:Integer]:TOSWParserStruct read Item;default;
  procedure Remove(Node:TOSWParserStruct);
  function AttachRoot(Node:TOSWParserStruct;Name,FileName,Key:AnsiString):TOSWParserStruct;
  function WriteBinary(Stream:TStream):Integer;
  function ReadBinary(Stream:TStream):Boolean;
  function LoadFile(FileName:AnsiString):Boolean;
  function Find(Key:AnsiString):TOSWParserStruct;
 end;
 TReferParser=class
  Parser:TOSWParserEx;URL:AnsiString;
  constructor Create(AURL:AnsiString);
  destructor Destroy;override;
 end;
 TRegExpr=class
  NativeGap:array[0..331]of Byte;
  constructor Create;
  destructor Destroy;override;
  procedure SetExpression(const Text:AnsiString);
  function Exec(const Text:AnsiString):Boolean;
  function ExecNext:Boolean;
  function Match(Index:Integer):AnsiString;
 end;
 TGraphHook=function(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
var GraphHook:TGraphHook;ReferenceParsers:TReferenceParserList;ReferenceUsers:Integer;
procedure CopyNodes(Node:TOSWParserStruct;const Source:TOSWParserStruct;ChildrenOnly:Boolean);
function GetReferenceParser(URL:AnsiString):TOSWParserEx;
procedure ClearReferences;
procedure BeginReferences;
procedure EndReferences;
function SplitAssignment(Text:AnsiString;var Key,Value:AnsiString):Boolean;
function ParseReference(Text:AnsiString;var FileName,Key:AnsiString):Boolean;
function IsIndexedName(const Text:AnsiString):Boolean;
function ResolveReferences(Node:TOSWParserStruct):Boolean;
function OSWChild(const Name:AnsiString;Node:TOSWParserStruct;FileName,Key:AnsiString):TOSWParserStruct;
implementation
function Boundary(const Operation:AnsiString;Instance:TObject;A:Integer=0;B:Integer=0;C:Integer=0):Integer;
begin if not Assigned(GraphHook)then raise Exception.Create('Native OSW graph boundary requires fixture hook: '+Operation);Result:=GraphHook(Operation,Instance,A,B,C);end;
function TPersistentObjectList.GetCapacity:Integer;begin Result:=FCapacity;end;
procedure TReferenceParserList.ClearOwned;begin Clear;end;
constructor TPersistentObjectList.Create;begin Tag:=Integer(TList.Create);OwnsObjects:=True;end;
destructor TPersistentObjectList.Destroy;begin Clear;TList(Tag).Free;inherited Destroy;end;
function TPersistentObjectList.Item(Index:Integer):TObject;begin Result:=TObject(TList(Tag)[Index]);end;
function TPersistentObjectList.Add(Value:TObject):Integer;begin Result:=TList(Tag).Add(Value);Data:=TList(Tag).List;Count:=TList(Tag).Count;FCapacity:=TList(Tag).Capacity;end;
function TPersistentObjectList.Remove(Value:TObject):Integer;begin Result:=TList(Tag).Remove(Value);Data:=TList(Tag).List;Count:=TList(Tag).Count;end;
procedure TPersistentObjectList.Clear;var I:Integer;begin if OwnsObjects then for I:=0 to Count-1 do Item(I).Free;TList(Tag).Clear;Count:=0;Data:=nil;end;
constructor TOSWParserStruct.Create(AParent:TOSWParserStruct);
begin Parent:=AParent;Parser:=nil;Reference:=nil;if Parent<>nil then Parent.Attach(Self);Name:='';Children:=TPersistentObjectList.Create;Children.OwnsObjects:=False;Value:=#0;end;
procedure TOSWParserStruct.Clear;
begin while Children.Count<>0 do Item(0).Free;Children.Clear;Value:=#0;end;
procedure TOSWParserStruct.Attach(Node:TOSWParserStruct);begin if Node<>nil then begin Children.Add(Node);Node.Parser:=Parser;end;end;
procedure TOSWParserStruct.Detach(Node:TOSWParserStruct);begin if Node<>nil then if Children.Remove(Node)>=0 then Node.Parent:=nil;end;
function TOSWParserStruct.Count:Integer;begin Result:=Children.Count;end;
function TOSWParserStruct.Item(Index:Integer):TOSWParserStruct;begin Result:=TOSWParserStruct(Children.Item(Index));end;
function TOSWParserStruct.Find(Key:AnsiString):TOSWParserStruct;
var I,Dot,N:Integer;Head,Text:AnsiString;
begin
 Text:=Key;N:=Length(Text);
 if (N>1)and((Text[1]in[#9,' '])or(Text[N]in[#9,' ']))then begin Text:=Trim(Text);N:=Length(Text);end;
 Dot:=Pos('.',Text);if Dot>0 then Head:=Copy(Text,1,Dot-1)else Head:=Text;
 for I:=0 to Children.Count-1 do begin
  Result:=TOSWParserStruct(Children.Items[I]);
  if SameText(Result.Name,Head)then begin if Dot<>0 then Result:=Result.Find(Copy(Text,Dot+1,N));Exit;end;
 end;
 Result:=nil;
end;

constructor TOSWParserEx.Create;
begin ErrorLine:=-1;Nodes:=TPersistentObjectList.Create;Nodes.OwnsObjects:=False;Flag08:=True;Writing:=True;end;
destructor TOSWParserEx.Destroy;begin Clear;Nodes.Free;ErrorLine:=-1;inherited Destroy;end;
procedure TOSWParserEx.Clear;begin while Nodes.Count<>0 do TOSWParserStruct(Nodes.Item(0)).Free;Nodes.Clear;end;
function TOSWParserEx.Count:Integer;begin Result:=Nodes.Count;end;
function TOSWParserEx.Item(Index:Integer):TOSWParserStruct;begin if(Index<0)or(Index>=Count)then Result:=nil else Result:=TOSWParserStruct(Nodes.Item(Index));end;
function TOSWParserEx.LoadFile(FileName:AnsiString):Boolean;begin Result:=Boundary('parser.file_load',Self,Integer(Pointer(FileName)))<>0;end;
function ListItem(List:TPersistentObjectList;Index:Integer):TObject;
begin Result:=List.Item(Index);end;
function TOSWParserStruct.FindExtended(Key:AnsiString):TOSWParserStruct;
begin Result:=TOSWParserStruct(Boundary('node.find',Self,Integer(Pointer(Key))));end;
function TOSWParserEx.Find(Key:AnsiString):TOSWParserStruct;
begin Result:=TOSWParserStruct(Boundary('parser.find',Self,Integer(Pointer(Key))));end;
constructor TReferParser.Create(AURL:AnsiString);begin Parser:=TOSWParserEx.Create;URL:=AURL;end;
destructor TReferParser.Destroy;begin Parser.Free;inherited Destroy;end;
destructor TOSWParserStruct.Destroy;
begin
 if Parent<>nil then Parent.Detach(Self)else if Parser<>nil then Parser.Remove(Self);
 Parent:=nil;Parser:=nil;Clear;Children.Free;if Reference<>nil then FreeAndNil(Reference);inherited Destroy;
end;
function TOSWParserStruct.FindOrCreate(Key:AnsiString):TOSWParserStruct;
var Dot:Integer;Current:TOSWParserStruct;Part,Text:AnsiString;
begin
 Text:=Trim(Key);
 if Text<>'*' then begin Current:=Self;repeat
  Dot:=Pos('.',Text);if Dot>0 then begin Part:=Copy(Text,1,Dot-1);Delete(Text,1,Dot);end else Part:=Text;
  Result:=Current.Find(Part);if Result=nil then begin Result:=TOSWParserStruct.Create(Current);Result.Name:=Part;end;
  Current:=Result;
 until Dot=0;
 end else begin Result:=TOSWParserStruct.Create(Self);Result.Name:='*';end;
end;
procedure CopyNodes(Node:TOSWParserStruct;const Source:TOSWParserStruct;ChildrenOnly:Boolean);
begin Boundary('node.copy',Node,Integer(Source),Integer(ChildrenOnly));end;
procedure TOSWParserStruct.CopyFrom(Source:TOSWParserStruct;ChildrenOnly:Boolean);
begin CopyNodes(Self,Source,ChildrenOnly);end;
function NativeChars(var Text:AnsiString):PChar;
begin UniqueString(Text);Result:=Pointer(Text);end;
function TOSWParserStruct.WriteBinary(Stream:TStream):Boolean;
var N,I:Integer;
begin
 Result:=True;N:=Length(Name);Stream.Write(N,4);if N>0 then Stream.Write(NativeChars(Name)^,Length(Name));
 N:=Length(Value);Stream.Write(N,4);if N>0 then Stream.Write(NativeChars(Value)^,Length(Value));
 N:=Count;Stream.Write(N,4);for I:=0 to N-1 do Item(I).WriteBinary(Stream);
end;
function TOSWParserStruct.ReadBinary(Stream:TStream):Boolean;
var N,I:Integer;
begin
 Clear;Result:=True;N:=0;Stream.Read(N,4);SetLength(Name,N);if N>0 then Stream.Read(Name[1],N);
 N:=0;Stream.Read(N,4);SetLength(Value,N);if N>0 then Stream.Read(Value[1],N);
 N:=0;Stream.Read(N,4);for I:=0 to N-1 do begin Result:=TOSWParserStruct.Create(Self).ReadBinary(Stream);if not Result then Exit;end;
end;
function TOSWParserStruct.Capacity:Integer;begin Result:=Children.Capacity;end;
function TOSWParserStruct.FindValue(Key:AnsiString):Boolean;
var Node:TOSWParserStruct;
begin if Key=#0 then Node:=Self else Node:=Find(Key);Result:=Node<>nil;end;
function TOSWParserStruct.HasReference:Boolean;begin Result:=(Reference<>nil)and((Reference.FileName<>'')or(Reference.Key<>''));end;
function TOSWParserStruct.ReferenceKey:AnsiString;begin if Reference<>nil then Result:=Reference.Key else Result:='';end;
function TOSWParserStruct.ReferenceFile:AnsiString;begin if Reference<>nil then Result:=Reference.FileName else Result:='';end;
procedure TOSWParserStruct.SetReferenceKey(const Text:AnsiString);
begin if Reference<>nil then begin Reference.Key:=Text;if(Reference.Key='')and(Reference.FileName='')then FreeAndNil(Reference);end
 else if Text<>''then begin Reference:=TOSWParserRef.Create;Reference.Key:=Text;end;end;
procedure TOSWParserStruct.SetReferenceFile(const Text:AnsiString);
begin if Reference<>nil then begin Reference.FileName:=Text;if(Reference.Key='')and(Reference.FileName='')then FreeAndNil(Reference);end
 else if Text<>''then begin Reference:=TOSWParserRef.Create;Reference.FileName:=Text;end;end;
procedure TOSWParserEx.Remove(Node:TOSWParserStruct);begin if Node<>nil then Nodes.Remove(Node);end;
function TOSWParserEx.AttachRoot(Node:TOSWParserStruct;Name,FileName,Key:AnsiString):TOSWParserStruct;
begin
 if Node=nil then Node:=TOSWParserStruct.Create(nil);
 Result:=Node;
 if Self<>Node.Parser then begin
  if Node.Parent<>nil then Node.Parent.Detach(Node);
  Node.Parser:=Self;Nodes.Add(Node);Result.Name:=Name;Result.SetReferenceFile(FileName);Result.SetReferenceKey(Key);
  if Result.HasReference then ResolveReferences(Result);
 end;
end;
const Magic:array[0..3]of Byte=($14,$15,$16,$17);
function TOSWParserEx.WriteBinary(Stream:TStream):Integer;
begin Result:=Boundary('parser.write_binary',Self,Integer(Stream));end;
function TOSWParserEx.ReadBinary(Stream:TStream):Boolean;
var I,N:Integer;B:Byte;
begin
 Result:=False;for I:=0 to 3 do begin Stream.Read(B,1);if B<>Magic[I] then Exit;end;
 N:=0;Stream.Read(N,4);for I:=0 to N-1 do begin Result:=AttachRoot(nil,'','','').ReadBinary(Stream);if not Result then Exit;end;Result:=True;
end;
function GetReferenceParser(URL:AnsiString):TOSWParserEx;
var I:Integer;Entry:TReferParser;
begin
 Result:=nil;
 for I:=0 to ReferenceParsers.Count-1 do
  if SameText(TReferParser(PObjectArray(ReferenceParsers.Data)^[I]).URL,URL)then begin Result:=TReferParser(PObjectArray(ReferenceParsers.Data)^[I]).Parser;Break;end;
 if Result=nil then begin Entry:=TReferParser.Create(URL);Entry.Parser.LoadFile(URL);ReferenceParsers.Add(Entry);Result:=Entry.Parser;end;
end;
procedure ClearReferences;begin ReferenceParsers.ClearOwned;end;
procedure BeginReferences;begin Inc(ReferenceUsers);end;
procedure EndReferences;begin if ReferenceUsers>0 then begin Dec(ReferenceUsers);if ReferenceUsers=0 then ClearReferences;end;end;
function SplitAssignment(Text:AnsiString;var Key,Value:AnsiString):Boolean;
var N,I:Integer;T:AnsiString;
begin T:=Trim(Text);N:=Length(T);I:=Pos('=',T);if I<>0 then begin Value:=Trim(Copy(T,I+1,N-I));Key:=Trim(Copy(T,1,I-1));Result:=True;end else Result:=False;
end;
constructor TRegExpr.Create;begin Boundary('regex.create',Self);end;
destructor TRegExpr.Destroy;begin Boundary('regex.destroy',Self);inherited Destroy;end;
procedure TRegExpr.SetExpression(const Text:AnsiString);begin Boundary('regex.expression',Self,Integer(Pointer(Text)));end;
function TRegExpr.Exec(const Text:AnsiString):Boolean;begin Result:=Boundary('regex.exec',Self,Integer(Pointer(Text)))<>0;end;
function TRegExpr.ExecNext:Boolean;begin Result:=Boundary('regex.next',Self)<>0;end;
function TRegExpr.Match(Index:Integer):AnsiString;begin Boundary('regex.match',Self,Index,Integer(@Result));end;
function ParseReference(Text:AnsiString;var FileName,Key:AnsiString):Boolean;
var RE:TRegExpr;A,B:AnsiString;
begin
 FileName:='';Key:='';Result:=False;RE:=TRegExpr.Create;RE.SetExpression('(\w*)(\s|)=(\s|)([^;]*)');
 if RE.Exec(Text)then repeat
  if SameText(RE.Match(1),'refurl')then begin if SplitAssignment(RE.Match(0),A,B)then begin FileName:=B;Result:=True;end;end
  else if SameText(RE.Match(1),'refkey')then begin if SplitAssignment(RE.Match(0),A,B)then begin Key:=B;Result:=True;end;end;
 until not RE.ExecNext;
 RE.Free;
end;
function IsIndexedName(const Text:AnsiString):Boolean;
begin Result:=Boundary('name.indexed',nil,Integer(Pointer(Text)))<>0;end;
function ResolveReferences(Node:TOSWParserStruct):Boolean;
var P:TOSWParserEx;Text:AnsiString;Source:TOSWParserStruct;
begin
 if(Node<>nil)and Node.HasReference then begin
  BeginReferences;if Node.ReferenceFile=''then P:=Node.Parser else P:=GetReferenceParser(Node.ReferenceFile);
  if P<>nil then begin Source:=P.Find(Node.ReferenceKey);if Source<>nil then begin Node.CopyFrom(Source,True);Result:=True;end else Result:=False;end else Result:=False;
  EndReferences;
 end else Result:=False;
end;
function OSWChild(const Name:AnsiString;Node:TOSWParserStruct;FileName,Key:AnsiString):TOSWParserStruct;
var I,J:Integer;Part,Text:AnsiString;
begin
 Result:=Node;Text:=Trim(Name);
 if Text=''then begin Result:=nil;Exit;end;
 begin
  I:=1;J:=PosEx('.',Text,I);
  while J<>0 do begin Part:=Copy(Text,I,J-I);if Part<>''then Result:=Result.FindOrCreate(Part);I:=J+1;J:=PosEx('.',Text,I);end;
  if I=1 then Result:=Result.FindOrCreate(Text)else begin Part:=Copy(Text,I,Length(Text));if Part<>''then Result:=Result.FindOrCreate(Part);end;
  Result.SetReferenceFile(FileName);Result.SetReferenceKey(Key);if Result.HasReference then ResolveReferences(Result);
 end;
end;
end.
