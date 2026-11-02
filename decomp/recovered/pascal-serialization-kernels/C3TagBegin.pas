unit C3TagBegin;
interface
uses SysUtils;
type TBuffer=class procedure SetPosition(Value:Integer);procedure Write(const Data;Count:Integer);procedure WriteByte(Value:Byte);end;
 TContext=class Gap004:array[0..11]of Byte;Owner:TObject;function Count:Integer;end;
 TProject=class Gap004:array[0..87]of Byte;Editor:TObject;function GUI:TObject;end;
 TObjectClass=class of TObject;
 TRecordManager=class
 Gap004:array[0..107]of Byte;Project:TProject;Gap074:array[0..115]of Byte;GUIKind:Byte;Gap0E9:array[0..7]of Byte;Mode:Byte;Gap0F2:array[0..37]of Byte;Buffer:TBuffer;Context:TContext;Owner:TObject;Kind:Byte;Gap125:array[0..10]of Byte;Enabled:Boolean;Gap131:array[0..10]of Byte;Compact:Integer;
 function BeginCustom(Value:TContext;State:Integer):Boolean;
 procedure WriteTagged(Stream:TBuffer;Value:TObject);procedure WriteGame(Stream:TBuffer;Value:TObject);procedure WritePlayer(Stream:TBuffer;Value:TObject);
 end;
var GameClass,TaggedClass,PlayerClass:TObjectClass;
function NewBuffer:TBuffer;procedure Diagnostic(Code:Integer;const Text:AnsiString);
implementation
procedure Boundary;begin raise Exception.Create('Retained native custom tag service');end;
procedure TBuffer.SetPosition(Value:Integer);begin Boundary;end;
procedure TBuffer.Write(const Data;Count:Integer);begin Boundary;end;
procedure TBuffer.WriteByte(Value:Byte);begin Boundary;end;
function TContext.Count:Integer;begin Boundary;Result:=0;end;
function TProject.GUI:TObject;begin Boundary;Result:=nil;end;
function NewBuffer:TBuffer;begin Boundary;Result:=nil;end;
procedure Diagnostic(Code:Integer;const Text:AnsiString);begin Boundary;end;
procedure TRecordManager.WriteTagged(Stream:TBuffer;Value:TObject);begin Boundary;end;
procedure TRecordManager.WriteGame(Stream:TBuffer;Value:TObject);begin Boundary;end;
procedure TRecordManager.WritePlayer(Stream:TBuffer;Value:TObject);begin Boundary;end;
function TRecordManager.BeginCustom(Value:TContext;State:Integer):Boolean;
var Obj:TObject;TagKind:Byte;Header:record Success:Boolean;First,Last:Byte;end;
begin Header.Success:=False;if Buffer<>nil then Diagnostic(0,'TXRecordManager.BeginCustomPackage in progress')
else if(Value<>nil)and(Value.Owner<>nil)and not(Mode in [0,1])and Enabled and((Mode<>3)or(GUIKind=3))and(State>=0)and(State<=Value.Count-1)then begin
Header.Success:=True;Obj:=Value.Owner;
if Obj is GameClass then TagKind:=2 else if Obj is TaggedClass then TagKind:=1 else if Obj is PlayerClass then TagKind:=3 else if Obj=Project.GUI then TagKind:=4 else if Project.Editor=Value.Owner then TagKind:=5 else TagKind:=0;
if TagKind<>0then begin Buffer:=NewBuffer;Buffer.SetPosition(0);Kind:=TagKind;Context:=Value;Owner:=Value.Owner;Header.First:=0;Buffer.Write(Header.First,1);Buffer.Write(Kind,1);
case Kind of 1:WriteTagged(Buffer,Owner);2:WriteGame(Buffer,Owner);3:WritePlayer(Buffer,Owner);end;
if Compact>0then Buffer.WriteByte(Byte(State))else Buffer.Write(State,4);Header.Last:=0;Buffer.Write(Header.Last,1);Header.Success:=True;
end else begin Owner:=nil;Context:=nil;Kind:=0;end;
end;
Result:=Header.Success;end;
end.
