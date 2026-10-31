unit C3OSWProperties;
interface
uses Classes,SysUtils;
type
 TDocumentView=class Gap004:Pointer;Encoding:Byte;Writing:Boolean;procedure Remove(Node:TObject);end;
 TNode=class;
 TVector4=record case Integer of 0:(X,Y,Z,W:Single);1:(V:array[0..3]of Single);end;TColor4=array[0..3]of Single;TVector3=record case Integer of 0:(X,Y,Z:Single);1:(V:array[0..2]of Single);end;TVector2=record X,Y:Single;end;
 TStringCodec=class
 class function TryRead(const Text:AnsiString;out Value:AnsiString):Boolean;
 end;
 TStringCodecClass=class of TStringCodec;
 TIntegerCodec=class
 class function TryRead(const Text:AnsiString;out Value:Integer):Boolean;
 class procedure Write(Value:PInteger;out Text:AnsiString);
 end;
 TIntegerCodecClass=class of TIntegerCodec;
 TBooleanCodec=class
 class function TryRead(const Text:AnsiString;out Value:Boolean):Boolean;
 class procedure Write(Value:PBoolean;out Text:AnsiString);
 end;
 TBooleanCodecClass=class of TBooleanCodec;
 TByteCodec=class
 class function TryRead(const Text:AnsiString;out Value:Byte):Boolean;
 class procedure Write(Value:PByte;out Text:AnsiString);
 end;
 TByteCodecClass=class of TByteCodec;
 TWordCodec=class
 class function TryRead(const Text:AnsiString;out Value:Word):Boolean;
 class procedure Write(Value:PWord;out Text:AnsiString);
 end;
 TWordCodecClass=class of TWordCodec;
 TSingleCodec=class
 class function TryRead(const Text:AnsiString;out Value:Single):Boolean;
 class procedure Write(Value:PSingle;out Text:AnsiString);
 end;
 TSingleCodecClass=class of TSingleCodec;
 TDoubleCodec=class
 class function TryRead(const Text:AnsiString;out Value:Double):Boolean;
 class procedure Write(Value:PDouble;out Text:AnsiString);
 end;
 TDoubleCodecClass=class of TDoubleCodec;
 TNode=class
 Parent:TNode;Document:TDocumentView;Children:Pointer;Text,Key:AnsiString;
 function Find(const Name:AnsiString):TNode;function Ensure(const Name:AnsiString):TNode;
 function Count:Integer;function At(Index:Integer):TNode;
 procedure SerializeSingle(var Value:Single;Name:AnsiString);
 function WideValue:WideString;procedure SetWideValue(const Value:WideString);
 procedure SetIntegerValue(Value:Integer);procedure SetSingleValue(Value:Single);
 procedure SetBooleanValue(Value:Boolean);function SingleValue:Single;
 procedure Detach;
 function BooleanValue:Boolean;
 procedure RemoveChild(Node:TNode);

 function IntegerValue:Integer;
 function ReadVector2(Name:AnsiString;const Default:TVector2):TVector2;

 procedure ClearChildren;
 function ReadLines(Name:AnsiString;Lines:TStrings;StripPrefix:Boolean):Boolean;
 function ReadMultiline(Name:AnsiString;const Default:AnsiString;StripPrefix:Boolean):AnsiString;
 procedure WriteLines(Name:AnsiString;Lines:TStrings;Prefix:Boolean);
 procedure WriteMultiline(Name,Value:AnsiString;Prefix:Boolean);
 procedure WriteDefaultInteger(Name:AnsiString;Value,Default:Integer);
 procedure WriteDefaultString(Name,Value:AnsiString;const Default:AnsiString);
 procedure WriteDefaultSingle(Name:AnsiString;Value,Default:Single);
 procedure WriteDefaultBoolean(Name:AnsiString;Value,Default:Boolean);

 function ReadBoolean(Name:AnsiString;Default:Boolean):Boolean;
 function ReadByte(Name:AnsiString;Default:Byte):Byte;
 function ReadDouble(Name:AnsiString;Default:Double):Double;
 function ReadInteger(Name:AnsiString;Default:Integer):Integer;
 function ReadSingle(Name:AnsiString;Default:Single):Single;
 function ReadWord(Name:AnsiString;Default:Word):Word;
 procedure WriteBoolean(Name:AnsiString;Value:Boolean);
 procedure WriteDouble(Name:AnsiString;Value:Double);
 procedure WriteInteger(Name:AnsiString;Value:Integer);
 procedure WriteSingle(Name:AnsiString;Value:Single);
 function ReadString(Name:AnsiString;const Default:AnsiString):AnsiString;
 procedure WriteString(Name,Value:AnsiString);
 function ReadWide(Name:AnsiString;const Default:WideString):WideString;
 procedure WriteWide(Name:AnsiString;Value:WideString);
 function ReadColor4(Name:AnsiString;const Default:TColor4;Components:Byte):TColor4;
 function ReadVector3(Name:AnsiString;const Default:TVector3;Components:Byte):TVector3;
 procedure WriteVector4(Name:AnsiString;Value:TVector4;Components:Byte);
 procedure WriteColor4(Name:AnsiString;Value:TColor4;Components:Byte);
 procedure WriteVector3(Name:AnsiString;Value:TVector3;Components:Byte);
 function SerializeVector4(var Value:TVector4;Name:AnsiString;Components:Byte):Boolean;
 function SerializeColor4(var Value:TColor4;Name:AnsiString;Components:Byte):Boolean;
 end;
function HexDigit(Value:AnsiChar):Byte;
function HexWord(Value,Digits:Integer):AnsiString;
function ParseReal(const Text:AnsiString;Default:Extended):Extended;
{ Borrowed native prefixes. Fixture callbacks are disabled in production. }
type
 TLookupHook=function(Node:TNode;const Name:AnsiString):TNode;
 TCountHook=function(Node:TNode):Integer;
 TAtHook=function(Node:TNode;Index:Integer):TNode;
 TClearHook=procedure(Node:TNode);
 TRemoveHook=procedure(Node:TNode;Child:TNode);
 TDocumentRemoveHook=procedure(Document:TDocumentView;Node:TNode);
var FixtureMode:Boolean=False;FixtureCalls:Integer=0;
 FixtureFind,FixtureEnsure:TLookupHook;FixtureCount:TCountHook;
 FixtureAt:TAtHook;FixtureClear:TClearHook;FixtureRemove:TRemoveHook;
 FixtureDocumentRemove:TDocumentRemoveHook;
var MultilineBuffer:TStrings;StringCodec:TStringCodecClass;
 IntegerCodec:TIntegerCodecClass;
 BooleanCodec:TBooleanCodecClass;
 ByteCodec:TByteCodecClass;
 WordCodec:TWordCodecClass;
 SingleCodec:TSingleCodecClass;
 DoubleCodec:TDoubleCodecClass;
implementation
procedure Boundary;begin raise Exception.Create('Retained native OSW storage or codec boundary');end;
procedure Model;begin if not FixtureMode then Boundary;Inc(FixtureCalls);end;
class function TStringCodec.TryRead(const Text:AnsiString;out Value:AnsiString):Boolean;begin Model;Value:=Text;Result:=Text<>'!bad';end;
class function TIntegerCodec.TryRead(const Text:AnsiString;out Value:Integer):Boolean;begin Model;Result:=TryStrToInt(Text,Value);end;
class procedure TIntegerCodec.Write(Value:PInteger;out Text:AnsiString);begin Model;Text:=IntToStr(Value^);end;
class function TBooleanCodec.TryRead(const Text:AnsiString;out Value:Boolean):Boolean;begin Model;Result:=(Text='true')or(Text='false');if Result then Value:=Text='true';end;
class procedure TBooleanCodec.Write(Value:PBoolean;out Text:AnsiString);begin Model;if Value^then Text:='true'else Text:='false';end;
class function TByteCodec.TryRead(const Text:AnsiString;out Value:Byte):Boolean;var N:Integer;begin Model;Result:=TryStrToInt(Text,N)and(N>=0)and(N<=255);if Result then Value:=N;end;
class procedure TByteCodec.Write(Value:PByte;out Text:AnsiString);begin Model;Text:=IntToStr(Value^);end;
class function TWordCodec.TryRead(const Text:AnsiString;out Value:Word):Boolean;var N:Integer;begin Model;Result:=TryStrToInt(Text,N)and(N>=0)and(N<=65535);if Result then Value:=N;end;
class procedure TWordCodec.Write(Value:PWord;out Text:AnsiString);begin Model;Text:=IntToStr(Value^);end;
class function TSingleCodec.TryRead(const Text:AnsiString;out Value:Single):Boolean;begin Model;try Value:=StrToFloat(Text);Result:=True;except Result:=False;end;end;
class procedure TSingleCodec.Write(Value:PSingle;out Text:AnsiString);begin Model;Text:=FloatToStr(Value^);end;
class function TDoubleCodec.TryRead(const Text:AnsiString;out Value:Double):Boolean;begin Model;try Value:=StrToFloat(Text);Result:=True;except Result:=False;end;end;
class procedure TDoubleCodec.Write(Value:PDouble;out Text:AnsiString);begin Model;Text:=FloatToStr(Value^);end;
procedure TDocumentView.Remove(Node:TObject);begin Model;FixtureDocumentRemove(Self,TNode(Node));end;
procedure TNode.RemoveChild(Node:TNode);begin Model;FixtureRemove(Self,Node);end;
function TNode.BooleanValue:Boolean;begin Model;Result:=Text='true';end;
function ParseReal(const Text:AnsiString;Default:Extended):Extended;begin Model;try Result:=StrToFloat(Text);except Result:=Default;end;end;

procedure TNode.SetBooleanValue(Value:Boolean);
begin if Value then Text:='true'else Text:='false';end;
function TNode.SingleValue:Single;begin Result:=ParseReal(Text,-1);end;
procedure TNode.Detach;
begin if Parent<>nil then Parent.RemoveChild(Self)else if Document<>nil then Document.Remove(Self);Parent:=nil;Document:=nil;end;


function TNode.IntegerValue:Integer;begin Result:=StrToIntDef(Text,-1);end;


function TNode.ReadVector2(Name:AnsiString;const Default:TVector2):TVector2;
var Node:TNode;
begin Node:=Self;if Name<>#0 then Node.Find(Name);Result:=Default;if Name<>#0 then Node:=Node.Find(Name);
 if Node<>nil then begin Result.X:=Node.ReadSingle('X',0);Result.Y:=Node.ReadSingle('Y',0);end;end;

function TNode.Find(const Name:AnsiString):TNode;begin Model;Result:=FixtureFind(Self,Name);end;
function TNode.Ensure(const Name:AnsiString):TNode;begin Model;Result:=FixtureEnsure(Self,Name);end;
function TNode.Count:Integer;begin Model;Result:=FixtureCount(Self);end;

function TNode.At(Index:Integer):TNode;begin Model;Result:=FixtureAt(Self,Index);end;
procedure TNode.SerializeSingle(var Value:Single;Name:AnsiString);begin Model;if Document.Writing then WriteSingle(Name,Value)else Value:=ReadSingle(Name,Value);end;
function HexDigit(Value:AnsiChar):Byte;
begin case Value of '0'..'9':Result:=Ord(Value)-Ord('0');'A'..'F':Result:=Ord(Value)-(Ord('A')-10);'a'..'f':Result:=Ord(Value)-(Ord('a')-10);else Result:=255;end;end;
function HexWord(Value,Digits:Integer):AnsiString;begin Model;Result:=IntToHex(Value,Digits);end;
function TNode.WideValue:WideString;
var I,J,V,H:Integer;
begin Model;SetLength(Result,Length(Text)div 4);for I:=1 to Length(Result)do begin V:=0;
 for J:=1 to 4 do begin H:=HexDigit(Text[(I-1)*4+J]);if H=255 then begin Result:=Text;Exit;end;V:=V*16+H;end;Result[I]:=WideChar(V);end;end;

procedure TNode.SetWideValue(const Value:WideString);
var I:Integer;
begin Text:='';for I:=1 to Length(Value)do Text:=Text+HexWord(Ord(Value[I]),4);end;
procedure TNode.SetIntegerValue(Value:Integer);begin Text:=IntToStr(Value);end;
procedure TNode.SetSingleValue(Value:Single);begin Text:=FloatToStr(Value);end;

function TNode.ReadBoolean(Name:AnsiString;Default:Boolean):Boolean;
var Node:TNode;
begin Node:=Self;if Name<>#0 then Node:=Node.Find(Name);if(Node=nil)or not BooleanCodec.TryRead(Node.Text,Result)then Result:=Default;end;
function TNode.ReadByte(Name:AnsiString;Default:Byte):Byte;
var Node:TNode;
begin Node:=Self;if Name<>#0 then Node:=Node.Find(Name);if(Node=nil)or not ByteCodec.TryRead(Node.Text,Result)then Result:=Default;end;
function TNode.ReadDouble(Name:AnsiString;Default:Double):Double;
begin if Name<>#0 then Self:=Find(Name);if(Self=nil)or not DoubleCodec.TryRead(Text,Result)then Result:=Default;end;
function TNode.ReadInteger(Name:AnsiString;Default:Integer):Integer;
begin if Name<>#0 then Self:=Find(Name);if(Self=nil)or not IntegerCodec.TryRead(Text,Result)then Result:=Default;end;
function TNode.ReadSingle(Name:AnsiString;Default:Single):Single;
begin if Name<>#0 then Self:=Find(Name);if(Self=nil)or not SingleCodec.TryRead(Text,Result)then Result:=Default;end;
function TNode.ReadWord(Name:AnsiString;Default:Word):Word;
begin if Name<>#0 then Self:=Find(Name);if(Self=nil)or not WordCodec.TryRead(Text,Result)then Result:=Default;end;
procedure TNode.WriteBoolean(Name:AnsiString;Value:Boolean);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then BooleanCodec.Write(@Value,Text);end;
procedure TNode.WriteDouble(Name:AnsiString;Value:Double);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then DoubleCodec.Write(@Value,Text);end;
procedure TNode.WriteInteger(Name:AnsiString;Value:Integer);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then IntegerCodec.Write(@Value,Text);end;
procedure TNode.WriteSingle(Name:AnsiString;Value:Single);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then SingleCodec.Write(@Value,Text);end;
function TNode.ReadString(Name:AnsiString;const Default:AnsiString):AnsiString;
begin if Name<>#0 then Self:=Find(Name);if(Self=nil)or not StringCodec.TryRead(Text,Result)then Result:=Default;end;
procedure TNode.WriteString(Name,Value:AnsiString);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then Text:=Value;end;
function TNode.ReadWide(Name:AnsiString;const Default:WideString):WideString;
begin if Name<>#0 then Self:=Find(Name);if Self<>nil then Result:=WideValue else Result:=Default;end;
procedure TNode.WriteWide(Name:AnsiString;Value:WideString);
var Node:TNode;
begin if Name=#0 then Node:=Self else Node:=Ensure(Name);if Node<>nil then Node.SetWideValue(Value);end;

procedure TNode.WriteVector4(Name:AnsiString;Value:TVector4;Components:Byte);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then begin
 if Components>0 then WriteSingle('X',Value.V[0]);
 if Components>1 then WriteSingle('Y',Value.V[1]);
 if Components>2 then WriteSingle('Z',Value.V[2]);
 if Components>3 then WriteSingle('W',Value.V[3]);
end;end;
function TNode.SerializeVector4(var Value:TVector4;Name:AnsiString;Components:Byte):Boolean;
begin Result:=False;if not Document.Writing then begin if Name<>#0 then Self:=Find(Name);end else begin if Name<>#0 then Self:=Ensure(Name);end;
if Self<>nil then begin
 if Components>0 then SerializeSingle(Value.V[0],'X');
 if Components>1 then SerializeSingle(Value.V[1],'Y');
 if Components>2 then SerializeSingle(Value.V[2],'Z');
 if Components>3 then SerializeSingle(Value.V[3],'W');
Result:=True;end;end;
function TNode.ReadColor4(Name:AnsiString;const Default:TColor4;Components:Byte):TColor4;
begin Result:=Default;if Name<>#0 then Self:=Find(Name);if Self<>nil then begin
 if Components>0 then Result[0]:=ReadSingle('Red',0);
 if Components>1 then Result[1]:=ReadSingle('Green',0);
 if Components>2 then Result[2]:=ReadSingle('Blue',0);
 if Components>3 then Result[3]:=ReadSingle('Alpha',0);
end;end;
procedure TNode.WriteColor4(Name:AnsiString;Value:TColor4;Components:Byte);
begin if Name<>#0 then Self:=Ensure(Name);if Self<>nil then begin
 if Components>0 then WriteSingle('Red',Value[0]);
 if Components>1 then WriteSingle('Green',Value[1]);
 if Components>2 then WriteSingle('Blue',Value[2]);
 if Components>3 then WriteSingle('Alpha',Value[3]);
end;end;
function TNode.SerializeColor4(var Value:TColor4;Name:AnsiString;Components:Byte):Boolean;
begin Result:=False;if not Document.Writing then begin if Name<>#0 then Self:=Find(Name);end else begin if Name<>#0 then Self:=Ensure(Name);end;
if Self<>nil then begin
 if Components>0 then SerializeSingle(Value[0],'Red');
 if Components>1 then SerializeSingle(Value[1],'Green');
 if Components>2 then SerializeSingle(Value[2],'Blue');
 if Components>3 then SerializeSingle(Value[3],'Alpha');
Result:=True;end;end;
function TNode.ReadVector3(Name:AnsiString;const Default:TVector3;Components:Byte):TVector3;
var Node:TNode;
begin Node:=Self;if Name<>#0 then Node.Find(Name);Result:=Default;if Name<>#0 then Node:=Node.Find(Name);if Node<>nil then begin
 if Components>0 then Result.V[0]:=Node.ReadSingle('X',0);
 if Components>1 then Result.V[1]:=Node.ReadSingle('Y',0);
 if Components>2 then Result.V[2]:=Node.ReadSingle('Z',0);
end;end;
procedure TNode.WriteVector3(Name:AnsiString;Value:TVector3;Components:Byte);
var Node:TNode;
begin Node:=Self;if Name<>#0 then Node:=Node.Ensure(Name);if Node<>nil then begin
 if Components>0 then Node.WriteSingle('X',Value.V[0]);
 if Components>1 then Node.WriteSingle('Y',Value.V[1]);
 if Components>2 then Node.WriteSingle('Z',Value.V[2]);
end;end;

procedure TNode.ClearChildren;begin Model;FixtureClear(Self);end;
function TNode.ReadLines(Name:AnsiString;Lines:TStrings;StripPrefix:Boolean):Boolean;
var Value:AnsiString;I:Integer;
begin Result:=False;if(Lines=nil)or(Name='')then Exit;Self:=Find(Name);Lines.Clear;if Self=nil then Exit;
 if StripPrefix then for I:=0 to Count-1 do begin Value:=At(I).Text;if(Length(Value)>0)and(Value[1]=';')then Value:=Copy(Value,2,Length(Value)-1);Lines.Add(Value);end
 else for I:=0 to Count-1 do begin Value:=At(I).Text;Lines.Add(Value);end;
 Result:=True;
end;

function TNode.ReadMultiline(Name:AnsiString;const Default:AnsiString;StripPrefix:Boolean):AnsiString;
begin if ReadLines(Name,MultilineBuffer,StripPrefix)then Result:=MultilineBuffer.Text else Result:=Default;end;
procedure TNode.WriteLines(Name:AnsiString;Lines:TStrings;Prefix:Boolean);
var Node:TNode;Value:AnsiString;I:Integer;
begin if(Lines<>nil)and(Name<>'')then begin if Name=#0 then Node:=Self else Node:=Ensure(Name);Node.ClearChildren;
 if Prefix then for I:=0 to Lines.Count-1 do begin Value:=';'+Lines[I];Node.WriteString('*',Value);end
 else for I:=0 to Lines.Count-1 do begin Value:=Lines[I];Node.WriteString('*',Value);end;
 end;end;

procedure TNode.WriteMultiline(Name,Value:AnsiString;Prefix:Boolean);
begin MultilineBuffer.Text:=Value;WriteLines(Name,MultilineBuffer,Prefix);end;
procedure TNode.WriteDefaultInteger(Name:AnsiString;Value,Default:Integer);
var Node:TNode;
begin if(Value<>Default)or(Name=#0)then WriteInteger(Name,Value)else begin Node:=Find(Name);if Node<>nil then Node.Destroy;end;end;

procedure TNode.WriteDefaultString(Name,Value:AnsiString;const Default:AnsiString);
var Node:TNode;
begin if(Value<>Default)or(Name=#0)then WriteString(Name,Value)else begin Node:=Find(Name);if Node<>nil then Node.Destroy;end;end;

procedure TNode.WriteDefaultSingle(Name:AnsiString;Value,Default:Single);
var Node:TNode;
begin if(Value<>Default)or(Name=#0)then WriteSingle(Name,Value)else begin Node:=Find(Name);if Node<>nil then Node.Destroy;end;end;

procedure TNode.WriteDefaultBoolean(Name:AnsiString;Value,Default:Boolean);
var Node:TNode;
begin if(Value<>Default)or(Name=#0)then WriteBoolean(Name,Value)else begin Node:=Find(Name);if Node<>nil then Node.Destroy;end;end;

function NumericSection(const Value:AnsiString):Boolean;
var I,N:Integer;P:PByte;Ch:Byte;
begin Result:=False;N:=Length(Value);if N<>0 then begin I:=0;P:=PByte(PChar(Value));if P^=Ord('*')then Result:=True else begin
 if I<N then repeat Ch:=P^;if Ch>Ord('9')then Exit;if Ch<Ord('0')then Exit;Inc(P);Inc(I);until I>=N;Result:=True;end;end;end;
end.
