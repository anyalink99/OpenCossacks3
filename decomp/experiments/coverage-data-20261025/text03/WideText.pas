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
   if Text^=Needle^ then begin
    P:=Text;Q:=Needle;
    while Text^=Q^ do begin
     Inc(Text);Inc(Q);
     if Q^=#0 then begin Result:=P;Exit;end;
     if Text^=#0 then Exit;
    end;
    Text:=P;
   end;
   Inc(Text);
  end;
end;
function CopyWideLimited(Source,Dest:PWideChar;MaxCount:Cardinal):PWideChar;
var I:Cardinal;P:PWideChar;
begin I:=0;P:=Dest;
 while(MaxCount>I)and(Source^<>#0)do begin P^:=Source^;Inc(Source);Inc(P);Inc(I);end;
 P^:=#0;Result:=Dest;end;
end.
