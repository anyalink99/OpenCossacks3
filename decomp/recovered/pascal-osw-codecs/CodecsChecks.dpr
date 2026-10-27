program CodecsChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3MapNative in '..\pascal-map-io\C3MapNative.pas',
 C3CastleGraph in '..\pascal-castle-graph\C3CastleGraph.pas',
 C3CastleImport in '..\pascal-castle-import\C3CastleImport.pas',
 C3CastlePresets in '..\pascal-castle-presets\C3CastlePresets.pas',C3OSWCodecs;
type PText=^AnsiString;
 TCountedStream=class(TMemoryStream)destructor Destroy;override;end;
var Checks,Created,Destroyed,Freed,RefBegins,RefEnds,BinaryCalls:Integer;BinarySuccess:Boolean;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
destructor TCountedStream.Destroy;begin Inc(Freed);inherited Destroy;end;
function NewChild(Node:TOSWNodeMethods;const Key:AnsiString):TOSWNodeMethods;
var I:Integer;Part,Rest:AnsiString;
begin
 Result:=Node;Rest:=Key;
 while Rest<>'' do begin
  I:=Pos('.',Rest);if I=0 then begin Part:=Rest;Rest:='';end else begin Part:=Copy(Rest,1,I-1);Delete(Rest,1,I);end;
  if Part<>'' then begin
   Node:=TOSWNodeMethods(Result.Find(Part));
   if Node=nil then begin Node:=TOSWNodeMethods.Create(Result);Node.Name:=Part;end;
   Result:=Node;
  end;
 end;
end;
function Hook(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
var P:TOSWParserEx;N:TOSWNodeMethods;Codec:TOSWConvertorClass;Text:AnsiString;Buffer:array[0..2]of Byte;
begin
 Result:=0;
 if Operation='parser.create'then begin Inc(Created);POSWParserFlags(Instance).Writing:=True;end
 else if Operation='parser.destroy'then Inc(Destroyed)
 else if Operation='parser.load'then Result:=Integer(TOSWParserMethods(Instance).LoadOSW(TStream(A)))
 else if Operation='references.begin'then Inc(RefBegins)
 else if Operation='references.end'then Inc(RefEnds)
 else if Operation='parser.binary'then begin
  Inc(BinaryCalls);TStream(A).Read(Buffer,3);Result:=Integer(BinarySuccess);
 end
 else if Operation='parser.root'then begin
  if(AnsiString(Pointer(B))<>'')or(AnsiString(Pointer(C))<>'')then raise Exception.Create('External references not modeled');
  P:=TOSWParserEx(Instance);N:=TOSWNodeMethods.Create(nil);N.Name:=AnsiString(Pointer(A));N.Parser:=P;P.Nodes.Add(N);Result:=Integer(N);
 end
 else if(Operation='node.child')or(Operation='node.find_create')then begin
  if(Operation='node.child')and((AnsiString(Pointer(B))<>'')or(AnsiString(Pointer(C))<>''))then raise Exception.Create('External references not modeled');
  Result:=Integer(NewChild(TOSWNodeMethods(Instance),AnsiString(Pointer(A))));
 end
 else if Operation='reference.parse'then begin
  // Explicit synthetic callback: validates field ABI, not native reference syntax.
  Check(AnsiString(Pointer(A))='fixture-ref');PText(B)^:='fixture-file';PText(C)^:='fixture-node';Result:=1;
 end
 else if Operation='presets.add_castle'then Result:=Integer(C3CastleGraph.TXCastleCollection(Instance).AddCastle)
 else if Operation='presets.castle'then Result:=Integer(C3CastleGraph.TXCastleCollection(Instance).Item(A))
 else if Operation='presets.add_main'then Result:=Integer(C3CastleGraph.TXMainWallBlockCollection(Instance).AddMain)
 else if Operation='presets.main'then Result:=Integer(C3CastleGraph.TXMainWallBlockCollection(Instance).MainItem(A))
 else if Operation='presets.add_block'then Result:=Integer(C3CastleGraph.TXWallBlockCollection(Instance).Add)
 else if Operation='presets.block'then Result:=Integer(C3CastleGraph.TXWallBlockCollection(Instance).Item(A))
 else if Operation='presets.child'then Result:=Integer(C3CastleGraph.TXWallBlockItem(Instance).FindChild(AnsiString(Pointer(A))))
 else if Operation='presets.type'then Result:=Integer(C3CastleGraph.ParseBlockType(AnsiString(Pointer(A))))
 else if Operation='node.convert'then begin
  Text:=TClass(C).ClassName;
  if Text='TOSWDC_String'then Codec:=C3OSWCodecs.TOSWDC_String
  else if Text='TOSWDC_Integer'then Codec:=C3OSWCodecs.TOSWDC_Integer
  else if Text='TOSWDC_Word'then Codec:=C3OSWCodecs.TOSWDC_Word
  else if Text='TOSWDC_Byte'then Codec:=C3OSWCodecs.TOSWDC_Byte
  else if Text='TOSWDC_Boolean'then Codec:=C3OSWCodecs.TOSWDC_Boolean
  else if Text='TOSWDC_Single'then Codec:=C3OSWCodecs.TOSWDC_Single
  else raise Exception.Create('Unexpected converter class');
  Result:=Integer(TOSWNodeMethods(Instance).Convert(Pointer(A)^,AnsiString(Pointer(B)),Codec));
 end else raise Exception.Create('Unexpected native boundary '+Operation);
end;
function StreamOf(const Text:AnsiString):TCountedStream;
begin Result:=TCountedStream.Create;if Length(Text)>0 then Result.WriteBuffer(Text[1],Length(Text));Result.Position:=0;end;
procedure CheckLine(const Text,Name,Value:AnsiString;Kind:Byte);
var Token:TOSWToken;
begin ParseOSWLine(Text,Token);Check(Token.Name=Name);Check(Token.Value=Value);Check(Token.Kind=Kind);end;
procedure Lexical;
var T:TOSWToken;
begin
 Check(SizeOf(TOSWToken)=20);Check(TOSWNodeMethods.InstanceSize=28);Check(TOSWParserMethods.InstanceSize=16);
 CheckLine('  ','','',2);CheckLine('  /comment','','',2);CheckLine('/','', '',2);
 CheckLine(' word ','word','',3);CheckLine(' x = 42 ','x','42',0);CheckLine('=empty','','empty',0);
 CheckLine(' x[0] = a=b ','x.0.','a=b',0);CheckLine(' root : SECTION.BEGIN ','SECTION.BEGIN','root',4);
 CheckLine('item[2] : struct.begin','struct.begin','item.2.',4);
 CheckLine('Section.End','Section.End','',4);CheckLine('STRUCT.END','STRUCT.END','',4);
 ParseOSWLine(' {fixture-ref} ',T);Check(T.Kind=5);Check(T.ReferenceFile='fixture-file');Check(T.ReferenceName='fixture-node');Check(T.Name='');
 ParseOSWLine('x = y',T);Check(T.ReferenceFile='');Check(T.ReferenceName='');Check(T.Kind=0);
end;
procedure Converters;
var I,J:Integer;W:Word;B:Byte;Flag:Boolean;S,T:AnsiString;F:Single;D:Double;
begin
 I:=77;Check(TOSWDC_Integer.Decode('0',I));Check(I=0);
 I:=77;Check(not TOSWDC_Integer.Decode('invalid',I));Check(I=77);
 Check(not TOSWDC_Integer.Decode('-0',I));Check(I=77);Check(not TOSWDC_Integer.Decode('',I));Check(I=77);
 Check(TOSWDC_Integer.Decode('-12',I));Check(I=-12);Check(TOSWDC_Integer.Decode('$FF',I));Check(I=255);
 Check(TOSWDC_Integer.Encode(I,S));Check(S='255');
 W:=99;Check(TOSWDC_Word.Decode('65537',W));Check(W=1);Check(not TOSWDC_Word.Decode('65536',W));Check(W=1);
 Check(TOSWDC_Word.Encode(W,S));Check(S='1');
 B:=99;Check(TOSWDC_Byte.Decode('256',B));Check(B=0);Check(TOSWDC_Byte.Decode('-1',B));Check(B=255);
 Check(not TOSWDC_Byte.Decode('bad',B));Check(B=255);Check(TOSWDC_Byte.Encode(B,S));Check(S='255');
 Flag:=True;Check(TOSWDC_Boolean.Decode('0',Flag));Check(not Flag);Check(TOSWDC_Boolean.Decode('FaLsE',Flag));Check(not Flag);
 Check(TOSWDC_Boolean.Decode('TRUE',Flag));Check(Flag);Check(TOSWDC_Boolean.Decode('1',Flag));Check(Flag);
 Check(not TOSWDC_Boolean.Decode(' true ',Flag));Check(Flag);Check(TOSWDC_Boolean.Encode(Flag,S));Check(S='True');
 Flag:=False;Check(TOSWDC_Boolean.Encode(Flag,S));Check(S='False');
 T:='old';Check(TOSWDC_String.Decode('text',T));Check(T='text');Check(TOSWDC_String.Encode(T,S));Check(S='text');
 F:=99;Check(TOSWDC_Single.Decode('1.25',F));Check(F=1.25);Check(TOSWDC_Single.Decode('invalid',F));Check(F=0);
 D:=99;Check(TOSWDC_Double.Decode('-2.5',D));Check(D=-2.5);
 Check(TOSWDC_Double.Encode(D,S));Check(S='-2.5');F:=3.5;Check(TOSWDC_Single.Encode(F,S));Check(S='3.5');
 J:=-1;Check(TOSWDC_LongWord.Encode(J,S));Check(S='4294967295');
end;
procedure ParseTrees;
var P:TOSWParserMethods;S:TCountedStream;N:TOSWNodeMethods;I,Before:Integer;Text:AnsiString;Flag:Boolean;Value:Single;
begin
 P:=TOSWParserMethods.Create;
 try
  S:=StreamOf('header'+#13#10+'root : SECTION.BEGIN'+#13#10+'answer = 42'+#13#10+'nested : struct.begin'+#13#10+'flag = TRUE'+#13#10+'struct.end'+#13#10+'junk'+#13#10+'SECTION.END');
  Before:=Freed;
  try S.Position:=8;Check(P.LoadOSW(S));Check(S.Position=S.Size);Check(Freed=Before);finally S.Free;end;
  Check(P.Count=1);N:=TOSWNodeMethods(P[0]);Check(N.Name='root');Check(N.Parser=P);
  I:=0;Check(N.Convert(I,'answer',TOSWDC_Integer));Check(I=42);
  Flag:=False;Check(N.Convert(Flag,'nested.flag',TOSWDC_Boolean));Check(Flag);
  I:=77;Check(not N.Convert(I,'missing',TOSWDC_Integer));Check(I=77);Check(not N.Convert(I,'answer',nil));Check(I=77);
  I:=12;Check(N.Convert(I,'answer',TOSWDC_Integer));Check(I=42);
  POSWParserFlags(P).Writing:=True;I:=23;Check(N.Convert(I,'answer',TOSWDC_Integer));Check(N.Find('answer').Value='23');
  Text:='hello';Check(N.Convert(Text,'new.text',TOSWDC_String));Check(N.Find('new.text').Value='hello');
  Text:='self';Check(N.Convert(Text,#0,TOSWDC_String));Check(N.Value='self');
  POSWParserFlags(P).Writing:=False;Text:='unchanged';Check(N.Convert(Text,#0,TOSWDC_String));Check(Text='self');
  Value:=0;N.Find('answer').Value:='1.5';Check(N.GetSingle(Value,'answer'));Check(Value=1.5);
  Check(not P.LoadOSW(nil));Check(P.Count=0);
  S:=StreamOf('');try Check(P.LoadOSW(S));Check(P.Count=0);finally S.Free;end;
  S:=StreamOf('bad root');try Check(not P.LoadOSW(S));Check(P.Count=0);Check(P.Unknown0C=0);finally S.Free;end;
  S:=StreamOf('r : section.begin'+#13#10+'x = 1');try Check(not P.LoadOSW(S));Check(P.Count=0);Check(P.Unknown0C=1);finally S.Free;end;
  S:=StreamOf('r : section.begin'+#13#10+'struct.end');try Check(not P.LoadOSW(S));Check(P.Count=0);finally S.Free;end;
  BinarySuccess:=True;Before:=RefBegins;S:=StreamOf('binary');
  try Check(P.LoadOSW(S));Check(S.Position=3);Check(RefBegins=Before);finally S.Free;BinarySuccess:=False;end;
 finally P.Free;end;
 Check(RefBegins=RefEnds);Check(Created=Destroyed);
end;
procedure CastleFromText;
var C:TXCastleCollection;M:TXMainWallBlockItem;A,B:TXWallBlockItem;S:TCountedStream;
begin
 C:=TXCastleCollection.Create;
 S:=StreamOf('entry : section.begin'+#13#10+'name = fort'+#13#10+'RaceName = race'+#13#10+
 'MainWallBlocks : struct.begin'+#13#10+'first : struct.begin'+#13#10+'name = wall'+#13#10+'basename = base'+#13#10+
 'BlockType = btWall'+#13#10+'Size = 2.5'+#13#10+'Independent = true'+#13#10+'WallBlocks : struct.begin'+#13#10+
 'first : struct.begin'+#13#10+'name = a'+#13#10+'OffsetX = 1.25'+#13#10+'struct.end'+#13#10+
 'second : struct.begin'+#13#10+'Parent = a'+#13#10+'name = b'+#13#10+'OffsetY = -2'+#13#10+'struct.end'+#13#10+
 'struct.end'+#13#10+'struct.end'+#13#10+'struct.end'+#13#10+'section.end');
 try
  C3CastlePresets.TCastleCollectionMethods(C).ReadCastlePresets(S);
  Check(C.Count=1);Check(C.Item(0).Name='fort');Check(C.Item(0).RaceName='race');Check(C.Item(0).MainWallBlocks.Count=1);
  M:=C.Item(0).MainWallBlocks.MainItem(0);Check(M.Name='wall');Check(M.BaseName='base');Check(M.Size=2.5);Check(M.Independent);Check(M.BlockType=btWall);Check(M.Children.Count=2);
  A:=M.Children.Item(0);Check(A.Name='a');Check(A.OffsetX=1.25);Check(A.Children.Count=1);Check(M.Children.Item(1).Name='');
  B:=A.Children.Item(0);Check(B.Name='b');Check(B.OffsetY=-2);Check(Created=Destroyed);Check(S.Position=S.Size);
 finally S.Free;C.Free;end;
end;
begin
 DecimalSeparator:='.';ImportHook:=Hook;PresetHook:=Hook;OSWHook:=Hook;
 Lexical;Converters;ParseTrees;CastleFromText;
 Check(Created=Destroyed);Check(RefBegins=RefEnds);Writeln('owned OSW checks ',Checks);
end.
