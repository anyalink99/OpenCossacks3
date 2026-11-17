library ActionFamily;
uses Classes in '..\pascal-fast-classes-103\Classes.pas',
  ActionFamilyLayout in 'ActionFamilyLayout.pas';
var Refs: array[0..14] of TClass;
procedure Keep;
begin
  Refs[0]:=TBasicAction;
  Refs[1]:=TBasicActionLink;
  Refs[2]:=TActionView;
  Refs[3]:=TLinkView;
  Refs[4]:=TList;
  Refs[5]:=TStringList;
  Refs[6]:=TCollection;
  Refs[7]:=TCollectionItem;
  Refs[8]:=TMemoryStream;
  Refs[9]:=TFileStream;
  Refs[10]:=TStringStream;
  Refs[11]:=TReader;
  Refs[12]:=TWriter;
  Refs[13]:=TComponent;
  Refs[14]:=TPersistent;
end;
exports Keep;
begin end.
