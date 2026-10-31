unit C3OSWUtilities;
interface
uses Classes,SysUtils;
type TVector3=packed record X,Y,Z:Single;end;TVector4=packed record X,Y,Z,W:Single;end;
 TByteTable=array[0..255]of Byte;PByteTable=^TByteTable;
function ReadLine(Stream:TStream):AnsiString;
procedure WriteLine(Stream:TStream;const Value:AnsiString);
function TryReal(const Text:AnsiString;var Value:Extended):Boolean;
function ReadReal(const Text:AnsiString;Default:Extended):Extended;
function RealText(Value:Extended):AnsiString;
function SqrtTable:PByteTable;
procedure WriteTextFile(const Name,Text:AnsiString);
function ReadTextFile(const Name:AnsiString):AnsiString;
procedure CharRange(const Text:WideString;var Minimum,Maximum:Integer);
function IsHexChar(Value:AnsiChar):Boolean;
function StripHex(Value:AnsiString):AnsiString;
function IsHex(Value:AnsiString):Boolean;
function HexByteCount(Value:AnsiString):Integer;
function ColorHex(Value:TVector4):AnsiString;
function Color3(Value:AnsiString;Default:TVector3):TVector3;
function Color4(Value:AnsiString;Default:TVector4):TVector4;
function RoundValue(Value:Single):Integer;
function OpenFile(const Name:AnsiString;Mode:Word;Flags:Integer):TStream;
function FilePresent(const Name:AnsiString):Boolean;
function MakeVector3(X,Y,Z:Single):TVector3;
function MakeVector4(X,Y,Z,W:Single):TVector4;
var FixtureMode:Boolean;FixtureCalls:Integer;Table:TByteTable;
const CRLF:array[0..1]of AnsiChar=(#13,#10);
implementation
procedure Model;begin if not FixtureMode then raise Exception.Create('Utility fixtures disabled');Inc(FixtureCalls);end;
procedure Boundary;begin raise Exception.Create('Retained native utility boundary');end;
function RoundValue(Value:Single):Integer;begin Model;Result:=Round(Value);end;
function OpenFile(const Name:AnsiString;Mode:Word;Flags:Integer):TStream;begin Boundary;Result:=nil;end;
function FilePresent(const Name:AnsiString):Boolean;begin Boundary;Result:=False;end;
function MakeVector3(X,Y,Z:Single):TVector3;begin Model;Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function MakeVector4(X,Y,Z,W:Single):TVector4;begin Model;Result.X:=X;Result.Y:=Y;Result.Z:=Z;Result.W:=W;end;
function ReadLine(Stream:TStream):AnsiString;
var Start,Finish:Int64;Current,Other:AnsiChar;
begin
 Start:=Stream.Position;Current:=#0;Stream.Read(Current,1);
 repeat
  Other:=Current;
  if Stream.Read(Current,1)=0 then begin
   Finish:=Stream.Position;SetLength(Result,Finish-Start);Stream.Seek(Start,soBeginning);Stream.Read(Result[1],Length(Result));Stream.Seek(Finish,soBeginning);Exit;
  end;
 until(Current=#13)or(Current=#10);
 Finish:=Stream.Position;SetLength(Result,Finish-Start-1);Stream.Seek(Start,soBeginning);Stream.Read(Result[1],Length(Result));Stream.Seek(Finish,soBeginning);
 Stream.Read(Other,1);if not(((Current=#10)and(Other=#13))or((Current=#13)and(Other=#10)))then Stream.Seek(Int64(-1),soCurrent);
end;
procedure WriteLine(Stream:TStream;const Value:AnsiString);
begin Stream.Write(PChar(Value)^,Length(Value));Stream.Write(CRLF,2);end;
function TryReal(const Text:AnsiString;var Value:Extended):Boolean;
var Number:Extended;N,Point,Exponent,I,J:Integer;C:AnsiChar;
begin
 if Text=''then begin Result:=False;Exit;end;
 Number:=0;N:=Length(Text);while(N>0)and(Text[N]=' ')do Dec(N);Point:=N+1;Exponent:=0;
 for I:=1 to N do begin
  C:=Text[I];
  case Ord(C)of
   32:if Number<>0 then begin Result:=False;Exit;end;
   48..57:Number:=Number*10+Ord(C)-48;
   46,44:if N<Point then Point:=I+1 else begin Result:=False;Exit;end;
   43,45:if I>1 then begin Result:=False;Exit;end;
   69,101:begin
    if N<I+1 then begin Result:=False;Exit;end;
    for J:=I+1 to N do begin
     C:=Text[J];
     case C of
      '+','-':if J<>I+1 then begin Result:=False;Exit;end;
      '0'..'9':Exponent:=Exponent*10+Ord(C)-48;
     else Result:=False;Exit;
     end;
    end;
    if Text[I+1]<>'-'then Exponent:=-Exponent;Dec(Exponent);N:=I;if N<Point then Point:=N;Break;
   end;
  else Result:=False;Exit;
  end;
 end;
 Point:=N-Point+Exponent+1;if Text[1]='-'then Number:=-Number;
 if Point<>0 then Number:=Number*Exp(Ln(10)*(-Point));Value:=Number;Result:=True;
end;
function ReadReal(const Text:AnsiString;Default:Extended):Extended;
begin if not TryReal(Text,Result)then Result:=Default;end;
function RealText(Value:Extended):AnsiString;
var Text:AnsiString;Index:Byte;
begin Text:=FloatToStr(Value);Index:=Pos(',',Text);if Index<>0 then begin Delete(Text,Index,1);Insert('.',Text,Index);end;Result:=Text;end;
function SqrtTable:PByteTable;
var I:Integer;
begin if Table[255]<>255 then for I:=0 to 255 do Table[I]:=RoundValue(Sqrt(I/255)*255);Result:=@Table;end;
procedure WriteTextFile(const Name,Text:AnsiString);
var Stream:TStream;
begin Stream:=OpenFile(Name,$FFFF,0);try Stream.Write(PChar(Text)^,Length(Text));finally Stream.Free;end;end;
function ReadTextFile(const Name:AnsiString):AnsiString;
var Stream:TStream;
begin if FilePresent(Name)then begin Stream:=OpenFile(Name,$40,0);try SetLength(Result,Stream.Size);Stream.Read(Result[1],Stream.Size);finally Stream.Free;end;end else Result:='';end;
procedure CharRange(const Text:WideString;var Minimum,Maximum:Integer);
var I,C:Integer;
begin
 if Length(Text)>0 then begin Minimum:=MaxInt;Maximum:=-MaxInt;for I:=1 to Length(Text)do begin if Ord(Text[I])<Minimum then Minimum:=Ord(Text[I]);if Ord(Text[I])>Maximum then Maximum:=Ord(Text[I]);end;end
 else begin Minimum:=0;Maximum:=0;end;
end;
function IsHexChar(Value:AnsiChar):Boolean;
begin if Value in ['0'..'9','a'..'f','A'..'F']then Result:=True else Result:=False;end;
function StripHex(Value:AnsiString):AnsiString;
begin Model;Result:=Trim(Value);if Length(Result)>0 then if Result[1]in ['#','$']then Result:=Copy(Result,2,Length(Result)-1);end;
function IsHex(Value:AnsiString):Boolean;
var Text:AnsiString;I:Integer;
begin Text:=StripHex(Value);Result:=Length(Text)>0;for I:=1 to Length(Text)do if not IsHexChar(Text[I])then begin Result:=False;Break;end;end;
function HexByteCount(Value:AnsiString):Integer;
var Text:AnsiString;I:Integer;
begin Result:=0;Text:=StripHex(Value);for I:=1 to Length(Text)do if IsHexChar(Text[I])then Inc(Result)else begin Result:=0;Break;end;Result:=Result div 2;end;
function ColorHex(Value:TVector4):AnsiString;
begin Result:=IntToHex(RoundValue(Value.X*255),2)+IntToHex(RoundValue(Value.Y*255),2)+IntToHex(RoundValue(Value.Z*255),2)+IntToHex(RoundValue(Value.W*255),2);end;
function Color3(Value:AnsiString;Default:TVector3):TVector3;
var Text:AnsiString;
begin Text:=StripHex(Value);if HexByteCount(Text)>2 then Result:=MakeVector3(StrToInt('$'+Copy(Text,1,2))/255,StrToInt('$'+Copy(Text,3,2))/255,StrToInt('$'+Copy(Text,5,2))/255)else Result:=Default;end;
function Color4(Value:AnsiString;Default:TVector4):TVector4;
var Text:AnsiString;
begin
 Text:=StripHex(Value);
 if HexByteCount(Text)>3 then Result:=MakeVector4(StrToInt('$'+Copy(Text,1,2))/255,StrToInt('$'+Copy(Text,3,2))/255,StrToInt('$'+Copy(Text,5,2))/255,StrToInt('$'+Copy(Text,7,2))/255)
 else if HexByteCount(Text)>2 then Result:=MakeVector4(StrToInt('$'+Copy(Text,1,2))/255,StrToInt('$'+Copy(Text,3,2))/255,StrToInt('$'+Copy(Text,5,2))/255,Default.W)
 else Result:=Default;
end;
end.
