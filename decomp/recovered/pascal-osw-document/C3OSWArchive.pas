unit C3OSWArchive;
interface
uses SysUtils,Classes,C3OSWProperties;
type
 TIntegerListView=class Gap004:Integer;Count:Integer;
 procedure Clear;procedure Add(Value:Integer);function Item(Index:Integer):Integer;end;
 TIntegerListHandle=record Handle:TIntegerListView;end;
 TStringsHandle=record Value:TStrings;end;
 TNode=class(C3OSWProperties.TNode)
 function Find(const Name:AnsiString):TNode;function Ensure(const Name:AnsiString):TNode;function At(Index:Integer):TNode;
 function SerializeString(var Value:AnsiString;Name:AnsiString):Boolean;
 function SerializeLines(Lines:TStringsHandle;Name:AnsiString;Prefix:Boolean):Boolean;
 function SerializeMultiline(var Value:AnsiString;Name:AnsiString;Prefix:Boolean):Boolean;
 function IsReference:Boolean;function RefKey:AnsiString;function RefUrl:AnsiString;
 procedure ReadIntegerList(Name:AnsiString;Values:TIntegerListHandle);
 procedure WriteIntegerList(Name:AnsiString;Values:TIntegerListHandle);
 procedure ReadSet(Name:AnsiString;Names:array of AnsiString;Value:Pointer;Size:Integer);
 end;
type
 TCollectionView=class Gap004,Gap008:Integer;Count:Integer;end;
 TDocumentArchive=class
 Roots:TCollectionView;Encoding:Byte;Writing:Boolean;
 function Item(Index:Integer):TNode;
 procedure WriteNode(Node:TNode;Stream:TStream;Indent:AnsiString);
 function WriteText(Stream:TStream):Boolean;
 function SaveTextFile(Name:AnsiString):Boolean;
 end;
function ExtractDirectory(const Name:AnsiString):AnsiString;
function EnsureDirectories(const Name:AnsiString):Boolean;
function OpenStream(const Name:AnsiString;Mode:Word;Flags:Integer):TStream;
type
 TReferenceFlagHook=function(Node:TNode):Boolean;
 TReferenceTextHook=function(Node:TNode;URL:Boolean):AnsiString;
 TDocumentItemHook=function(Document:TDocumentArchive;Index:Integer):TNode;
 TIntegerClearHook=procedure(List:TIntegerListView);
 TIntegerAddHook=procedure(List:TIntegerListView;Value:Integer);
 TIntegerItemHook=function(List:TIntegerListView;Index:Integer):Integer;
 TSerializeStringHook=function(Node:TNode;var Value:AnsiString;const Name:AnsiString):Boolean;
 TDirectoryHook=function(const Name:AnsiString):Boolean;
 TOpenHook=function(const Name:AnsiString;Mode:Word;Flags:Integer):TStream;
var FixtureReferenceFlag:TReferenceFlagHook;FixtureReferenceText:TReferenceTextHook;
 FixtureDocumentItem:TDocumentItemHook;FixtureIntegerClear:TIntegerClearHook;
 FixtureIntegerAdd:TIntegerAddHook;FixtureIntegerItem:TIntegerItemHook;
 FixtureSerializeString:TSerializeStringHook;FixtureDirectory:TDirectoryHook;
 FixtureOpen:TOpenHook;
var MultilineBuffer:TStrings;
function NumericSection(const Value:AnsiString):Boolean;
function EqualNames(const A,B:AnsiString):Boolean;
implementation
function TNode.Find(const Name:AnsiString):TNode;begin Result:=TNode(inherited Find(Name));end;
function TNode.Ensure(const Name:AnsiString):TNode;begin Result:=TNode(inherited Ensure(Name));end;
function TNode.At(Index:Integer):TNode;begin Result:=TNode(inherited At(Index));end;
type TByteBuffer=array[0..MaxInt-1]of Byte;PByteBuffer=^TByteBuffer;
procedure Boundary;begin raise Exception.Create('Retained native document boundary');end;
procedure Model;begin if not C3OSWProperties.FixtureMode then Boundary;Inc(C3OSWProperties.FixtureCalls);end;


function TNode.SerializeString(var Value:AnsiString;Name:AnsiString):Boolean;begin Model;Result:=FixtureSerializeString(Self,Value,Name);end;
function TNode.IsReference:Boolean;begin Model;Result:=FixtureReferenceFlag(Self);end;
function TNode.RefKey:AnsiString;begin Model;Result:=FixtureReferenceText(Self,False);end;
function TNode.RefUrl:AnsiString;begin Model;Result:=FixtureReferenceText(Self,True);end;
function TDocumentArchive.Item(Index:Integer):TNode;begin Model;Result:=FixtureDocumentItem(Self,Index);end;
function ExtractDirectory(const Name:AnsiString):AnsiString;begin Model;Result:=SysUtils.ExtractFilePath(Name);end;
function EnsureDirectories(const Name:AnsiString):Boolean;begin Model;Result:=FixtureDirectory(Name);end;
function OpenStream(const Name:AnsiString;Mode:Word;Flags:Integer):TStream;begin Model;Result:=FixtureOpen(Name,Mode,Flags);end;
function EqualNames(const A,B:AnsiString):Boolean;begin Model;Result:=SameText(A,B);end;
procedure TIntegerListView.Clear;begin Model;FixtureIntegerClear(Self);end;
procedure TIntegerListView.Add(Value:Integer);begin Model;FixtureIntegerAdd(Self,Value);end;
function TIntegerListView.Item(Index:Integer):Integer;begin Model;Result:=FixtureIntegerItem(Self,Index);end;
function NumericSection(const Value:AnsiString):Boolean;
var I,N:Integer;P:PAnsiChar;
begin Model;Result:=False;N:=Length(Value);if N<>0 then begin I:=0;P:=PAnsiChar(Value);if P^='*'then Result:=True else begin
 while N>I do begin if(P^>'9')or(P^<'0')then Exit;Inc(P);Inc(I);end;Result:=True;end;end;end;


procedure TNode.ReadIntegerList(Name:AnsiString;Values:TIntegerListHandle);
var Node:TNode;I:Integer;
begin if(Values.Handle<>nil)and(Name<>'')then begin Node:=Find(Name);Values.Handle.Clear;
 if Node<>nil then for I:=0 to Node.Count-1 do Values.Handle.Add(Node.At(I).IntegerValue);end;end;
procedure TNode.WriteIntegerList(Name:AnsiString;Values:TIntegerListHandle);
var Node:TNode;I:Integer;
begin if(Values.Handle<>nil)and(Name<>'')then begin if Name=#0 then Node:=Self else Node:=Ensure(Name);Node.ClearChildren;
 for I:=0 to Values.Handle.Count-1 do Node.WriteInteger('*',Values.Handle.Item(I));end;end;
procedure TNode.ReadSet(Name:AnsiString;Names:array of AnsiString;Value:Pointer;Size:Integer);
var Node:TNode;Key:AnsiString;I,J:Integer;P:PByte;
begin Node:=Find(Name);if(Node<>nil)and(Size<=8)and(Size*8>=Length(Names))then
 for I:=Node.Count-1 downto 0 do begin Key:=Node.At(I).Key;
 for J:=High(Names)downto 0 do if EqualNames(Key,Names[J])then begin
 P:=PByte(Value);Inc(P,J div 8);
 if Node.At(I).BooleanValue then P^:=P^or(1 shl(J mod 8))else P^:=P^and not(1 shl(J mod 8));Break;
 end;end;end;

function TNode.SerializeLines(Lines:TStringsHandle;Name:AnsiString;Prefix:Boolean):Boolean;
var Node:TNode;Line:AnsiString;I:Integer;
begin Result:=False;if Lines.Value<>nil then begin if Document.Writing=True then begin if Name<>''then begin Node:=Ensure(Name);
 if Prefix then for I:=0 to Lines.Value.Count-1 do begin Line:=';'+Lines.Value[I];Node.SerializeString(Line,'*');end
 else for I:=0 to Lines.Value.Count-1 do begin Line:=Lines.Value[I];Node.SerializeString(Line,'*');end;end;end
 else if Name<>''then begin Node:=Find(Name);Result:=Node<>nil;Lines.Value.Clear;
 if Result then if Prefix then for I:=0 to Node.Count-1 do begin Line:=Node.At(I).Text;if(Length(Line)>0)and(Line[1]=';')then Line:=Copy(Line,2,Length(Line)-1);Lines.Value.Add(Line);end
 else for I:=0 to Node.Count-1 do begin Line:=Node.At(I).Text;Lines.Value.Add(Line);end;
 end;end;end;
function TNode.SerializeMultiline(var Value:AnsiString;Name:AnsiString;Prefix:Boolean):Boolean;
var Node:TNode;Line:AnsiString;I:Integer;
begin Result:=False;MultilineBuffer.Text:=Value;if Document.Writing=True then begin if Name=''then Exit;begin Node:=Ensure(Name);
 if Prefix then for I:=0 to MultilineBuffer.Count-1 do begin Line:=';'+MultilineBuffer[I];Node.SerializeString(Line,'*');end
 else for I:=0 to MultilineBuffer.Count-1 do begin Line:=MultilineBuffer[I];Node.SerializeString(Line,'*');end;end;end
 else begin if Name=''then Exit;Node:=Find(Name);Result:=Node<>nil;MultilineBuffer.Clear;
 if Result then if Prefix then for I:=0 to Node.Count-1 do begin Line:=Node.At(I).Text;if(Length(Line)>0)and(Line[1]=';')then Line:=Copy(Line,2,Length(Line)-1);MultilineBuffer.Add(Line);end
 else for I:=0 to Node.Count-1 do begin Line:=Node.At(I).Text;MultilineBuffer.Add(Line);end;
 end;Value:=MultilineBuffer.Text;end;
procedure TDocumentArchive.WriteNode(Node:TNode;Stream:TStream;Indent:AnsiString);
 function CompactKey(N:TNode):AnsiString;
 begin Result:=N.Key;
 if NumericSection(Result)then begin Result:='['+Result+']';if(N.Parent<>nil)and(TNode(N.Parent).Count=1)then Result:=CompactKey(TNode(N.Parent))+Result;end
 else if(N.Parent<>nil)and(TNode(N.Parent).Count=1)then
  if N.Parent.Parent<>nil then Result:=CompactKey(TNode(N.Parent))+'.'+Result else Result:=CompactKey(TNode(N.Parent))+Result;
 end;
 function ExpandedKey(N:TNode):AnsiString;
 begin Result:=N.Key;
 if NumericSection(Result)then begin Result:='['+Result+']';if N.Parent<>nil then
  if N.Parent.Parent<>nil then Result:=ExpandedKey(TNode(N.Parent))+''+Result else Result:=ExpandedKey(TNode(N.Parent))+''+Result;end
 else if N.Parent<>nil then
  if N.Parent.Parent<>nil then Result:=ExpandedKey(TNode(N.Parent))+'.'+Result else Result:=ExpandedKey(TNode(N.Parent))+''+Result;
 end;
var Line:AnsiString;I:Integer;
begin
 if Node.Text<>#0 then begin
 if Encoding<>0 then Line:=Indent+CompactKey(Node)+' = '+Node.Text
 else Line:=Indent+ExpandedKey(Node)+' = '+Node.Text;
 Stream.Write(Line[1],Length(Line));end;
 if Node.Count=0 then Exit;
 if Node.Count=1 then begin WriteNode(Node.At(0),Stream,Indent);Exit;end;
 if Encoding<>0 then begin Line:=Indent+CompactKey(Node)+' : '+'struct.begin';
 if Node.IsReference then begin Line:=Line+' {';
 if(Node.RefUrl<>'')and(Node.RefKey<>'')then Line:=Line+'refurl='+Node.RefUrl+'; '+'refkey='+Node.RefKey
 else if Node.RefUrl<>''then Line:=Line+'refurl='+Node.RefUrl
 else if Node.RefKey<>''then Line:=Line+'refkey='+Node.RefKey;
 Line:=Line+'}';end;
 Stream.Write(Line[1],Length(Line));Line:=Indent+'   ';
 for I:=0 to Node.Count-1 do WriteNode(Node.At(I),Stream,Line);
 Line:=Indent+'struct.end';Stream.Write(Line[1],Length(Line));end
 else for I:=0 to Node.Count-1 do WriteNode(Node.At(I),Stream,Indent);
end;
function TDocumentArchive.WriteText(Stream:TStream):Boolean;
var Node:TNode;I:Integer;Line:AnsiString;J:Integer;
begin Result:=False;if Stream<>nil then begin Writing:=True;
 for I:=0 to Roots.Count-1 do begin Node:=Item(I);Line:='section.begin';if Node.Key<>''then Line:=Node.Key+' : '+Line;
 if Node.IsReference then begin Line:=Line+' {';
 if(Node.RefUrl<>'')and(Node.RefKey<>'')then Line:=Line+'refurl='+Node.RefUrl+'; '+'refkey='+Node.RefKey
 else if Node.RefUrl<>''then Line:=Line+'refurl='+Node.RefUrl
 else if Node.RefKey<>''then Line:=Line+'refkey='+Node.RefKey;
 Line:=Line+'}';end;
 Stream.Write(Line[1],Length(Line));
 for J:=0 to Node.Count-1 do begin Line:=#13#10+'   ';WriteNode(Node.At(J),Stream,Line);end;
 Line:=#13#10+'section.end'+#13#10#13#10;Stream.Write(Line[1],Length(Line));end;Result:=True;end;end;
function TDocumentArchive.SaveTextFile(Name:AnsiString):Boolean;
var Stream:TStream;Directory:AnsiString;
begin Result:=False;Directory:=ExtractDirectory(Name);if(Directory='')or EnsureDirectories(Directory)then begin
 Stream:=OpenStream(Name,$FFFF,0);if Stream<>nil then try Result:=WriteText(Stream);finally Stream.Free;end;end;end;
end.
