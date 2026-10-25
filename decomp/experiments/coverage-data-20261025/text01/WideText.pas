unit WideText;
interface
function FindWideSubstring(Needle,Text:PWideChar):PWideChar;
function CopyWideLimited(Source,Dest:PWideChar;MaxCount:Cardinal):PWideChar;
implementation
function FindWideSubstring(Needle,Text:PWideChar):PWideChar;
var P,Q:PWideChar;
begin
 Result:=nil;
 if(Text<>nil)and(Text^<>#0)and(Needle<>nil)and(Needle^<>#0)then
  while Text^<>#0 do begin
   P:=Needle;Q:=Text;
   if Text^=Needle^ then
    while Q^=P^ do begin
     Inc(Q);
     if P[1]=#0 then begin Result:=Text;Exit;end;
     Inc(P);if Q^=#0 then Exit;
    end;
   Inc(Text);
  end;
end;
function CopyWideLimited(Source,Dest:PWideChar;MaxCount:Cardinal):PWideChar;
var I:Cardinal;P:PWideChar;
begin I:=0;P:=Dest;
 while(I<MaxCount)and(Source^<>#0)do begin P^:=Source^;Inc(P);Inc(I);Inc(Source);end;
 P^:=#0;Result:=Dest;end;
end.
