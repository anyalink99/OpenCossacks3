unit C3OSWValues;
interface
uses SysUtils,Classes,C3OSWProperties;
type
 TComponentCount=record Value:Integer;end;
 TSerialVector3=array[0..2]of Single;
 PVector4=^TVector4;
 PSerialVector3=^TSerialVector3;
 TDocument=class;
 TNode=class;
 PCollectionViewNative=^TCollectionViewNative;
 TCollectionViewNative=record VMT:Pointer;Gap004,Gap008:Integer;Count:Integer;end;
 TNode=class
 Parent:TNode;Document:TDocument;FChildren:PCollectionViewNative;Text,Key:AnsiString;
 property Children:PCollectionViewNative read FChildren write FChildren;
 function ReadSingle(Name:AnsiString;Default:Single):Single;
 procedure SerializeSingle(var Value:Single;Name:AnsiString);

 function Find(const Name:AnsiString):TNode;function Ensure(const Name:AnsiString):TNode;
 function ReadVector4(Name:AnsiString;Default:PVector4;Components:TComponentCount):TVector4;
 function SerializeVector3(Value:PSerialVector3;Name:AnsiString;Components:TComponentCount):Boolean;
 function DecodeWide:WideString;

 procedure SaveBinary(Stream:TStream);
 end;
 TDocument=class
 Roots:PCollectionViewNative;Encoding:Byte;Writing:Boolean;
 function Item(Index:Integer):TNode;
 function Count:Integer;
 end;
 TDocumentHandle=record Value:TDocument;end;
 TStreamHandle=record Value:TStream;end;
function SaveBinary(Document:TDocumentHandle;Stream:TStreamHandle):Boolean;
procedure ResizeWide(var Value:WideString;Length:Integer);
function NumericSection(const Value:AnsiString):Boolean;
type
 TDocumentItemHook=function(Document:TDocument;Index:Integer):TNode;
 TChildSaveHook=procedure(Node:TNode;Stream:TStream);
var FixtureDocumentItem:TDocumentItemHook;FixtureChildSave:TChildSaveHook;
const BinaryMagic:Cardinal=$17161514;
implementation
procedure Boundary;begin raise Exception.Create('Retained native value boundary');end;
procedure Model;begin if not C3OSWProperties.FixtureMode then Boundary;Inc(C3OSWProperties.FixtureCalls);end;
procedure ResizeWide(var Value:WideString;Length:Integer);begin Model;SetLength(Value,Length);end;
function TNode.ReadSingle(Name:AnsiString;Default:Single):Single;begin Model;Result:=C3OSWProperties.TNode(Self).ReadSingle(Name,Default);end;
procedure TNode.SerializeSingle(var Value:Single;Name:AnsiString);begin Model;if Document.Writing then C3OSWProperties.TNode(Self).WriteSingle(Name,Value)else Value:=C3OSWProperties.TNode(Self).ReadSingle(Name,Value);end;
function TDocument.Item(Index:Integer):TNode;begin Model;Result:=FixtureDocumentItem(Self,Index);end;
function TNode.Find(const Name:AnsiString):TNode;begin Model;Result:=TNode(C3OSWProperties.TNode(Self).Find(Name));end;
function TNode.Ensure(const Name:AnsiString):TNode;begin Model;Result:=TNode(C3OSWProperties.TNode(Self).Ensure(Name));end;
procedure TNode.SaveBinary(Stream:TStream);begin Model;FixtureChildSave(Self,Stream);end;
function TDocument.Count:Integer;begin Model;Result:=Roots^.Count;end;


function SaveBinary(Document:TDocumentHandle;Stream:TStreamHandle):Boolean;
var N,I:Integer;
{ Result intentionally unassigned: the original returns incoming EBX bits. }
begin Stream.Value.Write(BinaryMagic,4);N:=Document.Value.Count;Stream.Value.Write(N,4);for I:=0 to Document.Value.Count-1 do TNode(Document.Value.Item(I)).SaveBinary(Stream.Value);end;
function NumericSection(const Value:AnsiString):Boolean;
var N,I:Integer;Ch:Byte;P:PAnsiChar;
begin Result:=False;N:=Length(Value);if N=0 then Exit;I:=0;P:=PAnsiChar(Value);if P^='*'then Result:=True else begin
 while I<N do begin Ch:=Ord(P^);if(Ch>Ord('9'))or(Ch<Ord('0'))then Exit;Inc(P);Inc(I);end;Result:=True;end;end;

function TNode.ReadVector4(Name:AnsiString;Default:PVector4;Components:TComponentCount):TVector4;
var C:Byte absolute Components;
begin if Name<>#0 then Find(Name);Result:=Default^;if Name<>#0 then Self:=Find(Name);if Self<>nil then begin
 if C>0 then Result.V[0]:=ReadSingle('X',0);
 if C>1 then Result.V[1]:=ReadSingle('Y',0);
 if C>2 then Result.V[2]:=ReadSingle('Z',0);
 if C>3 then Result.V[3]:=ReadSingle('W',0);
end;end;
function TNode.SerializeVector3(Value:PSerialVector3;Name:AnsiString;Components:TComponentCount):Boolean;
var S:AnsiString absolute Name;C:Byte absolute Components;R:Boolean absolute Result;
begin R:=False;if not Document.Writing then begin if S<>#0 then Self:=Find(S);end else begin if S<>#0 then Self:=Ensure(S);end;
if Self<>nil then begin
 if C>0 then SerializeSingle(Value^[0],'X');
 if C>1 then SerializeSingle(Value^[1],'Y');
 if C>2 then SerializeSingle(Value^[2],'Z');
R:=True;end;end;

function TNode.DecodeWide:WideString;
var Node:TNode;I,A,B,C,D:Integer;
begin Node:=Self;ResizeWide(Result,Length(Node.Text)div 4);
 for I:=1 to Length(Result)do begin A:=HexDigit(Node.Text[(I-1)*4+1]);B:=HexDigit(Node.Text[(I-1)*4+2]);C:=HexDigit(Node.Text[(I-1)*4+3]);D:=HexDigit(Node.Text[(I-1)*4+4]);
 if(A=255)or(B=255)or(C=255)or(D=255)then begin Result:=Node.Text;Exit;end;
 Result[I]:=WideChar((Word(C)shl 4)or Word(D)or(Word(B)shl 8)or(Word(A)shl 12));
 end;end;
end.
