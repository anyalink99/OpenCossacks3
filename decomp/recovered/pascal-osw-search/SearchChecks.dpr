program SearchChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3OSWGraph,C3OSWSearch;
var Checks,IndexCalls:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
function BasicIndex(const Text:AnsiString;var Base,Extra:AnsiString):Integer;
var A,B:Integer;
begin Inc(IndexCalls);A:=Pos('[',Text);B:=Pos(']',Text);Base:=Copy(Text,1,A-1);Extra:=Copy(Text,B+1,Length(Text));Result:=StrToIntDef(Copy(Text,A+1,B-A-1),-1);end;
procedure Characters;
var I:Integer;C:Char;
begin
 for I:=0 to 255 do begin C:=Char(I);Check(HasChar(AnsiString(C),C)=(I>32));end;
 Check(not HasChar('',#0));Check(not HasChar('abc',#0));Check(not HasChar('a'+#0+'b','b'));
 Check(not HasChar(' '+#9+'x',' '));Check(HasChar('x y',' '));Check(HasChar(' '+#9+'x','x'));
 Check(HasChar(' x'+#1,#1));Check(not HasChar('ABC','a'));Check(HasChar('a[b]','['));Check(HasChar('a[b]',']'));
end;
procedure Enumerations;
var I:Integer;N:TOSWParserStruct;
begin
 Check(EnumIndex([],'x',-9)=-9);Check(EnumIndex(['a','b'],'A',-9)=0);Check(EnumIndex(['a','A'],'a',-9)=1);
 Check(EnumIndex(['a'],' a',17)=17);Check(EnumIndex([''],'',-9)=0);Check(EnumIndex(['a'],'b',17)=17);
 I:=77;Check(not EnumNode(['a'],nil,I));Check(I=77);
 N:=TOSWParserStruct.Create(nil);
 try
  N.Name:='a';N.Value:='0';I:=77;Check(not NodeEnabled(N));Check(not EnumNode(['a'],N,I));Check(I=77);
  N.Value:='1';Check(NodeEnabled(N));Check(EnumNode(['A','a'],N,I));Check(I=1);
  N.Value:='TrUe';Check(NodeEnabled(N));Check(EnumNode(['a'],N,I));Check(I=0);
  N.Name:='missing';Check(not EnumNode(['a'],N,I));Check(I=-1);
  N.Value:=' true ';Check(not NodeEnabled(N));I:=9;Check(not EnumNode(['a'],N,I));Check(I=9);
  N.Value:='TRUE'+#0;Check(not NodeEnabled(N));N.Value:='01';Check(not NodeEnabled(N));
  N.Value:='';Check(not NodeEnabled(N));N.Value:=#0;Check(not NodeEnabled(N));
 finally N.Free;end;
end;
procedure LookupAndCopy;
var P,Q:TOSWParserEx;Root,Child,A,B,N,Dest:TOSWParserStruct;S:TMemoryStream;View:TOSWNodeMethods;
begin
 P:=TOSWParserEx.Create;Q:=TOSWParserEx.Create;S:=TMemoryStream.Create;
 try
  Root:=P.AttachRoot(nil,'root','','');View:=TOSWNodeMethods(Root);
  Check(View.InstanceSize=28);Check(P.InstanceSize=16);Check(View.FindExtended('missing')=nil);
  Child:=Root.FindOrCreate('group');Child.Value:='source';A:=Child.FindOrCreate('a');A.Value:='first';B:=Child.FindOrCreate('b');B.Value:='second';
  Check(View.FindExtended('GROUP')=Child);Check(View.FindExtended(' group.a ')=A);
  Check(View.FindExtended('group.b')=B);Check(View.FindExtended('group.missing')=nil);
  Check(View.FindExtended('[0]')=Child);Check(View.FindExtended('[0].missing')=Child);
  Check(View.FindExtended('group[0]')=A);Check(View.FindExtended('group[1]')=B);
  Check(View.FindExtended('group[20]')=Child);Check(View.FindExtended('group[-1]')=Child);
  Check(View.FindExtended('[20]')=nil);Check(View.FindExtended('missing[0]')=nil);
  Check(View.FindExtended('group[0].missing')=nil);Check(View.FindExtended('')=nil);
  Check(View.FindExtended(' ')=nil);Check(View.FindExtended(' group ')=Child);
  Check(View.FindExtended('group.')=nil);Check(View.FindExtended('.group')=nil);
  A.FindOrCreate('leaf').Value:='nested';Check(View.FindExtended('group[0].leaf')=A.Find('leaf'));
  N:=TOSWParserStruct.Create(Root);N.Name:='group';N.Value:='duplicate';Check(View.FindExtended('group')=Child);
  Dest:=Q.AttachRoot(nil,'dest','','');Dest.Value:='keep';TOSWNodeMethods(Dest).CopyFrom(nil,False);Check(Dest.Count=0);Check(Dest.Value='keep');
  TOSWNodeMethods(Dest).CopyFrom(Child,True);Check(Dest.Name='dest');Check(Dest.Value='keep');Check(Dest.Count=2);Check(Dest.Find('a').Value='first');Check(Dest.Find('a.leaf').Value='nested');Check(Dest.Find('b').Value='second');
  Check(Dest.Find('a')<>A);Check(Dest.Find('a').Parent=Dest);Check(Dest.Find('a').Parser=Q);Check(Dest.Find('a.leaf').Parser=Q);
  A.Value:='changed';Check(Dest.Find('a').Value='first');
  TOSWNodeMethods(Dest).CopyFrom(Child,False);N:=Dest.Find('group');Check(N<>nil);Check(N.Value='source');Check(N.Find('a').Value='changed');Check(N.Find('b').Value='second');
  Check(N.Reference=nil);Child.SetReferenceFile('metadata');TOSWNodeMethods(Dest).CopyFrom(Child,False);Check(N.Reference=nil);Check(Dest.Count=3);
  N.Value:='edited';TOSWNodeMethods(Dest).CopyFrom(Child,False);Check(N.Value='source');Check(Dest.Count=3);
  Child.Name:='';Child.Value:='unnamed';TOSWNodeMethods(Dest).CopyFrom(Child,False);Check(Dest.Value='unnamed');Check(Dest.Count=3);
  Check(Dest.WriteBinary(S));S.Position:=0;N:=Q.AttachRoot(nil,'roundtrip','','');Check(N.ReadBinary(S));Check(N.Value=Dest.Value);Check(N.Count=Dest.Count);Check(N.Find('group.a.leaf').Value='nested');
  Check(IndexCalls>0);Check(P.Count=1);Check(Q.Count=2);
 finally S.Free;Q.Free;P.Free;end;
end;
begin IndexHook:=BasicIndex;Characters;Enumerations;LookupAndCopy;Writeln('owned OSW search checks ',Checks);end.
