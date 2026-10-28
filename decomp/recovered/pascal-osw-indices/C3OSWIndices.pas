unit C3OSWIndices;
interface
uses Classes,SysUtils,StrUtils,C3OSWGraph,C3OSWSearch;
type
 TIntArray=array of Integer;
 TQuotedHook=function(var P:PChar;Quote:Char):AnsiString;
var QuotedHook:TQuotedHook;
function ReadQuotedToken(var P:PChar;Quote:Char):AnsiString;
function NextChar(P:PChar):PChar;
function TokenCount(const Text:AnsiString;Delimiter,Quote:Char):Integer;
function TokenAt(const Text:AnsiString;Delimiter,Quote:Char;Index:Integer):AnsiString;
function SplitIndex(const Text:AnsiString;var Base,Extra:AnsiString):Integer;
implementation
function ReadQuotedToken(var P:PChar;Quote:Char):AnsiString;
begin if not Assigned(QuotedHook)then raise Exception.Create('Retained native quoted-string boundary needs explicit fixture hook');Result:=QuotedHook(P,Quote);end;
function NextChar(P:PChar):PChar;begin Inc(P);Result:=P;end;
function TokenCount(const Text:AnsiString;Delimiter,Quote:Char):Integer;
var P,Start:PChar;Token:AnsiString;
begin
 Result:=0;P:=PChar(Text);while P^ in[#1..#32]do P:=NextChar(P);
 while P^<>#0 do begin
  if P^=Quote then Token:=ReadQuotedToken(P,Quote)else begin Start:=P;while(P^>#32)and(P^<>Delimiter)do P:=NextChar(P);SetString(Token,Start,P-Start);end;
  Inc(Result);while P^ in[#1..#32]do P:=NextChar(P);
  if P^=Delimiter then begin Start:=P;if NextChar(Start)^=#0 then Inc(Result);repeat P:=NextChar(P);until not(P^ in[#1..#32]);end;
 end;
end;
function TokenAt(const Text:AnsiString;Delimiter,Quote:Char;Index:Integer):AnsiString;
var P,Start:PChar;Token:AnsiString;I:Integer;
begin
 I:=0;Result:='';P:=PChar(Text);while P^ in[#1..#32]do P:=NextChar(P);
 while P^<>#0 do begin
  if P^=Quote then Token:=ReadQuotedToken(P,Quote)else begin Start:=P;while(P^>#32)and(P^<>Delimiter)do P:=NextChar(P);SetString(Token,Start,P-Start);end;
  if I=Index then begin Result:=Token;Break;end;Inc(I);
  while P^ in[#1..#32]do P:=NextChar(P);
  if P^=Delimiter then begin Start:=P;if NextChar(Start)^=#0 then begin if I=Index then begin Result:='';Break;end;Inc(I);end;repeat P:=NextChar(P);until not(P^ in[#1..#32]);end;
 end;
end;
function SplitIndex(const Text:AnsiString;var Base,Extra:AnsiString):Integer;
var Part,Token:AnsiString;I,J,At:Integer;Indices:TIntArray;N,M:Integer;
begin
 if HasChar(Text,'[')and(TokenCount(Text,'[','"')>1)then begin
  Base:=TokenAt(Text,'[','"',0);N:=TokenCount(Text,'[','"');SetLength(Indices,N-1);At:=0;
  for I:=1 to N-1 do begin
   Part:=TokenAt(Text,'[','"',I);Part:=StringReplace(Part,']','',[rfReplaceAll]);Part:=Trim(Part);
   if HasChar(Part,',')then begin
    M:=TokenCount(Part,',','"');if M>1 then SetLength(Indices,Length(Indices)+M-1);
    for J:=0 to M-1 do begin Token:=TokenAt(Part,',','"',J);Token:=Trim(Token);Indices[At]:=StrToIntDef(Token,0);Inc(At);end;
   end else begin Indices[At]:=StrToIntDef(Part,0);Inc(At);end;
  end;
 end else begin Base:=Text;SetLength(Indices,1);Indices[0]:=0;end;
 if Length(Indices)>1 then begin
  Extra:='';for I:=1 to Length(Indices)-1 do
   if Extra=''then Extra:=IntToStr(Indices[I])else Extra:=Extra+','+IntToStr(Indices[I]);
  Extra:=Base+'['+Extra+']';
 end else Extra:=Base;
 Result:=Indices[0];Indices:=nil;
end;
end.
