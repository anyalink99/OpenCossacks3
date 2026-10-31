program OSWChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3OSWProperties;
type
 TOwnedNode=class(TNode)
  Items:TList;
  constructor CreateOwned(AParent:TOwnedNode;ADocument:TDocumentView;const AKey:AnsiString);
  destructor Destroy;override;
 end;
var Checks,Destroyed,FindCalls,DocumentRemoves:Integer;
 Doc:TDocumentView;Root:TOwnedNode;
procedure Check(Value:Boolean;const Name:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create('Check '+IntToStr(Checks)+': '+Name);end;
constructor TOwnedNode.CreateOwned(AParent:TOwnedNode;ADocument:TDocumentView;const AKey:AnsiString);
begin inherited Create;Parent:=AParent;Document:=ADocument;Key:=AKey;Items:=TList.Create;Children:=Items;if Parent<>nil then AParent.Items.Add(Self);end;
destructor TOwnedNode.Destroy;
begin Inc(Destroyed);if Parent<>nil then TOwnedNode(Parent).Items.Remove(Self);
 while Items.Count>0 do TObject(Items[Items.Count-1]).Free;Items.Free;inherited Destroy;end;
function Lookup(Node:TNode;const Name:AnsiString):TNode;
var I:Integer;
begin Inc(FindCalls);Result:=nil;for I:=0 to TOwnedNode(Node).Items.Count-1 do if TNode(TOwnedNode(Node).Items[I]).Key=Name then begin Result:=TNode(TOwnedNode(Node).Items[I]);Exit;end;end;
function Ensure(Node:TNode;const Name:AnsiString):TNode;
begin if Name='!nil' then begin Result:=nil;Exit;end;
 if Name<>'*' then Result:=Lookup(Node,Name)else Result:=nil;
 if Result=nil then Result:=TOwnedNode.CreateOwned(TOwnedNode(Node),Node.Document,Name);end;
function Count(Node:TNode):Integer;begin Result:=TOwnedNode(Node).Items.Count;end;
function At(Node:TNode;Index:Integer):TNode;begin Result:=TNode(TOwnedNode(Node).Items[Index]);end;
procedure Clear(Node:TNode);begin while Count(Node)>0 do At(Node,Count(Node)-1).Free;end;
procedure Remove(Node:TNode;Child:TNode);begin TOwnedNode(Node).Items.Remove(Child);end;
procedure DocumentRemove(Document:TDocumentView;Node:TNode);begin Check(Document=Doc,'document detach binding');Inc(DocumentRemoves);end;
function KeepInteger(Value,Default:Integer):Boolean;begin Result:=Value<>Default;end;
procedure Scalars;
var I,J,F:Integer;N:TNode;S:AnsiString;W:WideString;B:Boolean;
begin
 Check(Integer(@Root.Parent)-Integer(Root)=4,'parent offset');Check(Integer(@Root.Document)-Integer(Root)=8,'document offset');
 Check(Integer(@Root.Children)-Integer(Root)=12,'children offset');Check(Integer(@Root.Text)-Integer(Root)=16,'text offset');Check(Integer(@Root.Key)-Integer(Root)=20,'key offset');
 Check(SizeOf(TVector4)=16,'vector4 size');Check(SizeOf(TColor4)=16,'color4 size');Check(SizeOf(TVector3)=12,'vector3 size');Check(SizeOf(TVector2)=8,'vector2 size');
 for I:=0 to 255 do begin
  Root.WriteInteger('integer',I-128);Check(Root.ReadInteger('integer',-999)=I-128,'integer roundtrip');
  N:=Ensure(Root,'byte');N.Text:=IntToStr(I);Check(Root.ReadByte('byte',9)=I,'byte widths');
  Root.WriteInteger('word',I*257);Check(Root.ReadWord('word',7)=I*257,'word widths');
  Root.WriteBoolean('bool',Odd(I));Check(Root.ReadBoolean('bool',False)=Odd(I),'boolean roundtrip');
  Root.SetBooleanValue(Odd(I));if Odd(I)then Check(Root.Text='true','literal true')else Check(Root.Text='false','literal false');
  J:=HexDigit(AnsiChar(I));if I in [48..57]then F:=I-48 else if I in [65..70]then F:=I-55 else if I in [97..102]then F:=I-87 else F:=255;
  Check(J=F,'all hex input bytes');
 end;
 N:=Ensure(Root,'bad');N.Text:='!bad';Check(Root.ReadByte('bad',251)=251,'bad byte');Check(Root.ReadWord('bad',65530)=65530,'bad word');
 Check(Root.ReadBoolean('bad',True),'bad bool');Check(Root.ReadInteger('bad',-918)=-918,'bad integer');Check(Root.ReadSingle('bad',-2.5)=-2.5,'bad single');Check(Root.ReadDouble('bad',9.25)=9.25,'bad double');Check(Root.ReadString('bad','fallback')='fallback','bad string');
 Check(Root.ReadInteger('missing',44)=44,'missing int');Check(Root.ReadWord('missing',65535)=65535,'missing word');Check(Root.ReadByte('missing',255)=255,'missing byte');Check(Root.ReadBoolean('missing',True),'missing bool');Check(Root.ReadSingle('missing',11.5)=11.5,'missing single');Check(Root.ReadDouble('missing',12.75)=12.75,'missing double');
 Root.Text:='91';F:=FindCalls;Check(Root.ReadInteger(#0,0)=91,'nul sentinel self');Check(FindCalls=F,'nul skips lookup');
 Ensure(Root,'').Text:='77';Check(Root.ReadInteger('',0)=77,'empty name uses lookup');Check(FindCalls>F,'empty lookup observed');
 Root.WriteInteger(#0,34);Check(Root.Text='34','write self');Root.WriteBoolean(#0,True);Check(Root.Text='true','bool self');
 Root.WriteInteger('!nil',3);Root.WriteBoolean('!nil',True);Root.WriteString('!nil','x');Root.WriteWide('!nil','x');Root.WriteSingle('!nil',3);Root.WriteDouble('!nil',3);Check(Lookup(Root,'!nil')=nil,'nil ensure guards');
 for I:=-32 to 32 do begin Root.WriteSingle('s',I/4);Root.WriteDouble('d',I/8);Check(Root.ReadSingle('s',999)=I/4,'single values');Check(Root.ReadDouble('d',999)=I/8,'double values');Root.SetIntegerValue(I);Check(Root.IntegerValue=I,'integer direct');Root.SetSingleValue(I/4);Check(Root.SingleValue=I/4,'single direct');end;
 Root.Text:='invalid';Check(Root.IntegerValue=-1,'integer invalid direct');Check(Root.SingleValue=-1,'single invalid direct');
 S:='A'+#0+'B';Root.WriteString('text',S);Check(Root.ReadString('text','')=S,'embedded nul ansi');Check(Root.ReadString('missing','D')='D','missing string');
 W:=WideChar($0416)+WideString(WideChar(0))+WideChar($D83D)+WideChar($DE00);Root.WriteWide('wide',W);N:=Lookup(Root,'wide');Check(N.Text='04160000D83DDE00','wide code units hex');Check(Root.ReadWide('wide','')=W,'wide model decode');Check(Root.ReadWide('missing','D')='D','missing wide');
 N.Text:='0041abc';Check(Root.ReadWide('wide','')='A','wide incomplete group model');N.Text:='zzzz';Check(Root.ReadWide('wide','')='zzzz','wide fallback model');Root.SetWideValue('');Check(Root.Text='','wide empty');
 for I:=-3 to 3 do begin Root.WriteDefaultInteger('optional',I,0);B:=KeepInteger(I,0);Check((Lookup(Root,'optional')<>nil)=B,'integer omission policy');if B then Check(Root.ReadInteger('optional',-99)=I,'integer optional');end;
 Root.WriteDefaultInteger(#0,0,0);Check(Root.Text='0','integer self never omitted');
 Root.WriteDefaultString('optional','value','default');Check(Lookup(Root,'optional')<>nil,'string stored');Root.WriteDefaultString('optional','default','default');Check(Lookup(Root,'optional')=nil,'string removed');Root.WriteDefaultString(#0,'same','same');Check(Root.Text='same','string self stored');
 Root.WriteDefaultBoolean('optional',True,False);Check(Lookup(Root,'optional')<>nil,'bool stored');Root.WriteDefaultBoolean('optional',False,False);Check(Lookup(Root,'optional')=nil,'bool removed');Root.WriteDefaultBoolean(#0,False,False);Check(Root.Text='false','bool self stored');
 Root.WriteDefaultSingle('optional',1.25,0);Check(Lookup(Root,'optional')<>nil,'single stored');Root.WriteDefaultSingle('optional',0,0);Check(Lookup(Root,'optional')=nil,'single removed');Root.WriteDefaultSingle(#0,0,0);Check(Root.Text='0','single self stored');
 N:=Ensure(Root,'detach');N.Detach;Check((N.Parent=nil)and(N.Document=nil),'detach clears borrowed refs');Check(Lookup(Root,'detach')=nil,'detach parent callback');N.Free;
 N:=TOwnedNode.CreateOwned(nil,Doc,'orphan');N.Detach;Check(DocumentRemoves=1,'root detach callback');N.Free;
end;
procedure Vectors;
var I,J:Integer;V4,Out4:TVector4;Color,OutColor:TColor4;V3,Out3:TVector3;V2,Out2:TVector2;N:TNode;
begin
 for J:=0 to 3 do begin V4.V[J]:=J+1.25;Color[J]:=J+0.25;end;for J:=0 to 2 do V3.V[J]:=J+2.5;V2.X:=7.5;V2.Y:=9.25;
 for I:=0 to 5 do begin
  Clear(Root);Root.WriteVector4('v4',V4,I);N:=Lookup(Root,'v4');Check(N<>nil,'vector4 section');Check(Count(N)=I-(Ord(I>4)*(I-4)),'vector4 component cap');
  Root.WriteColor4('color',Color,I);OutColor:=Root.ReadColor4('color',Color,I);for J:=0 to 3 do Check(OutColor[J]=Color[J],'color slots');
  Root.WriteVector3('v3',V3,I);Out3:=Root.ReadVector3('v3',V3,I);for J:=0 to 2 do Check(Out3.V[J]=V3.V[J],'vector3 slots');
  OutColor:=Root.ReadColor4('missing',Color,I);for J:=0 to 3 do Check(OutColor[J]=Color[J],'color whole default');
  Out3:=Root.ReadVector3('missing',V3,I);for J:=0 to 2 do Check(Out3.V[J]=V3.V[J],'vector3 whole default');
  Doc.Writing:=True;Check(Root.SerializeVector4(V4,'serial4',I),'vector4 write serialize');Check(Root.SerializeColor4(Color,'serialcolor',I),'color write serialize');
  Doc.Writing:=False;Out4:=V4;OutColor:=Color;Check(Root.SerializeVector4(Out4,'serial4',I),'vector4 read serialize');Check(Root.SerializeColor4(OutColor,'serialcolor',I),'color read serialize');for J:=0 to 3 do begin Check(Out4.V[J]=V4.V[J],'serialized vector4');Check(OutColor[J]=Color[J],'serialized color');end;
 end;
 Clear(Root);N:=Ensure(Root,'two');N.WriteSingle('X',V2.X);N.WriteSingle('Y',V2.Y);Out2:=Root.ReadVector2('two',V2);Check((Out2.X=V2.X)and(Out2.Y=V2.Y),'vector2 value');Out2:=Root.ReadVector2('missing',V2);Check((Out2.X=V2.X)and(Out2.Y=V2.Y),'vector2 default');
 N:=Ensure(Root,'partial');N.WriteSingle('X',13);Out3:=Root.ReadVector3('partial',V3,2);Check((Out3.X=13)and(Out3.Y=0)and(Out3.Z=V3.Z),'existing section missing axis uses zero');
 Check(not Root.SerializeVector4(V4,'missing',4),'serialize absent read false');Check(not Root.SerializeColor4(Color,'missing',4),'serialize color absent false');
end;
procedure Lines;
var Input,Output:TStringList;N:TNode;S:AnsiString;F:Integer;
begin
 Input:=TStringList.Create;Output:=TStringList.Create;
 try Input.Add('one');Input.Add(';two');Input.Add('');Input.Add('three');
 Root.WriteLines('lines',Input,True);N:=Lookup(Root,'lines');Check(Count(N)=4,'four lines');Check(At(N,0).Text=';one','prefix emitted');Check(At(N,1).Text=';;two','existing prefix preserved');Check(At(N,2).Text=';','empty prefix');
 Check(Root.ReadLines('lines',Output,True),'read lines');Check(Output.Text=Input.Text,'prefix roundtrip');Check(Root.ReadLines('lines',Output,False),'raw read');Check(Output[0]=';one','prefix retained');
 Root.WriteLines('lines',Input,False);Check(Root.ReadLines('lines',Output,True),'unprefixed strip');Check(Output[1]='two','strip exactly one leading semicolon');Check(Output[2]='','empty preserved');
 Output.Text:='old';Check(not Root.ReadLines('absent',Output,False),'missing lines false');Check(Output.Count=0,'missing clears destination');Output.Text:='old';Check(not Root.ReadLines('',Output,False),'empty key rejected');Check(Output.Text='old'#13#10,'empty key leaves destination');Check(not Root.ReadLines('lines',nil,False),'nil lines rejected');
 S:='alpha'#13#10#13#10'beta'#13#10;Root.WriteMultiline('multi',S,True);Check(Root.ReadMultiline('multi','fallback',True)=S,'multiline roundtrip');Check(Root.ReadMultiline('absent','fallback',True)='fallback','multiline fallback');
 F:=Count(Root);Root.WriteLines('',Input,True);Root.WriteLines('unused',nil,False);Check(Count(Root)=F,'writer guards');
 Input.Clear;Root.WriteLines('lines',Input,False);Check(Count(Lookup(Root,'lines'))=0,'empty replaces list');
 finally Output.Free;Input.Free;end;
end;
begin
 try
  FixtureMode:=True;FixtureFind:=Lookup;FixtureEnsure:=Ensure;FixtureCount:=Count;FixtureAt:=At;FixtureClear:=Clear;FixtureRemove:=Remove;FixtureDocumentRemove:=DocumentRemove;
  Doc:=TDocumentView.Create;Root:=TOwnedNode.CreateOwned(nil,Doc,'root');MultilineBuffer:=TStringList.Create;
  try Scalars;Vectors;Lines;finally MultilineBuffer.Free;MultilineBuffer:=nil;Root.Free;Doc.Free;end;
  Check(Destroyed>50,'owned objects released');Writeln('checks ',Checks,' models ',FixtureCalls);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
