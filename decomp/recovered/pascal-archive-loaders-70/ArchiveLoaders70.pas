unit ArchiveLoaders70;
interface
uses Classes,SysUtils;
type
 TArchiveView_0058A85C=class
 Reserved004:array[0..63]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0058B820=class
 Reserved004:array[0..43]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0058DE58=class
 Reserved004:array[0..195]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0058ED08=class
 Reserved004:array[0..55]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0059038C=class
 Reserved004:array[0..19]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_00591BD0=class
 Reserved004:array[0..195]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_00592BF8=class
 Reserved004:array[0..3]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_005956C4=class
 Reserved004:array[0..19]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_00596EDC=class
 Reserved004:array[0..7]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0059E068=class
 Reserved004:array[0..235]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_005A1404=class
 Reserved004:array[0..243]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_005DD380=class
 Reserved004:array[0..19]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_005DD5FC=class
 Reserved004:array[0..19]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_005DF6D0=class
 Reserved004:array[0..3]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_00711178=class
 Reserved004:array[0..115]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0075D1D0=class
 Reserved004:array[0..27]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_007E79C8=class
 Reserved004:array[0..7]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_007E9E5C=class
 Reserved004:array[0..19]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
 TArchiveView_0087329C=class
 Reserved004:array[0..27]of Byte;
 FileName:AnsiString;
 procedure Load(Stream:TStream);
 procedure SetFileName(const Value:AnsiString);
 end;
function FileExists(const Name:AnsiString):Boolean;
function OpenFile(const Name:AnsiString;Mode:Word;Compressed:Boolean):TStream;
implementation
procedure Boundary;begin raise Exception.Create('Retained native archive boundary');end;
function FileExists(const Name:AnsiString):Boolean;begin Boundary;Result:=False;end;
function OpenFile(const Name:AnsiString;Mode:Word;Compressed:Boolean):TStream;begin Boundary;Result:=nil;end;
procedure TArchiveView_0058A85C.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0058A85C.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0058B820.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0058B820.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0058DE58.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0058DE58.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0058ED08.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0058ED08.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0059038C.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0059038C.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_00591BD0.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_00591BD0.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_00592BF8.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_00592BF8.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_005956C4.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_005956C4.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_00596EDC.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_00596EDC.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0059E068.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0059E068.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_005A1404.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_005A1404.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_005DD380.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_005DD380.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_005DD5FC.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_005DD5FC.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_005DF6D0.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_005DF6D0.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_00711178.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_00711178.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0075D1D0.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0075D1D0.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_007E79C8.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_007E79C8.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_007E9E5C.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_007E9E5C.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
procedure TArchiveView_0087329C.Load(Stream:TStream);begin Boundary;end;
procedure TArchiveView_0087329C.SetFileName(const Value:AnsiString);
var Stream:TStream;
begin if FileExists(Value)then begin Stream:=OpenFile(Value,$20,False);try Load(Stream);FileName:=Value;finally Stream.Free;end;end;end;
end.
