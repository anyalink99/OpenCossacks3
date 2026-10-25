program TextTests;
{$APPTYPE CONSOLE}
uses SysUtils,WideText;
var Text,Needle:WideString;Buffer:array[0..160]of WideChar;
 Checks,Round,I,J,N,Expected,Limit,Want:Integer;Found:PWideChar;Same:Boolean;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin Writeln('failed ',Checks);Halt(1);end;end;
function Reference(const Needle,Text:WideString):Integer;
var I,J:Integer;Equal:Boolean;
begin Result:=0;if Length(Needle)=0 then Exit;
 for I:=1 to Length(Text)-Length(Needle)+1 do begin Equal:=True;
  for J:=1 to Length(Needle)do if Text[I+J-1]<>Needle[J]then begin Equal:=False;Break;end;
  if Equal then begin Result:=I;Exit;end;
 end;
end;
procedure Search;
begin Found:=FindWideSubstring(PWideChar(Needle),PWideChar(Text));Expected:=Reference(Needle,Text);
 if Expected=0 then Check(Found=nil)else Check(Found=PWideChar(Integer(PWideChar(Text))+(Expected-1)*2));end;
begin
 Check(FindWideSubstring(nil,nil)=nil);Text:='abc';Check(FindWideSubstring(nil,PWideChar(Text))=nil);
 Needle:='a';Check(FindWideSubstring(PWideChar(Needle),nil)=nil);
 Text:=WideChar($03A9)+WideString('ab')+WideChar($4E2D)+WideChar($D83D)+WideChar($DE00);
 Needle:=WideChar($4E2D);Search;Needle:=WideChar($D83D)+WideString(WideChar($DE00));Search;
 Needle:=WideChar($DE00);Search;
 Text:='aaaab';Needle:='aaab';Search;Needle:='aaaabc';Search;
 RandSeed:=20261025;
 for Round:=1 to 1000 do begin
  N:=Random(80);SetLength(Text,N);for I:=1 to N do Text[I]:=WideChar(Ord('a')+Random(5));
  SetLength(Needle,Random(10));for I:=1 to Length(Needle)do Needle[I]:=WideChar(Ord('a')+Random(5));
  if(N>4)and(Round mod 3=0)then Needle:=Copy(Text,Random(N-3)+1,4);Search;
  Limit:=Random(100);for I:=0 to High(Buffer)do Buffer[I]:=WideChar($7777);
  Check(CopyWideLimited(PWideChar(Text),@Buffer[1],Limit)=@Buffer[1]);
  Want:=N;if Want>Limit then Want:=Limit;
  for I:=1 to Want do Check(Buffer[I]=Text[I]);Check(Buffer[Want+1]=#0);
  Check(Buffer[0]=WideChar($7777));Check(Buffer[Want+2]=WideChar($7777));
 end;
 Buffer[0]:='x';Check(CopyWideLimited(nil,@Buffer[0],0)=@Buffer[0]);Check(Buffer[0]=#0);
 Buffer[0]:='a';Buffer[1]:='b';Buffer[2]:='c';Buffer[3]:=#0;
 Check(CopyWideLimited(@Buffer[0],@Buffer[0],2)=@Buffer[0]);Check((Buffer[0]='a')and(Buffer[1]='b')and(Buffer[2]=#0));
 Writeln('{"status":"passed","checks":',Checks,'}');
end.
