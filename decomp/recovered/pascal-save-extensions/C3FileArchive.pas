unit C3FileArchive;
interface
uses Classes,SysUtils,C3ScriptArchive;
type
 TExistsCallback=function(const Name:AnsiString):Boolean;
 TFileArchive=class
 function Exists(const Name:AnsiString):Boolean;
 end;
 TLensArchive=class
 Gap004:array[0..$EF]of Byte;FileName:AnsiString;
 procedure Load(Stream:TStream);procedure SetFileName(const Value:AnsiString);
 end;
var ExistsCallback:TExistsCallback;FileArchive:TFileArchive;
function FileExists(const Name:AnsiString):Boolean;
function DiskExists(const Name:AnsiString):Boolean;
function OpenFile(const Name:AnsiString;Mode:Word;Compressed:Boolean):TStream;
implementation
procedure Boundary;begin raise Exception.Create('Retained native file boundary');end;
function TFileArchive.Exists(const Name:AnsiString):Boolean;begin Boundary;Result:=False;end;
function DiskExists(const Name:AnsiString):Boolean;begin Boundary;Result:=False;end;
function OpenFile(const Name:AnsiString;Mode:Word;Compressed:Boolean):TStream;begin Boundary;Result:=nil;end;
procedure TLensArchive.Load(Stream:TStream);begin Boundary;end;
function FileExists(const Name:AnsiString):Boolean;
begin Result:=False;if Name<>''then begin
 if Assigned(ExistsCallback)then Result:=ExistsCallback(Name);
 if not Result then begin if FileArchive<>nil then Result:=FileArchive.Exists(Name);if not Result then Result:=DiskExists(Name);end;
 if not Result then LogText('FileStreamExists: '+Name);
 end;end;
procedure TLensArchive.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
end.
