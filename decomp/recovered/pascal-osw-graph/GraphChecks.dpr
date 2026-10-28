program GraphChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3MapNative in '..\pascal-map-io\C3MapNative.pas',
 C3CastleImport in '..\pascal-castle-import\C3CastleImport.pas',
 C3OSWCodecs in '..\pascal-osw-codecs\C3OSWCodecs.pas',C3OSWGraph;
type PText=^AnsiString;
 TRegexState=class
  Owner:TObject;Keys,Fulls:TStringList;Index:Integer;
  constructor Create(AOwner:TObject);destructor Destroy;override;
 end;
var Checks,RegexCreated,RegexFreed,FileLoads,BinaryProbes,CopyCalls,FindCalls:Integer;
 States:TList;Files:TStringList;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
constructor TRegexState.Create(AOwner:TObject);begin Owner:=AOwner;Keys:=TStringList.Create;Fulls:=TStringList.Create;end;
destructor TRegexState.Destroy;begin Keys.Free;Fulls.Free;inherited Destroy;end;
function State(Owner:TObject):TRegexState;
var I:Integer;
begin Result:=nil;for I:=0 to States.Count-1 do if TRegexState(States[I]).Owner=Owner then begin Result:=TRegexState(States[I]);Exit;end;raise Exception.Create('Unknown regex model');end;
procedure RegexInput(R:TRegexState;const Text:AnsiString);
var Rest,Part,Key:AnsiString;I,J,K:Integer;Valid:Boolean;
begin
 R.Keys.Clear;R.Fulls.Clear;R.Index:=0;Rest:=Text;
 while Rest<>'' do begin
  I:=Pos(';',Rest);if I=0 then begin Part:=Rest;Rest:='';end else begin Part:=Copy(Rest,1,I-1);Delete(Rest,1,I);end;
  J:=Pos('=',Part);if J<>0 then begin
   Key:=Trim(Copy(Part,1,J-1));Valid:=Key<>'';
   for K:=1 to Length(Key)do if not(Key[K]in['a'..'z','A'..'Z','0'..'9','_'])then Valid:=False;
   if Valid then begin R.Keys.Add(Key);R.Fulls.Add(Part);end;
  end;
 end;
end;
function FindOwned(Node:TOSWParserStruct;const Key:AnsiString):TOSWParserStruct;
begin Result:=Node.Find(Key);end;
function FindParserOwned(P:TOSWParserEx;const Key:AnsiString):TOSWParserStruct;
var I,Dot:Integer;Head,Tail:AnsiString;
begin
 Inc(FindCalls);Result:=nil;Dot:=Pos('.',Key);if Dot=0 then begin Head:=Trim(Key);Tail:='';end else begin Head:=Copy(Key,1,Dot-1);Tail:=Copy(Key,Dot+1,Length(Key));end;
 for I:=0 to P.Count-1 do if SameText(P[I].Name,Head)then begin Result:=P[I];Break;end;
 if(Result<>nil)and(Tail<>'')then Result:=FindOwned(Result,Tail);
end;
procedure CopyOwned(Node,Source:TOSWParserStruct;OnlyChildren:Boolean);
var I:Integer;Target:TOSWParserStruct;
begin
 Inc(CopyCalls);if Source=nil then Exit;Target:=Node;
 if not OnlyChildren then begin if Source.Name<>''then Target:=Node.FindOrCreate(Source.Name);Target.Value:=Source.Value;end;
 for I:=0 to Source.Count-1 do CopyOwned(Target,Source[I],False);
end;
procedure WriteInteger(S:TStream;N:Integer);begin S.WriteBuffer(N,4);end;
procedure WriteParserOwned(P:TOSWParserEx;S:TStream);
const Header:array[0..3]of Byte=($14,$15,$16,$17);
var I:Integer;
begin S.WriteBuffer(Header,4);WriteInteger(S,P.Count);for I:=0 to P.Count-1 do P[I].WriteBinary(S);end;
function GraphBoundary(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
var R:TRegexState;Text:AnsiString;S:TStringStream;I:Integer;
begin
 Result:=0;
 if Operation='regex.create'then begin States.Add(TRegexState.Create(Instance));Inc(RegexCreated);end
 else if Operation='regex.destroy'then begin R:=State(Instance);States.Remove(R);R.Free;Inc(RegexFreed);end
 else if Operation='regex.expression'then Check(AnsiString(Pointer(A))='(\w*)(\s|)=(\s|)([^;]*)')
 else if Operation='regex.exec'then begin R:=State(Instance);RegexInput(R,AnsiString(Pointer(A)));Result:=Integer(R.Keys.Count<>0);end
 else if Operation='regex.next'then begin R:=State(Instance);Inc(R.Index);Result:=Integer(R.Index<R.Keys.Count);end
 else if Operation='regex.match'then begin R:=State(Instance);if A=0 then PText(B)^:=R.Fulls[R.Index]else if A=1 then PText(B)^:=R.Keys[R.Index]else raise Exception.Create('Unknown capture');end
 else if Operation='parser.file_load'then begin
  Inc(FileLoads);Text:=Files.Values[LowerCase(AnsiString(Pointer(A)))];S:=TStringStream.Create(Text);
  try Result:=Integer(C3OSWCodecs.TOSWParserMethods(Instance).LoadOSW(S));finally S.Free;end;
 end
 else if Operation='parser.find'then Result:=Integer(FindParserOwned(TOSWParserEx(Instance),AnsiString(Pointer(A))))
 else if Operation='node.find'then Result:=Integer(FindOwned(TOSWParserStruct(Instance),AnsiString(Pointer(A))))
 else if Operation='node.copy'then CopyOwned(TOSWParserStruct(Instance),TOSWParserStruct(A),B<>0)
 else if Operation='parser.write_binary'then WriteParserOwned(TOSWParserEx(Instance),TStream(A))
 else raise Exception.Create('Unexpected graph native model '+Operation);
end;
function CodecBoundary(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
begin
 Result:=0;
 if Operation='references.begin'then BeginReferences
 else if Operation='references.end'then EndReferences
 else if Operation='parser.binary'then begin Inc(BinaryProbes);Result:=Integer(TOSWParserEx(Instance).ReadBinary(TStream(A)));end
 else if Operation='parser.root'then Result:=Integer(TOSWParserEx(Instance).AttachRoot(nil,AnsiString(Pointer(A)),AnsiString(Pointer(B)),AnsiString(Pointer(C))))
 else if Operation='node.child'then Result:=Integer(OSWChild(AnsiString(Pointer(A)),TOSWParserStruct(Instance),AnsiString(Pointer(B)),AnsiString(Pointer(C))))
 else if Operation='node.find_create'then Result:=Integer(TOSWParserStruct(Instance).FindOrCreate(AnsiString(Pointer(A))))
 else if Operation='reference.parse'then Result:=Integer(ParseReference(AnsiString(Pointer(A)),PText(B)^,PText(C)^))
 else raise Exception.Create('Unexpected codec native model '+Operation);
end;
procedure NamesAndOwnership;
var P,Q:TOSWParserEx;N,M,C,D:TOSWParserStruct;Ref:TOSWParserRef;A,B:AnsiString;
begin
 Check(TOSWParserRef.InstanceSize=12);Check(TReferParser.InstanceSize=12);Check(TOSWParserStruct.InstanceSize=28);Check(TOSWParserEx.InstanceSize=16);Check(TRegExpr.InstanceSize=336);
 P:=TOSWParserEx.Create;Q:=TOSWParserEx.Create;
 try
  Check(P.ErrorLine=-1);Check(P.Writing);Check(P.Flag08);Check(not P.Nodes.OwnsObjects);Check(P.Count=0);
  N:=P.AttachRoot(nil,'root','','');Check(P.Count=1);Check(N.Parser=P);Check(N.Parent=nil);Check(N.Value=#0);Check(N.Reference=nil);
  Check(Integer(@N.Reference)-Integer(N)=$18);Check(Integer(@P.Writing)-Integer(P)=9);
  C:=N.FindOrCreate('a.b');Check(N.Count=1);Check(C.Name='b');Check(C.Parent=N[0]);Check(C.Parser=P);Check(N.Find('A.B')=C);Check(N.FindOrCreate(' a.b ')=C);
  Check(N.FindOrCreate('*')<>N.FindOrCreate('*'));Check(N.Count=3);Check(OSWChild('',N,'','')=nil);
  D:=OSWChild('.a..c.',N,'','');Check(D.Parent=N[0]);Check(D.Name='c');Check(N.Count=3);Check(N.FindValue('a.c'));Check(N.FindValue(#0));Check(not N.FindValue('missing'));
  Check(P.AttachRoot(N,'ignored','','')=N);Check(N.Name='root');Check(P.Count=1);
  Check(not N.HasReference);N.SetReferenceKey('base');Check(N.HasReference);Check(N.ReferenceFile='');Check(N.ReferenceKey='base');Ref:=N.Reference;
  N.SetReferenceFile('asset-a');Check(N.Reference=Ref);Check(N.ReferenceFile='asset-a');N.SetReferenceKey('');Check(N.HasReference);N.SetReferenceFile('');Check(N.Reference=nil);Check(not N.HasReference);
  N.SetReferenceFile('asset-a');Check(N.HasReference);N.SetReferenceFile('');Check(N.Reference=nil);
  D:=Q.AttachRoot(C,'moved','','');Check(D=C);Check(D.Parent=nil);Check(D.Parser=Q);Check(D.Name='moved');Check(N[0].Count=1);Check(Q.Count=1);
  D.Free;Check(Q.Count=0);M:=TOSWParserStruct.Create(N);M.Name:='free-me';Check(N.Count=4);M.Free;Check(N.Count=3);
  P.Clear;Check(P.Count=0);Check(P.Nodes.Count=0);P.Clear;Check(P.Count=0);
 finally Q.Free;P.Free;end;
 A:='keep-a';B:='keep-b';Check(not SplitAssignment('no equals',A,B));Check(A='keep-a');Check(B='keep-b');
 Check(SplitAssignment(' x = y=z ',A,B));Check(A='x');Check(B='y=z');Check(SplitAssignment('=empty',A,B));Check(A='');Check(B='empty');
 Check(ParseReference('refurl=asset-a;refkey=base',A,B));Check(A='asset-a');Check(B='base');
 Check(ParseReference('REFKEY=base; refurl= asset-a ;unknown=x;refkey=last',A,B));Check(A='asset-a');Check(B='last');
 Check(not ParseReference('unknown=x',A,B));Check(A='');Check(B='');Check(not ParseReference('',A,B));Check(A='');Check(B='');Check(RegexCreated=RegexFreed);
end;
procedure BinaryRoundtrip;
var P,Q:TOSWParserEx;N,C:TOSWParserStruct;S,Expected:TMemoryStream;A:AnsiString;I:Integer;B:Byte;
procedure RawText(const T:AnsiString);begin WriteInteger(Expected,Length(T));if T<>''then Expected.WriteBuffer(T[1],Length(T));end;
begin
 P:=TOSWParserEx.Create;Q:=TOSWParserEx.Create;S:=TMemoryStream.Create;Expected:=TMemoryStream.Create;
 try
  N:=P.AttachRoot(nil,'root','','');N.Value:=#0;C:=N.FindOrCreate('child');C.Value:='ab'+#0+'cd';A:=C.Value;C.SetReferenceKey('not-serialized');
  Check(N.WriteBinary(S));RawText('root');RawText(#0);WriteInteger(Expected,1);RawText('child');RawText('ab'+#0+'cd');WriteInteger(Expected,0);
  Check(S.Size=Expected.Size);Check(CompareMem(S.Memory,Expected.Memory,S.Size));Check(A=C.Value);
  S.Position:=0;N:=Q.AttachRoot(nil,'old','','');N.SetReferenceKey('retained');Check(N.ReadBinary(S));Check(N.Name='root');Check(N.Value=#0);Check(N.ReferenceKey='retained');Check(N.Count=1);Check(N[0].Name='child');Check(N[0].Value=A);Check(N[0].Reference=nil);Check(S.Position=S.Size);
  S.Clear;WriteParserOwned(P,S);S.Position:=0;Check(Q.ReadBinary(S));Check(Q.Count=2);Check(Q[1].Name='root');Check(Q[1][0].Value=A);Check(Q[1].Parser=Q);Check(Q[1][0].Parent=Q[1]);
  S.Position:=0;Check(C3OSWCodecs.TOSWParserMethods(Q).LoadOSW(S));Check(Q.Count=1);Check(not Q.Writing);Check(Q[0][0].Value=A);
  S.Clear;B:=0;S.WriteBuffer(B,1);S.Position:=0;Check(not Q.ReadBinary(S));Check(S.Position=1);Check(Q.Count=1);
  S.Clear;for I:=$14 to $17 do begin B:=I;S.WriteBuffer(B,1);end;WriteInteger(S,0);S.Position:=0;Check(Q.ReadBinary(S));Check(Q.Count=1);
  Q.Clear;Check(Q.Count=0);S.Position:=0;Check(Q.ReadBinary(S));Check(Q.Count=0);
 finally Expected.Free;S.Free;Q.Free;P.Free;end;
end;
procedure ReferencesAndText;
var P,Q,R:TOSWParserEx;N,M,C:TOSWParserStruct;S:TStringStream;Before:Integer;
begin
 Files.Values['asset-a']:='base : section.begin'+#13#10+'value = external'+#13#10+'nested : struct.begin'+#13#10+'x = 42'+#13#10+'struct.end'+#13#10+'section.end';
 Check(ReferenceUsers=0);BeginReferences;BeginReferences;Check(ReferenceUsers=2);Before:=FileLoads;
 P:=GetReferenceParser('asset-a');Q:=GetReferenceParser('ASSET-A');Check(P=Q);Check(FileLoads=Before+1);Check(ReferenceParsers.Count=1);Check(P.Count=1);Check(P[0].Name='base');
 EndReferences;Check(ReferenceUsers=1);Check(ReferenceParsers.Count=1);EndReferences;Check(ReferenceUsers=0);Check(ReferenceParsers.Count=0);EndReferences;Check(ReferenceUsers=0);
 R:=TOSWParserEx.Create;
 try
  N:=R.AttachRoot(nil,'target','','');N.SetReferenceFile('asset-a');N.SetReferenceKey('base');Check(ResolveReferences(N));Check(N.Name='target');Check(N.Find('value').Value='external');Check(N.Find('nested.x').Value='42');Check(N.Find('nested.x').Parser=R);Check(ReferenceParsers.Count=0);
  M:=R.AttachRoot(nil,'local','','');M.FindOrCreate('v').Value:='local-value';C:=R.AttachRoot(nil,'target2','','');C.SetReferenceKey('local');Check(ResolveReferences(C));Check(C.Find('v').Value='local-value');Check(ReferenceUsers=0);
  C.SetReferenceKey('missing');Check(not ResolveReferences(C));Check(not ResolveReferences(nil));Check(ReferenceUsers=0);
  S:=TStringStream.Create('copy {refurl=asset-a;refkey=base} : section.begin'+#13#10+'own = value'+#13#10+'section.end');
  try Check(C3OSWCodecs.TOSWParserMethods(R).LoadOSW(S));Check(R.Count=1);N:=R[0];Check(N.Name='copy');Check(N.ReferenceFile='asset-a');Check(N.ReferenceKey='base');Check(N.Find('nested.x').Value='42');Check(N.Find('own').Value='value');Check(ReferenceParsers.Count=0);Check(ReferenceUsers=0);finally S.Free;end;
 finally R.Free;end;
 Check(RegexCreated=RegexFreed);Check(States.Count=0);Check(CopyCalls>0);Check(FindCalls>0);Check(BinaryProbes>0);
end;
begin
 States:=TList.Create;Files:=TStringList.Create;ReferenceParsers:=TReferenceParserList.Create;
 GraphHook:=GraphBoundary;C3OSWCodecs.OSWHook:=CodecBoundary;
 try NamesAndOwnership;BinaryRoundtrip;ReferencesAndText;Writeln('owned OSW graph checks ',Checks);
 finally ReferenceParsers.Free;Files.Free;States.Free;end;
end.
