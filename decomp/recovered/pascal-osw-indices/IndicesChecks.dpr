program IndicesChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3OSWGraph,C3OSWSearch,C3OSWIndices;
var Checks:Integer;
function QuotedModel(var P:PChar;Quote:Char):AnsiString;
begin Result:=AnsiExtractQuotedStr(P,Quote);end;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
procedure Tokens(const Text:AnsiString;const Expected:array of AnsiString;Delimiter:Char);
var I:Integer;
begin
 Check(TokenCount(Text,Delimiter,'"')=Length(Expected));
 for I:=0 to High(Expected)do Check(TokenAt(Text,Delimiter,'"',I)=Expected[I]);
 Check(TokenAt(Text,Delimiter,'"',-1)='');Check(TokenAt(Text,Delimiter,'"',Length(Expected))='');
end;
procedure Index(const Text:AnsiString;Expected:Integer;const Name,Rest:AnsiString);
var A,B:AnsiString;
begin A:='old-name';B:='old-rest';Check(C3OSWIndices.SplitIndex(Text,A,B)=Expected);Check(A=Name);Check(B=Rest);end;
procedure TokenCases;
begin
 Tokens('',[],',');Tokens(' '+#9+#13+#10,[],',');Tokens('a',['a'],',');
 Tokens('a,b',['a','b'],',');Tokens('a,',['a',''],',');Tokens('a, ',['a'],',');
 Tokens(',a,,',['','a','',''],',');Tokens('alpha beta,gamma',['alpha','beta','gamma'],',');
 Tokens('a'+#9+'b'+#13+#10+'c',['a','b','c'],',');Tokens('"a b", "c,d"',['a b','c,d'],',');
 Tokens('"a""b",c',['a"b','c'],',');Tokens('""',[''],',');Tokens('a'+#0+'b',['a'],',');
 Tokens('"[2,3]",x',['[2,3]','x'],',');Tokens('foo[2][3]',['foo','2]','3]'],'[');
 Tokens('[0]',['','0]'],'[');Tokens('foo[',['foo',''],'[');Tokens('foo["2,3"]',['foo','2,3',']'],'[');
 Check(TokenCount('a!b,c',',','"')=2);
end;
procedure IndexCases;
begin
 Index('',0,'','');Index('foo',0,'foo','foo');Index(' foo ',0,' foo ',' foo ');
 Index('foo[2]',2,'foo','foo');Index('foo[2][3]',2,'foo','foo[3]');
 Index('foo[2,3,4]',2,'foo','foo[3,4]');Index('foo[2,3][4,5]',2,'foo','foo[3,4,5]');
 Index('[0]',0,'','');Index('[2,3]',2,'','[3]');Index('foo[2,03]',2,'foo','foo[3]');
 Index(' foo [ 2, 03 ]',2,'foo','foo[0,3,0]');
 Index('foo[-1,2]',-1,'foo','foo[2]');Index('foo[bad,2]',0,'foo','foo[2]');
 Index('foo[]',0,'foo','foo');Index('foo[',0,'foo','foo');Index('foo[2]]',2,'foo','foo');
 Index('foo[2147483647,-2147483648]',2147483647,'foo','foo[-2147483648]');
 Index('foo[2147483648]',0,'foo','foo');Index('foo[2,]',2,'foo','foo[0]');
 Index('foo[,,,]',0,'foo','foo[0,0,0]');Index('foo[2][bad][4]',2,'foo','foo[0,4]');
end;
procedure SearchIntegration;
var P:TOSWParserEx;Root,Group,A,B:TOSWParserStruct;V:TOSWNodeMethods;
begin
 C3OSWSearch.IndexHook:=C3OSWIndices.SplitIndex;
 P:=TOSWParserEx.Create;
 try
  Root:=P.AttachRoot(nil,'root','','');Group:=Root.FindOrCreate('group');A:=Group.FindOrCreate('a');B:=Group.FindOrCreate('b');A.FindOrCreate('leaf').Value:='value';V:=TOSWNodeMethods(Root);
  Check(V.FindExtended('group[0]')=A);Check(V.FindExtended('group[1]')=B);
  Check(V.FindExtended('group[0].leaf')=A.Find('leaf'));Check(V.FindExtended('[0].ignored')=Group);
  Check(V.FindExtended('group[0,1]')=A);Check(V.FindExtended('group[1][0]')=B);
  Check(V.FindExtended('group[bad]')=A);Check(V.FindExtended('group[-1]')=Group);
  Check(V.FindExtended('group[20]')=Group);Check(V.FindExtended('missing[0]')=nil);
  Check(V.FindExtended(' group[0] ')=A);Check(V.FindExtended('group[]')=A);
  Check(V.FindExtended('group[0][0].leaf')=A.Find('leaf'));Check(V.FindExtended('[20]')=nil);
 finally P.Free;C3OSWSearch.IndexHook:=nil;end;
end;
begin QuotedHook:=QuotedModel;TokenCases;IndexCases;SearchIntegration;Writeln('owned OSW indices checks ',Checks);end.
