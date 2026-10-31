unit C3LibraryArchive;
interface
uses Classes,SysUtils,C3ScriptArchive;
type
 TGlobalsArchive=class
 procedure Reset;procedure ReadParser(Node:TParserNode);procedure WriteParser(Node:TParserNode);function Count:Integer;
 procedure WriteCore(Stream:TStream);procedure ReadCore(Stream:TStream);
 procedure Write(Stream:TStream);procedure Read(Stream:TStream);
 end;
 TLibraryObject=class
 Gap004:array[0..$17]of Byte;Globals:TGlobalsArchive;FileName:AnsiString;
 end;
 TGlobalsArray=array[0..$FFFFFF]of TGlobalsArchive;PGlobalsArray=^TGlobalsArray;
 TLibraryList=class
 Gap004:Integer;Data:PGlobalsArray;Count:Integer;
 end;
 TLibraryArchive=class
 Gap004:Integer;Objects:TLibraryList;
 function ObjectAt(Index:Integer):TLibraryObject;function Count:Integer;function IndexOf(const Name:AnsiString):Integer;
 procedure ResetGlobals;procedure ReadParser(Parser:TParserNode);procedure WriteParser(Parser:TParserNode);
 procedure Load(Stream:TStream;Binary:Boolean);procedure Save(Stream:TStream;const Binary:Boolean);
 end;
var LibraryDocumentClass:TDocumentClass;
implementation
procedure Boundary;begin raise Exception.Create('Retained native script library boundary');end;
procedure TGlobalsArchive.Reset;begin Boundary;end;
procedure TGlobalsArchive.ReadParser(Node:TParserNode);begin Boundary;end;
procedure TGlobalsArchive.WriteParser(Node:TParserNode);begin Boundary;end;
function TGlobalsArchive.Count:Integer;begin Boundary;Result:=0;end;
procedure TGlobalsArchive.WriteCore(Stream:TStream);begin Boundary;end;
procedure TGlobalsArchive.ReadCore(Stream:TStream);begin Boundary;end;
procedure TGlobalsArchive.Write(Stream:TStream);begin WriteCore(Stream);end;
procedure TGlobalsArchive.Read(Stream:TStream);begin ReadCore(Stream);end;
function TLibraryArchive.ObjectAt(Index:Integer):TLibraryObject;begin Boundary;Result:=nil;end;
function TLibraryArchive.Count:Integer;begin Boundary;Result:=0;end;
function TLibraryArchive.IndexOf(const Name:AnsiString):Integer;begin Boundary;Result:=0;end;
procedure TLibraryArchive.ResetGlobals;
var I:Integer;
begin for I:=0 to Objects.Count-1 do Objects.Data^[I].Reset;end;
procedure TLibraryArchive.ReadParser(Parser:TParserNode);
var Name:AnsiString;I,Id,Index:Integer;Node,Info:TParserNode;
begin ResetGlobals;for I:=0 to Parser.Count-1 do begin
 Node:=Parser.Section(I);Name:=Node.GetString('fn','');Id:=Node.GetInteger('id',0);Index:=IndexOf(Name);if Index=-1 then Index:=Id;
 if ObjectAt(Index)<>nil then begin Info:=Node.Child('info');if Info<>nil then Objects.Data^[Index].ReadParser(Info);end;
 end;end;
procedure TLibraryArchive.WriteParser(Parser:TParserNode);
var I:Integer;Obj:TLibraryObject;Node:TParserNode;
begin for I:=0 to Count-1 do begin Obj:=ObjectAt(I);Node:=Parser.Add('*');Node.PutString('fn',Obj.FileName);Node.PutInteger('id',I);
 if(Obj.Globals<>nil)and(Obj.Globals.Count>0)then Obj.Globals.WriteParser(Node.Add('info'));end;end;
procedure TLibraryArchive.Load(Stream:TStream;Binary:Boolean);
var Doc:TParserDocument;
begin Doc:=LibraryDocumentClass.Create;if Binary then Doc.ReadBinary(Stream)else Doc.ReadText(Stream);
 if Doc.Count>0 then ReadParser(Doc.Item(0))else ResetGlobals;Doc.Free;end;
procedure TLibraryArchive.Save(Stream:TStream;const Binary:Boolean);begin Boundary;end;
end.
