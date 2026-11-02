unit C3DescriptorCore;
interface
uses SysUtils,Classes,Types,C3TypeDescriptors;
type
 TCategory=Byte;
 TFlags=set of 0..31;TBase=class;TListBase=class;TList=class;TType=class;TFunction=class;
 TBase=class
  Name:AnsiString;Owner:TBase;Tag:Integer;Flags:TFlags;NativeSize:Integer;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;function Size:Integer;virtual;abstract;
  procedure Notify(Code:Byte;Value:TBase);virtual;
  constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);virtual;
  procedure Attach(Value:TBase);virtual;abstract;
  function KindTag:Byte;virtual;abstract;function TypeText:AnsiString;virtual;abstract;
  procedure Prepare;virtual;abstract;function Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;virtual;
  constructor CreateDefault(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);
  destructor Destroy;override;
  function IsVariable:Boolean;function IsFunction:Boolean;function IsType:Boolean;function IsConstant:Boolean;
  function BaseFind(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;
 end;
 TListBase=class
 References:Integer;Data:Pointer;Count,Capacity,Growth:Integer;OwnsObjects:Boolean;
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
 procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
 procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
 procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
 procedure V40;virtual;abstract;procedure V44;virtual;abstract;procedure Clear;virtual;abstract;
 constructor Create;function Get(Index:Integer):TObject;function Remove(Value:TBase):Integer;function Add(Value:TBase):Integer;
 end;
 TList=class(TListBase)
 OwnOnly:Boolean;Owner:TBase;
 constructor Create(AOwner:TBase;OnlyOwned:Boolean);
 function Item(Index:Integer):TBase;procedure Put(Index:Integer;Value:TBase);function FindName(const AName:AnsiString;AnyOwner:Boolean):TBase;
 procedure Clean;
 end;
 TType=class(TBase)
 Symbols,Functions,Constants,Types:TList;Data:Pointer;Kind,Width:Byte;Gap02E:Word;DeclaredSize:Integer;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 constructor CreateTyped(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;ASize:Integer;AWidth,AKind:Byte;AData:Pointer);
 destructor Destroy;override;
 procedure Notify(Code:Byte;Value:TBase);override;
 function Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;override;
 function KindTag:Byte;override;function TypeText:AnsiString;override;
 end;
 TUnitType=class(TType)
 Variables:TList;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 constructor CreateDefault(const AName:AnsiString;AOwner:TBase);reintroduce;
 destructor Destroy;override;
 procedure Notify(Code:Byte;Value:TBase);override;
 function Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;override;
 function VariableAt(Index:Integer):TBase;function VariableCount:Integer;
 end;
 TValue=class(TBase)
 ValueType:TType;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 constructor CreateValue(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:TType);
 function TypeText:AnsiString;override;
 end;
 TVariable=class(TValue)
 Gap01C:Integer;Position:TPoint;
 constructor CreateVariable(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:TType;ATag:Integer;APosition:TPoint);
 function TypeText:AnsiString;override;
 end;
 TConstant=class(TValue)
  TextValue:AnsiString;IntegerValue:Integer;BooleanValue:Boolean;Gap025:array[0..2]of Byte;FloatValue:Single;Gap02C:Integer;VariantValue:Variant;
  procedure SetValue(const Value:Variant);function ValuePointer:Pointer;function ValueBits:LongWord;
  function TypeText:AnsiString;override;
 end;
 TLabelType=class(TType)
 LabelKind:Byte;Gap035:array[0..2]of Byte;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 constructor CreateDefault(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);
 function TypeText:AnsiString;override;
 end;
 TFunction=class(TLabelType)
 Arguments:TList;ReturnType:TType;FunctionKind:Byte;
 function TypeText:AnsiString;override;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 constructor CreateFunction(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:TType;AParent:TBase;AKind:Byte);
 destructor Destroy;override;
 procedure Notify(Code:Byte;Value:TBase);override;
 function Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;override;
 function ArgumentAt(Index:Integer):TVariable;function ArgumentCount:Integer;function ArgumentNamed(const AName:AnsiString):TVariable;
 end;
 TCompileType=class(TFunction)
 CompiledText:AnsiString;Compiled:Pointer;Gap04C:Integer;Members:TList;OnClear:Pointer;Gap058:array[0..7]of Byte;
 procedure V28;virtual;abstract;procedure V2C;virtual;abstract;procedure V30;virtual;abstract;procedure V34;virtual;abstract;
 procedure V38;virtual;abstract;procedure V3C;virtual;abstract;procedure V40;virtual;abstract;procedure V44;virtual;abstract;
 procedure V48;virtual;abstract;procedure V4C;virtual;abstract;procedure V50;virtual;abstract;procedure SetCompiled(A,B:Pointer);virtual;abstract;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 constructor CreateFunction(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:TType;AKind:Byte);
 destructor Destroy;override;
 procedure Notify(Code:Byte;Value:TBase);override;
 function Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;override;
 procedure ResetCompilation;function MemberAt(Index:Integer):TBase;function MemberCount:Integer;
 end;
 TListClass=class of TList;
const ckAny=0;ckVariable=4;
var ListClass:TListClass;DescriptorModels:Boolean=False;DescriptorModelCalls:Integer;
procedure CleanFree(Value:TObject);
implementation
procedure Boundary;begin raise Exception.Create('Retained native descriptor service');end;
procedure RequireModel;begin if not DescriptorModels then Boundary;Inc(DescriptorModelCalls);end;
constructor TBase.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin RequireModel;Name:=AName;Flags:=AFlags;Owner:=AOwner;end;
constructor TBase.CreateDefault(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin Create(AName,AFlags,AOwner);end;
destructor TBase.Destroy;begin inherited Destroy;end;
function TBase.Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;begin Boundary;Result:=nil;end;
function TBase.BaseFind(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;begin Boundary;Result:=nil;end;
function TBase.IsVariable:Boolean;begin Result:=TDescriptor(Self).IsVariable;end;
function TBase.IsFunction:Boolean;begin Result:=TDescriptor(Self).IsFunction;end;
function TBase.IsType:Boolean;begin Result:=TDescriptor(Self).IsType;end;
function TBase.IsConstant:Boolean;begin Result:=TDescriptor(Self).IsConstant;end;
procedure TBase.Notify(Code:Byte;Value:TBase);begin if not(15 in Flags)and(Value=Owner)and(Code=0)then Owner:=nil;end;
constructor TListBase.Create;begin RequireModel;Data:=nil;Count:=0;Capacity:=0;Growth:=16;end;
function TListBase.Get(Index:Integer):TObject;begin RequireModel;if(Index<0)or(Index>=Count)then raise ERangeError.Create('Fixture list index');Result:=PPointer(Integer(Data)+Index*4)^;end;
function TListBase.Remove(Value:TBase):Integer;var I,J:Integer;begin RequireModel;Result:=-1;for I:=0 to Count-1 do if PPointer(Integer(Data)+I*4)^=Value then begin Result:=I;for J:=I to Count-2 do PPointer(Integer(Data)+J*4)^:=PPointer(Integer(Data)+J*4+4)^;Dec(Count);Exit;end;end;
function TListBase.Add(Value:TBase):Integer;begin RequireModel;if Count=Capacity then begin Inc(Capacity,16);ReallocMem(Data,Capacity*4);end;Result:=Count;PPointer(Integer(Data)+Count*4)^:=Value;Inc(Count);end;
constructor TList.Create(AOwner:TBase;OnlyOwned:Boolean);begin OwnOnly:=OnlyOwned;Owner:=AOwner;inherited Create;end;
function TList.Item(Index:Integer):TBase;begin RequireModel;Result:=TBase(Get(Index));end;
procedure TList.Put(Index:Integer;Value:TBase);begin RequireModel;if(Index<0)or(Index>=Count)then raise ERangeError.Create('Fixture list index');PPointer(Integer(Data)+Index*4)^:=Value;end;
function TList.FindName(const AName:AnsiString;AnyOwner:Boolean):TBase;var I:Integer;V:TBase;begin RequireModel;Result:=nil;for I:=0 to Count-1 do begin V:=Item(I);if(V<>nil)and SameText(V.Name,AName)and(AnyOwner or(V.Owner=Owner))then begin Result:=V;Exit;end;end;end;
procedure TList.Clean;var I:Integer;Value:TBase;begin if OwnOnly then for I:=Count-1 downto 0 do begin if(Item(I)<>nil)and(Item(I).Owner=Owner)then begin Value:=Item(I);Put(I,nil);Value.Free;end;end else for I:=Count-1 downto 0 do begin Value:=Item(I);Put(I,nil);if Value<>nil then Value.Free;end;Clear;end;
procedure CleanFree(Value:TObject);begin RequireModel;Value.Free;end;
constructor TType.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin Functions:=ListClass.Create(Self,True);Symbols:=ListClass.Create(Self,True);Constants:=ListClass.Create(Self,True);Types:=ListClass.Create(Self,True);inherited Create(AName,AFlags,AOwner);end;
constructor TType.CreateTyped(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;ASize:Integer;AWidth,AKind:Byte;AData:Pointer);begin Data:=AData;Kind:=AKind;Width:=AWidth;DeclaredSize:=ASize;inherited CreateDefault(AName,AFlags,AOwner);end;
destructor TType.Destroy;begin inherited Destroy;CleanFree(Constants);CleanFree(Types);CleanFree(Symbols);CleanFree(Functions);end;
procedure TType.Notify(Code:Byte;Value:TBase);begin if not(15 in Flags)then begin if Value.IsType then begin Symbols.Remove(Value);Functions.Remove(Value);end else if Value.IsFunction then Constants.Remove(Value)else if Value.IsConstant then Types.Remove(Value);inherited Notify(Code,Value);end;end;
function TType.Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;begin Boundary;Result:=nil;end;
function TType.KindTag:Byte;begin RequireModel;Result:=6;end;
function TType.TypeText:AnsiString;begin Result:=Name;end;
constructor TUnitType.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin Variables:=ListClass.Create(Self,True);inherited Create(AName,AFlags,AOwner);end;
constructor TUnitType.CreateDefault(const AName:AnsiString;AOwner:TBase);begin inherited CreateTyped(AName,[1,7,8],AOwner,0,0,0,nil);end;
destructor TUnitType.Destroy;begin inherited Destroy;CleanFree(Variables);end;
procedure TUnitType.Notify(Code:Byte;Value:TBase);begin if Value.IsVariable then Variables.Remove(Value);inherited Notify(Code,Value);end;
function TUnitType.Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;begin Boundary;Result:=nil;end;
function TUnitType.VariableAt(Index:Integer):TBase;begin if(Index<0)or(Index>=VariableCount)then Result:=nil else Result:=TBase(Variables.Get(Index));end;
function TUnitType.VariableCount:Integer;begin Result:=Variables.Count;end;
constructor TValue.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin inherited Create(AName,AFlags,AOwner);end;
constructor TValue.CreateValue(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:TType);begin ValueType:=AType;inherited CreateDefault(AName,AFlags,AOwner);end;
function TValue.TypeText:AnsiString;begin if ValueType<>nil then Result:=Name+': '+ValueType.TypeText else Result:=Name+': void';end;
constructor TVariable.CreateVariable(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:TType;ATag:Integer;APosition:TPoint);begin inherited CreateValue(AName,AFlags,AOwner,AType);Position:=APosition;if 4 in Flags then Tag:=ATag+1 else Tag:=ATag;end;
function TVariable.TypeText:AnsiString;begin if 4 in Flags then Result:='var 'else if 3 in Flags then Result:='const 'else Result:='';Result:=Result+inherited TypeText;end;
procedure TConstant.SetValue(const Value:Variant);
begin IntegerValue:=0;FloatValue:=0;BooleanValue:=False;TextValue:=Value;VariantValue:=Value;
if ValueType.Kind=2 then begin IntegerValue:=Value;FloatValue:=IntegerValue;BooleanValue:=IntegerValue<>0;end
else if ValueType.Kind=3 then begin FloatValue:=Value;IntegerValue:=Round(FloatValue);BooleanValue:=IntegerValue<>0;end
else if ValueType.Kind=5 then BooleanValue:=Value=True;end;
function TConstant.ValuePointer:Pointer;begin if ValueType.Kind=2 then Result:=@IntegerValue else if ValueType.Kind=3 then Result:=@FloatValue else if ValueType.Kind=5 then Result:=@BooleanValue else Result:=Pointer(TextValue);end;
function TConstant.ValueBits:LongWord;begin if ValueType.Kind=2 then Result:=LongWord(IntegerValue)else if ValueType.Kind=3 then Result:=PLongWord(@FloatValue)^else if ValueType.Kind=5 then Result:=Ord(BooleanValue)else Result:=LongWord(Pointer(TextValue));end;
function TConstant.TypeText:AnsiString;begin if ValueType<>nil then Result:='const '+Name+' '+TextValue+': '+ValueType.TypeText else Result:='const '+Name+' '+TextValue;end;
constructor TLabelType.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin AFlags:=AFlags+[3];LabelKind:=0;inherited Create(AName,AFlags,AOwner);end;
constructor TLabelType.CreateDefault(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin inherited CreateTyped(AName,AFlags,AOwner,0,1,0,nil);end;
function TLabelType.TypeText:AnsiString;begin Result:='Label '+Name;end;
constructor TFunction.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin inherited Create(AName,AFlags,AOwner);Arguments:=ListClass.Create(Self,True);end;
constructor TFunction.CreateFunction(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:TType;AParent:TBase;AKind:Byte);begin ReturnType:=AReturn;FunctionKind:=AKind;inherited CreateDefault(AName,AFlags,AOwner);if AParent<>nil then Attach(AParent);end;
destructor TFunction.Destroy;begin CleanFree(Arguments);inherited Destroy;end;
procedure TFunction.Notify(Code:Byte;Value:TBase);begin if not(15 in Flags)then begin if Value=ReturnType then ReturnType:=nil else if Value.IsVariable then Arguments.Remove(Value);inherited Notify(Code,Value);end;end;
function TFunction.Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;var V:TBase;begin case Category of ckAny,ckVariable:V:=Arguments.FindName(AName,True);else V:=nil;end;if V<>nil then Result:=V else Result:=BaseFind(AName,Category,LocalOnly);end;
function TFunction.ArgumentAt(Index:Integer):TVariable;begin RequireModel;Result:=TVariable(Arguments.Item(Index));end;
function TFunction.ArgumentCount:Integer;begin Result:=Arguments.Count;end;
function TFunction.ArgumentNamed(const AName:AnsiString):TVariable;begin Result:=TVariable(Arguments.FindName(AName,True));end;
function TFunction.TypeText:AnsiString;
var I:Integer;begin Result:='(';for I:=0 to ArgumentCount-1 do if I=ArgumentCount-1 then Result:=Result+ArgumentAt(I).TypeText else Result:=Result+ArgumentAt(I).TypeText+', ';Result:=Result+')';
case FunctionKind of 1:Result:='function '+Name+Result;2:Result:='procedure '+Name+Result;3:Result:='constructor '+Name+Result;4:Result:='destructor '+Name+Result;end;
if ReturnType<>nil then Result:=Result+':'+ReturnType.TypeText;end;
constructor TCompileType.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);begin Compiled:=nil;Members:=ListClass.Create(Self,True);inherited Create(AName,AFlags,AOwner);end;
constructor TCompileType.CreateFunction(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:TType;AKind:Byte);begin inherited CreateFunction(AName,AFlags,AOwner,AReturn,nil,AKind);end;
destructor TCompileType.Destroy;begin inherited Destroy;CleanFree(Members);SetCompiled(nil,nil);end;
procedure TCompileType.Notify(Code:Byte;Value:TBase);begin if not(15 in Flags)then begin if Value.IsVariable then Members.Remove(Value);inherited Notify(Code,Value);end;end;
function TCompileType.Find(const AName:AnsiString;Category:TCategory;LocalOnly:Boolean):Pointer;var V:TBase;begin if Category=ckAny then V:=Members.FindName(AName,True)else if Category=ckVariable then V:=Members.FindName(AName,True)else V:=nil;if V<>nil then Result:=V else Result:=inherited Find(AName,Category,LocalOnly);end;
procedure TCompileType.ResetCompilation;begin Flags:=(Flags+[0])-[1,2];SetCompiled(nil,nil);NativeSize:=0;end;
function TCompileType.MemberAt(Index:Integer):TBase;begin if(Index<0)or(Index>=MemberCount)then Result:=nil else Result:=TBase(Members.Get(Index));end;
function TCompileType.MemberCount:Integer;begin Result:=Members.Count;end;
end.
