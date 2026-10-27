unit C3OSWCodecs;
interface
uses Classes,SysUtils,StrUtils,C3CastleImport;
type
 TOSWDataConvertor_Base=class
  class function Encode(const Input;out Text:AnsiString):Boolean;virtual;
  class function Decode(const Text:AnsiString;var Output):Boolean;virtual;
 end;
 TOSWDC_String=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_Integer=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_Word=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_LongWord=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_Single=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_Double=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_Boolean=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWDC_Byte=class(TOSWDataConvertor_Base)
  class function Encode(const Input;out Text:AnsiString):Boolean;override;
  class function Decode(const Text:AnsiString;var Output):Boolean;override;
 end;
 TOSWToken=record
  Name,Value,ReferenceFile,ReferenceName:AnsiString;
  Kind:Byte;
 end;
 TOSWConvertorClass=class of TOSWDataConvertor_Base;
 POSWParserFlags=^TOSWParserFlags;
 TOSWParserFlags=packed record Gap:array[0..8]of Byte;Writing:Boolean;end;
 TOSWParserMethods=class;
 TOSWNodeMethods=class(TOSWParserStruct)
  function Convert(var Output;Key:AnsiString;Convertor:TOSWConvertorClass):Boolean;
  function FindOrCreate(const Key:AnsiString):TOSWNodeMethods;
 end;
 TOSWParserMethods=class(TOSWParserEx)
  function LoadOSW(Stream:TStream):Boolean;
  function AttachRoot(Node:TOSWNodeMethods;Name,ReferenceFile,ReferenceName:AnsiString):TOSWNodeMethods;
  function LoadBinary(Stream:TStream):Boolean;
 end;
var OSWHook:TImportHook;
function OSWFloat(const Text:AnsiString;Default:Extended=0):Extended;
function OSWFloatText(Value:Extended):AnsiString;
procedure ParseOSWLine(const Line:AnsiString;var Token:TOSWToken);
function ReadOSWStruct(Node:TOSWNodeMethods;Lines:TStrings;Index:Integer;var Last:Integer):Boolean;
function ReadOSWSection(Node:TOSWNodeMethods;Lines:TStrings;Index:Integer;var Last:Integer):Boolean;
implementation
function Boundary(const Operation:AnsiString;Instance:TObject;A:Integer=0;B:Integer=0;C:Integer=0):Integer;
begin
 if not Assigned(OSWHook)then raise Exception.Create('Native OSW boundary requires fixture hook: '+Operation);
 Result:=OSWHook(Operation,Instance,A,B,C);
end;
function OSWFormat(const Text:AnsiString;const Args:array of const):AnsiString;
begin Result:=Format(Text,Args);end;
procedure BeginReferences;begin Boundary('references.begin',nil);end;
procedure EndReferences;begin Boundary('references.end',nil);end;
function ReferenceParser(const Name:AnsiString):TOSWParserMethods;
begin Result:=TOSWParserMethods(Boundary('reference.parser',nil,Integer(Pointer(Name))));end;
function FindParserNode(Parser:TOSWParserEx;const Name:AnsiString):TOSWNodeMethods;
begin Result:=TOSWNodeMethods(Boundary('parser.find',Parser,Integer(Pointer(Name))));end;
procedure CopyNode(Node,Source:TOSWNodeMethods;Recursive:Boolean);
begin Boundary('node.copy',Node,Integer(Source),Integer(Recursive));end;
function TOSWParserMethods.LoadBinary(Stream:TStream):Boolean;
begin Result:=Boundary('parser.binary',Self,Integer(Stream))<>0;end;
function TOSWParserMethods.AttachRoot(Node:TOSWNodeMethods;Name,ReferenceFile,ReferenceName:AnsiString):TOSWNodeMethods;
begin
 if Node<>nil then raise Exception.Create('Owned fixture only models new root attachment');
 Result:=TOSWNodeMethods(Boundary('parser.root',Self,Integer(Pointer(Name)),Integer(Pointer(ReferenceFile)),Integer(Pointer(ReferenceName))));
end;
function ParseReference(Text:AnsiString;var FileName,Name:AnsiString):Boolean;
begin Result:=Boundary('reference.parse',nil,Integer(Pointer(Text)),Integer(@FileName),Integer(@Name))<>0;end;
function OSWChild(const Name:AnsiString;Node:TOSWNodeMethods;ReferenceFile,ReferenceName:AnsiString):TOSWNodeMethods;
begin Result:=TOSWNodeMethods(Boundary('node.child',Node,Integer(Pointer(Name)),Integer(Pointer(ReferenceFile)),Integer(Pointer(ReferenceName))));end;
procedure ParseOSWLine(const Line:AnsiString;var Token:TOSWToken);
var N,I,J:Integer;Text,Reference:AnsiString;
begin
 with Token do begin
 Name:='';Value:='';ReferenceFile:='';ReferenceName:='';Kind:=2;
 Text:=Trim(Line);N:=Length(Text);
 if (N<>0)and(Text[1]<>'/')then begin
  Kind:=3;I:=Pos('{',Text);
  if I<>0 then begin J:=Pos('}',Text);if J<>0 then begin
   Reference:=Trim(Copy(Text,I+1,J-I-1));
   if ParseReference(Reference,ReferenceFile,ReferenceName)then begin
    Text:=Trim(Copy(Text,1,I-1))+Trim(Copy(Text,J+1,N-J));N:=Length(Text);Kind:=5;
   end;end;
  end;
  I:=Pos('=',Text);
  if I<>0 then begin
   Value:=Trim(Copy(Text,I+1,N-I));Name:=Trim(Copy(Text,1,I-1));
   Name:=StringReplace(Name,'[','.',[rfReplaceAll]);Name:=StringReplace(Name,']','.',[rfReplaceAll]);Kind:=0;
  end else begin
   I:=Pos(':',Text);
   if I<>0 then begin
    Name:=Trim(Copy(Text,I+1,N-I));Value:=Trim(Copy(Text,1,I-1));
    Value:=StringReplace(Value,'[','.',[rfReplaceAll]);Value:=StringReplace(Value,']','.',[rfReplaceAll]);Kind:=4;
   end else if SameText(Text,'section.begin')or SameText(Text,'section.end')or SameText(Text,'struct.begin')or SameText(Text,'struct.end')then begin Name:=Text;Kind:=4;end
   else Name:=Text;
  end;
 end;
end;
end;
function OSWFloat(const Text:AnsiString;Default:Extended):Extended;
begin Result:=StrToFloatDef(Text,Default);end;
function OSWFloatText(Value:Extended):AnsiString;
begin Result:=FloatToStr(Value);end;
function TOSWNodeMethods.FindOrCreate(const Key:AnsiString):TOSWNodeMethods;
begin Result:=TOSWNodeMethods(Boundary('node.find_create',Self,Integer(Pointer(Key))));end;
function TOSWNodeMethods.Convert(var Output;Key:AnsiString;Convertor:TOSWConvertorClass):Boolean;
begin
 Result:=False;
 if Convertor<>nil then
  if POSWParserFlags(Parser).Writing=True then begin
   if Key<>#0 then Self:=FindOrCreate(Key);
   Result:=Convertor.Encode(Output,FValue);
  end else begin
   if Key<>#0 then Self:=TOSWNodeMethods(Find(Key));
   Result:=Self<>nil;
   if Result then Result:=Convertor.Decode(Value,Output);
  end;
end;
class function TOSWDataConvertor_Base.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;end;
class function TOSWDataConvertor_Base.Decode(const Text:AnsiString;var Output):Boolean;
begin Result:=True;end;
class function TOSWDC_String.Decode(const Text:AnsiString;var Output):Boolean;
begin AnsiString(Output):=Text;Result:=True;end;
class function TOSWDC_String.Encode(const Input;out Text:AnsiString):Boolean;
begin Text:=AnsiString(Input);Result:=True;end;
class function TOSWDC_Integer.Decode(const Text:AnsiString;var Output):Boolean;
var Value:Integer;
begin if Text='0' then begin Result:=True;Integer(Output):=0;Exit;end;
 Value:=StrToIntDef(Text,0);Result:=Value<>0;if Result then Integer(Output):=Value;end;
class function TOSWDC_Integer.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;Text:=IntToStr(Integer(Input));end;
class function TOSWDC_Word.Decode(const Text:AnsiString;var Output):Boolean;
var Value:Word;
begin if Text='0' then begin Result:=True;Word(Output):=0;Exit;end;
 Value:=StrToIntDef(Text,0);Result:=Value<>0;if Result then Word(Output):=Value;end;
class function TOSWDC_Word.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;Text:=IntToStr(Word(Input));end;
class function TOSWDC_LongWord.Decode(const Text:AnsiString;var Output):Boolean;
begin Result:=Boundary('codec.longword_decode',nil,Integer(Pointer(Text)),Integer(@Output))<>0;end;
class function TOSWDC_LongWord.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;Text:=IntToStr(LongWord(Input));end;
class function TOSWDC_Single.Decode(const Text:AnsiString;var Output):Boolean;
begin Result:=True;Single(Output):=OSWFloat(Text,0);end;
class function TOSWDC_Single.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;Text:=OSWFloatText(Single(Input));end;
class function TOSWDC_Double.Decode(const Text:AnsiString;var Output):Boolean;
begin Result:=True;Double(Output):=OSWFloat(Text,0);end;
class function TOSWDC_Double.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;Text:=OSWFloatText(Double(Input));end;
class function TOSWDC_Boolean.Decode(const Text:AnsiString;var Output):Boolean;
begin Result:=True;
 if (Text='0')or SameText(Text,'false')then Boolean(Output):=False
 else if (Text='1')or SameText(Text,'true')then Boolean(Output):=True else Result:=False;
end;
class function TOSWDC_Boolean.Encode(const Input;out Text:AnsiString):Boolean;
begin Result:=True;if Boolean(Input)then Text:='True' else Text:='False';end;
class function TOSWDC_Byte.Decode(const Text:AnsiString;var Output):Boolean;
var Value:Integer;
begin Result:=TOSWDC_Integer.Decode(Text,Value);if Result then Byte(Output):=Value;end;
class function TOSWDC_Byte.Encode(const Input;out Text:AnsiString):Boolean;
var Value:Integer;
begin Value:=Byte(Input);Result:=TOSWDC_Integer.Encode(Value,Text);end;
function ReadOSWStruct(Node:TOSWNodeMethods;Lines:TStrings;Index:Integer;var Last:Integer):Boolean;
var I:Integer;Child:TOSWNodeMethods;Kind:Byte;Token:TOSWToken;Text:AnsiString;
 NodeAlias:TOSWNodeMethods absolute Node;
 LinesAlias:TStrings absolute Lines;
begin
 Result:=False;
 if(Node<>nil)and(Lines<>nil)then begin
  Last:=Lines.Count-1;I:=Index;
  while I<Lines.Count do begin
   ParseOSWLine(Lines[I],Token);
   Kind:=Token.Kind;
   if Kind=2 then begin Inc(I);Continue;end;
   if Kind=4 then begin
     Result:=False;
     if SameText(Token.Name,'struct.end')then begin Result:=True;Last:=I;Exit;end;
     if SameText(Token.Name,'struct.begin')then begin
      Child:=OSWChild(Token.Value,Node,Token.ReferenceFile,Token.ReferenceName);
      Result:=ReadOSWStruct(Child,Lines,I+1,Last);
      if Result then I:=Last;
     end;
     if not Result then Exit;
    end;
   if Kind=0 then begin
     Child:=OSWChild(Token.Name,Node,Token.ReferenceFile,Token.ReferenceName);
     if Child<>nil then Child.Value:=Token.Value;
    end;
   Inc(I);
  end;
  Result:=False;
 end;
end;
function ReadOSWSection(Node:TOSWNodeMethods;Lines:TStrings;Index:Integer;var Last:Integer):Boolean;
var I:Integer;Child:TOSWNodeMethods;Kind:Byte;Token:TOSWToken;Text:AnsiString;
 NodeAlias:TOSWNodeMethods absolute Node;
 LinesAlias:TStrings absolute Lines;
begin
 Result:=False;
 if(Node<>nil)and(Lines<>nil)then begin
  Last:=Lines.Count-1;I:=Index;
  while I<Lines.Count do begin
   ParseOSWLine(Lines[I],Token);
   Kind:=Token.Kind;
   if Kind=2 then begin Inc(I);Continue;end;
   if Kind=4 then begin
     Result:=False;
     if SameText(Token.Name,'section.end')then begin Result:=True;Last:=I;Exit;end;
     if SameText(Token.Name,'struct.begin')then begin
      Child:=OSWChild(Token.Value,Node,Token.ReferenceFile,Token.ReferenceName);
      Result:=ReadOSWStruct(Child,Lines,I+1,Last);
      if Result then I:=Last;
     end;
     if not Result then Exit;
    end;
   if Kind=0 then begin
     Child:=OSWChild(Token.Name,Node,Token.ReferenceFile,Token.ReferenceName);
     if Child<>nil then Child.Value:=Token.Value;
    end;
   Inc(I);
  end;
  Result:=False;
 end;
end;
function TOSWParserMethods.LoadOSW(Stream:TStream):Boolean;
var Lines:TStringList;Last:Integer;Position:Int64;Other:TOSWParserEx;
 Node,Source:TOSWNodeMethods;I,J:Integer;Token:TOSWToken;Text:AnsiString;
 SelfAlias:TOSWParserMethods absolute Self;
begin
 Clear;Result:=False;
 if Stream<>nil then begin
  POSWParserFlags(Self).Writing:=False;
  Position:=Stream.Position;Result:=LoadBinary(Stream);
  if not Result then begin
   Stream.Seek(Position,soBeginning);Lines:=TStringList.Create;Lines.LoadFromStream(Stream);
   BeginReferences;I:=0;Result:=True;
   while I<Lines.Count do begin
    ParseOSWLine(Lines[I],Token);
    if Token.Kind=2 then begin Inc(I);Continue;end;
    if Token.Kind=4 then begin
     Result:=SameText(Token.Name,'section.begin');
     if Result then begin
      Result:=ReadOSWSection(AttachRoot(nil,Token.Value,Token.ReferenceFile,Token.ReferenceName),Lines,I+1,Last);I:=Last;
     end;
     if not Result then begin Unknown0C:=Last;Break;end;
    end else begin
     if(Token.Kind=5)and(Token.ReferenceFile<>'')then begin
      Other:=ReferenceParser(Token.ReferenceFile);
      if Token.ReferenceName<>'' then begin
       Source:=FindParserNode(Other,Token.ReferenceName);
       if Source<>nil then begin Node:=AttachRoot(nil,Source.Name,'','');CopyNode(Node,Source,True);end;
      end else begin
       for J:=0 to Other.Count-1 do begin
        Node:=AttachRoot(nil,Other[J].Name,'','');CopyNode(Node,TOSWNodeMethods(Other[J]),True);
       end;
      end;
     end else begin Unknown0C:=I;Result:=False;Break;end;
    end;
    Inc(I);
   end;
   EndReferences;Lines.Free;
   if not Result then begin OSWFormat('Parser load error: line %d',[Integer(Unknown0C)]);Clear;end;
  end;
 end;
end;
end.
