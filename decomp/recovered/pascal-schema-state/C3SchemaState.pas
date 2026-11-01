unit C3SchemaState;
interface
uses Classes,SysUtils,Types,C3TypedState,C3TypeDescriptors;
type
 TTypeView=C3TypedState.TTypeView;TVariableView=C3TypedState.TVariableView;TTypeFlags=C3TypedState.TTypeFlags;
 TTypeFactory=class
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;
  function NewArray(const Name:AnsiString;Flags:TTypeFlags;Low,High:Integer;Element:TTypeView):TTypeView;virtual;abstract;
 end;
 TContext=class(C3TypedState.TContext)
  function ParseBounds(const Text:AnsiString;var Name,Element:AnsiString;var Low:Integer):Integer;
  function RangeCount(Low,High:Integer):Integer;
  function RangeLow(Low,High:Integer):Integer;
  function RangeHigh(Low,High:Integer):Integer;
  function GetOrCreateArray(const Text:AnsiString):TTypeView;
 end;
function FindType(Table:Pointer;const Name:AnsiString):TTypeView;
function BuiltinType(const Name:AnsiString):TTypeView;
function ArraySymbolName(Low,High:Integer;Element:TTypeView;Prefix:AnsiString):AnsiString;
function ArrayTypeText(Low,High:Integer;Element:TTypeView;Prefix:AnsiString):AnsiString;
function NormalizeName(Value:AnsiString):AnsiString;
function ArraySize(Value:TTypeView):Integer;
type TArgumentList=class
Gap004:Integer;Data:Pointer;Count:Integer;
function Get(Index:Integer):TObject;
property Items[Index:Integer]:TObject read Get;default;
end;
TFunctionInfo=class
Gap004:array[0..51]of Byte;Arguments:TArgumentList;
function ArgumentAt(Index:Integer):TDescriptor;
end;
const ArrayFlags:TTypeFlags=[];
type TSchemaOperation=(soParseBounds,soBuiltin,soFind);
TSchemaHook=function(Operation:TSchemaOperation;Instance,A,B,C,D:Pointer):Pointer;
var SchemaModels:Boolean=False;SchemaHook:TSchemaHook;SchemaModelCalls:Integer;
implementation
procedure Boundary;begin raise Exception.Create('Retained native schema service');end;
procedure RequireModel;begin if not SchemaModels then Boundary;Inc(SchemaModelCalls);end;
function Model(Operation:TSchemaOperation;Instance,A,B,C,D:Pointer):Pointer;
begin RequireModel;if not Assigned(SchemaHook)then Boundary;Result:=SchemaHook(Operation,Instance,A,B,C,D);end;
function TArgumentList.Get(Index:Integer):TObject;begin RequireModel;Result:=PPointer(Integer(Data)+Index*4)^;end;
function TContext.ParseBounds(const Text:AnsiString;var Name,Element:AnsiString;var Low:Integer):Integer;begin Result:=Integer(Model(soParseBounds,Self,@Text,@Name,@Element,@Low));end;
function TContext.RangeCount(Low,High:Integer):Integer;begin RequireModel;if Low=High then Result:=High else Result:=High-Low+1;end;
function TContext.RangeLow(Low,High:Integer):Integer;begin RequireModel;if Low=High then Result:=0 else Result:=Low;end;
function TContext.RangeHigh(Low,High:Integer):Integer;begin RequireModel;if Low=High then Result:=High-1 else Result:=High;end;
function FindType(Table:Pointer;const Name:AnsiString):TTypeView;begin Result:=TTypeView(Model(soFind,Table,@Name,nil,nil,nil));end;
function BuiltinType(const Name:AnsiString):TTypeView;begin Result:=TTypeView(Model(soBuiltin,nil,@Name,nil,nil,nil));end;
function ArraySymbolName(Low,High:Integer;Element:TTypeView;Prefix:AnsiString):AnsiString;
begin if Low=0 then begin if Element.Kind=6 then Result:=ArraySymbolName(Element.Low,Element.High,Element.Element,Prefix+'_'+IntToStr(High-Low+1)+'_')else Result:=Element.Name+Prefix+'_'+IntToStr(High-Low+1)+'_';end
else if Element.Kind=6 then Result:=ArraySymbolName(Element.Low,Element.High,Element.Element,Prefix+'_'+IntToStr(Low)+'dd'+IntToStr(High)+'_')else Result:=Element.Name+Prefix+'_'+IntToStr(Low)+'dd'+IntToStr(High)+'_';end;
function ArrayTypeText(Low,High:Integer;Element:TTypeView;Prefix:AnsiString):AnsiString;
begin if Low=0 then begin if Element.Kind=6 then Result:=ArrayTypeText(Element.Low,Element.High,Element.Element,Prefix+'['+IntToStr(High-Low+1)+']')else Result:=Element.Name+Prefix+'['+IntToStr(High-Low+1)+']';end
else if Element.Kind=6 then Result:=ArrayTypeText(Element.Low,Element.High,Element.Element,Prefix+'['+IntToStr(Low)+'..'+IntToStr(High)+']')else Result:=Element.Name+Prefix+'['+IntToStr(Low)+'..'+IntToStr(High)+']';end;
function NormalizeName(Value:AnsiString):AnsiString;
var I:Integer;begin Result:=Value;for I:=Length(Result)downto 1 do if Result[I]in['[',']']then Result[I]:='_'else if Result[I]='.'then Result[I]:='d'else if Result[I]=','then begin Result[I]:='_';Insert('_',Result,I);end else if Result[I]=' 'then Delete(Result,I,1);end;
function ArraySize(Value:TTypeView):Integer;begin Result:=Value.Element.Size*(Value.High-Value.Low+1);end;
function TFunctionInfo.ArgumentAt(Index:Integer):TDescriptor;
begin if(Index>=0)and(Index<Arguments.Count)then Result:=TDescriptor(Arguments[Index])else Result:=nil;end;
function TContext.GetOrCreateArray(const Text:AnsiString):TTypeView;
var Low,High:Integer;Candidate:TTypeView;Parsed,ElementText,Name:AnsiString;Value:TTypeView;
begin if Types=nil then EnsureTypes;High:=ParseBounds(Text,Parsed,ElementText,Low);
Value:=BuiltinType(ElementText);if Value=nil then Value:=FindType(Types,NormalizeName(ElementText));
if(Value=nil)and(RangeCount(Low,High)>0)then Value:=GetOrCreateArray(ElementText);
if(Value<>nil)and(RangeCount(Low,High)>0)then begin Name:=ArraySymbolName(RangeLow(Low,High),RangeHigh(Low,High),Value,'');Candidate:=FindType(Types,Name);
if Candidate=nil then begin Candidate:=TTypeFactory(Types).NewArray(Name,ArrayFlags,RangeLow(Low,High),RangeHigh(Low,High),Value);
if Candidate=nil then LogText('GetOrAddNewSerialTypesBase() - failed to create array: '+Name);end;Value:=Candidate;end;Result:=Value;end;
end.
