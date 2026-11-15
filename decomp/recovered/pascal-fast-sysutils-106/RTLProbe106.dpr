library RTLProbe106;
uses SysUtils, Classes;
var Refs:array[0..10]of TClass;
procedure Keep;
begin Refs[0]:=TList;Refs[1]:=TStringList;Refs[2]:=TCollection;Refs[3]:=TCollectionItem;Refs[4]:=TMemoryStream;Refs[5]:=TFileStream;Refs[6]:=TStringStream;Refs[7]:=TReader;Refs[8]:=TWriter;Refs[9]:=TComponent;Refs[10]:=Exception;end;
exports Keep;
begin end.
