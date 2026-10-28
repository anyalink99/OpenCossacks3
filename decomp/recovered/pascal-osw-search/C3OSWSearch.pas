unit C3OSWSearch;
interface
uses Classes,SysUtils,StrUtils,C3OSWGraph;
type
 TOSWNodeMethods=class(TOSWParserStruct)
  function FindExtended(Key:AnsiString):TOSWParserStruct;
  procedure CopyFrom(const Source:TOSWParserStruct;ChildrenOnly:Boolean);
 end;
function EnumIndex(const Names:array of AnsiString;const Key:AnsiString;Default:Integer):Integer;
function EnumNode(const Names:array of AnsiString;const Node:TOSWParserStruct;var Index:Integer):Boolean;
function NodeEnabled(Node:TOSWParserStruct):Boolean;
function HasChar(const Text:AnsiString;C:Char):Boolean;
function SplitIndex(const Text:AnsiString;var Base,Extra:AnsiString):Integer;
type TIndexHook=function(const Text:AnsiString;var Base,Extra:AnsiString):Integer;
var IndexHook:TIndexHook;
implementation
function NodeEnabled(Node:TOSWParserStruct):Boolean;begin Result:=(Node.Value='1')or SameText(Node.Value,'true');end;
function NextChar(P:PChar):PChar;begin Inc(P);Result:=P;end;
function HasChar(const Text:AnsiString;C:Char):Boolean;
var P:PChar;
begin P:=PChar(Text);while P^ in [#1..#32]do P:=NextChar(P);while P^<>#0 do begin if P^=C then begin Result:=True;Exit;end;P:=NextChar(P);end;Result:=False;end;
function SplitIndex(const Text:AnsiString;var Base,Extra:AnsiString):Integer;
begin if not Assigned(IndexHook)then raise Exception.Create('Retained native index parser needs explicit fixture hook');Result:=IndexHook(Text,Base,Extra);end;
function EnumIndex(const Names:array of AnsiString;const Key:AnsiString;Default:Integer):Integer;
var I:Integer;
begin for I:=High(Names)downto 0 do if SameText(Key,Names[I])then begin Result:=I;Exit;end;Result:=Default;end;
function EnumNode(const Names:array of AnsiString;const Node:TOSWParserStruct;var Index:Integer):Boolean;
begin Result:=False;if Node<>nil then if NodeEnabled(Node)then begin Index:=-1;Index:=EnumIndex(Names,Node.Name,Index);if Index>=0 then Result:=True;end;end;
procedure TOSWNodeMethods.CopyFrom(const Source:TOSWParserStruct;ChildrenOnly:Boolean);
var Target:TOSWParserStruct;I:Integer;
begin if Source=nil then Exit;begin
 if ChildrenOnly then Target:=Self else begin
  if Source.Name=''then Target:=Self else Target:=FindOrCreate(Source.Name);Target.Value:=Source.Value;
 end;
 for I:=0 to Source.Count-1 do TOSWNodeMethods(Target).CopyFrom(Source.Items[I],False);
end;end;
function TOSWNodeMethods.FindExtended(Key:AnsiString):TOSWParserStruct;
var Dot,N:Integer;Head,Text,Base,Extra:AnsiString;Bracket:Integer;I:Integer;
begin
 Result:=nil;Text:=Key;N:=Length(Text);
 if(N>1)and((Text[1]in[#9,' '])or(Text[N]in[#9,' ']))then begin Text:=Trim(Text);N:=Length(Text);end;
 Dot:=Pos('.',Text);if Dot>0 then Head:=Copy(Text,1,Dot-1)else Head:=Text;
 if HasChar(Head,'[')and HasChar(Head,']')then begin
  Bracket:=SplitIndex(Head,Base,Extra);Head:=Base;
  if(Head='')and(Bracket>=0)and(Bracket<Children.Count)then Result:=TOSWParserStruct(Children[Bracket]);
 end else Bracket:=-1;
 if Result=nil then for I:=0 to Children.Count-1 do
  if SameText(TOSWParserStruct(Children[I]).Name,Head)then begin
   Result:=TOSWParserStruct(Children[I]);
   if(Bracket>=0)and(Bracket<Result.Children.Count)then Result:=TOSWParserStruct(Result.Children[Bracket]);
   if Dot<>0 then Result:=TOSWNodeMethods(Result).FindExtended(Copy(Text,Dot+1,N));Break;
  end;
end;
end.
