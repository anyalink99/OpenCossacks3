unit ParserNumeric91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TParserNode91=class(TObject)
  Parent:TParserNode91;Gap008:array[0..7]of Byte;Value,Key:AnsiString;
  function Count:Integer;function Child(Index:Integer):TParserNode91;
  function AsInteger:Integer;function AsSingle:Single;function AsBoolean:Boolean;
  function FloatByKey(const Key:AnsiString;Default:Single):Single;
  function IndexOf(Node:TParserNode91):Integer;
 end;
 TParserContext91=class(TObject)
  Gap004:array[0..111]of Byte;Active:TParserNode91;
  function Resolve(Handle:Integer):TParserNode91;
 end;
function ParserContext91:TParserContext91;
function ParserMax91(A,B:Integer):Integer;
function ParserGetIntValueByIndexByHandle(Handle,Index:Integer):Integer;stdcall;
function ParserGetFloatValueByIndexByHandle(Handle,Index:Integer):Single;stdcall;
function ParserGetBoolValueByIndexByHandle(Handle,Index:Integer):Boolean;stdcall;
function ParserGetFloatValueByKey(const Key:AnsiString):Single;stdcall;
function ParserGetFloatValueByKeyByHandle(Handle:Integer;const Key:AnsiString):Single;stdcall;
function ParserGetMaxIntNameOfKey(Handle:Integer):Integer;stdcall;
function ParserGetIndexOf(Handle:Integer):Integer;stdcall;
function ParserSelectByHandleByIndex(Handle:Integer;Index:Cardinal):Integer;stdcall;
implementation
function TParserNode91.Count:Integer;begin raise Exception.Create('Native parser child count');end;
function TParserNode91.Child(Index:Integer):TParserNode91;begin raise Exception.Create('Native parser child');end;
function TParserNode91.AsInteger:Integer;begin raise Exception.Create('Native parser integer conversion');end;
function TParserNode91.AsSingle:Single;begin raise Exception.Create('Native parser Single conversion');end;
function TParserNode91.AsBoolean:Boolean;begin raise Exception.Create('Native parser Boolean conversion');end;
function TParserNode91.FloatByKey(const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Native parser Single key lookup');end;
function TParserNode91.IndexOf(Node:TParserNode91):Integer;begin raise Exception.Create('Native parser child index');end;
function TParserContext91.Resolve(Handle:Integer):TParserNode91;begin raise Exception.Create('Native parser handle validation');end;
function ParserContext91:TParserContext91;begin raise Exception.Create('Native script context');end;
function ParserMax91(A,B:Integer):Integer;begin raise Exception.Create('Native integer max');end;
function ParserGetIntValueByIndexByHandle(Handle,Index:Integer):Integer;stdcall;
begin if(ParserContext91.Resolve(Handle)<>nil)and(Index>=0)and(Index<TParserNode91(Handle).Count)then Result:=TParserNode91(Handle).Child(Index).AsInteger else Result:=0;end;
function ParserGetFloatValueByIndexByHandle(Handle,Index:Integer):Single;stdcall;
begin if(ParserContext91.Resolve(Handle)<>nil)and(Index>=0)and(Index<TParserNode91(Handle).Count)then Result:=TParserNode91(Handle).Child(Index).AsSingle else Result:=0;end;
function ParserGetBoolValueByIndexByHandle(Handle,Index:Integer):Boolean;stdcall;
begin if(ParserContext91.Resolve(Handle)<>nil)and(Index>=0)and(Index<TParserNode91(Handle).Count)then Result:=TParserNode91(Handle).Child(Index).AsBoolean else Result:=False;end;
function ParserGetFloatValueByKey(const Key:AnsiString):Single;stdcall;
begin if ParserContext91.Active<>nil then Result:=ParserContext91.Active.FloatByKey(Key,0)else Result:=0;end;
function ParserGetFloatValueByKeyByHandle(Handle:Integer;const Key:AnsiString):Single;stdcall;
begin if ParserContext91.Resolve(Handle)<>nil then Result:=TParserNode91(Handle).FloatByKey(Key,0)else Result:=0;end;
function ParserGetMaxIntNameOfKey(Handle:Integer):Integer;stdcall;
var I:Integer;
begin Result:=-1;if ParserContext91.Resolve(Handle)<>nil then for I:=TParserNode91(Handle).Count-1 downto 0 do Result:=ParserMax91(Result,StrToIntDef(TParserNode91(Handle).Child(I).Key,-1));end;
function ParserGetIndexOf(Handle:Integer):Integer;stdcall;
begin if(ParserContext91.Resolve(Handle)<>nil)and(TParserNode91(Handle).Parent<>nil)then Result:=TParserNode91(Handle).Parent.IndexOf(TParserNode91(Handle))else Result:=-1;end;
function ParserSelectByHandleByIndex(Handle:Integer;Index:Cardinal):Integer;stdcall;
begin if ParserContext91.Resolve(Handle)<>nil then begin
 ParserContext91.Active:=TParserNode91(Handle);
 if Index<ParserContext91.Active.Count then ParserContext91.Active:=ParserContext91.Active.Child(Index)else ParserContext91.Active:=nil;
end else ParserContext91.Active:=nil;Result:=Integer(ParserContext91.Active);end;
end.
