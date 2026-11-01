program LifecycleChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3TypedState,C3TypedStateModels,C3TypedLifecycle,C3TypeDescriptors,C3TypedCallbacks;
const ExpectedMeasureLimit=6;
type
 TOwnedDescriptor=class(TDescriptor)
  Tag:Byte;Completions:Integer;
  function KindTag:Byte;override;
  procedure CompleteType;override;
  function Find(const AName:AnsiString;Category:Byte;Flags:Integer):Pointer;override;
 end;
 TOwnedDescriptorList=class(TDescriptorList)
  constructor CreateOwned;
  destructor Destroy;override;
 end;
var Checks,Allocations,Frees,ExecCalls,InitCalls,FinalCalls,PostCalls,Invocations:Integer;
 InitFunction,FinalFunction:C3TypedState.TNativeFunctionInfo;
 InitType,FinalType:Pointer;ThrowExecute:Boolean;LastArgs:TCallbackArguments;
 LastFunction:C3TypedState.TNativeFunctionInfo;PostName:AnsiString;PostData,PostOwner:Pointer;
 C:C3TypedStateModels.TOwnedContext;
procedure Check(V:Boolean);begin Inc(Checks);if not V then raise Exception.Create('Lifecycle check '+IntToStr(Checks));end;
function TOwnedDescriptor.KindTag:Byte;begin Result:=Tag;end;
procedure TOwnedDescriptor.CompleteType;begin Inc(Completions);Include(Flags,2);end;
function TOwnedDescriptor.Find(const AName:AnsiString;Category:Byte;Flags:Integer):Pointer;
begin Result:=FindStored(AName,Category,Flags<>0);end;
constructor TOwnedDescriptorList.CreateOwned;
begin inherited Create;GetMem(Data,32*SizeOf(Pointer));FillChar(Data^,32*SizeOf(Pointer),0);end;
destructor TOwnedDescriptorList.Destroy;begin FreeMem(Data);inherited;end;
function DescriptorModel(Operation:Integer;Instance:TObject;A:Pointer):Pointer;
var L:TDescriptorList;I,J:Integer;
begin Result:=nil;case Operation of
0:begin Check(PAnsiString(A)^<>'');end;
1:begin L:=TDescriptorList(Instance);Check(L.Count<32);L.Data[L.Count]:=TDescriptor(A);Inc(L.Count);end;
2:begin L:=TDescriptorList(Instance);for I:=0 to L.Count-1 do if L.Data[I]=A then begin for J:=I to L.Count-2 do L.Data[J]:=L.Data[J+1];Dec(L.Count);Break;end;end;
3:Include(TFunctionView(Instance).Flags,2);
else raise Exception.Create('Unexpected descriptor model');end;end;
function LifeModel(Operation:TLifeOperation;Instance,A,B:Pointer;N:Integer):Pointer;
begin Result:=nil;case Operation of
loInitializer:if Instance=InitType then Result:=InitFunction;
loFinalizer:if Instance=FinalType then Result:=FinalFunction;
loExecute:begin Check(N=0);Check(B<>nil);Check(PPointer(B)^<>nil);Inc(ExecCalls);
 if ThrowExecute then raise Exception.Create('Owned callback failure');
 if A=Pointer(1)then begin PInteger(PPointer(B)^)^:=17;Inc(InitCalls);end
 else if A=Pointer(2)then begin PInteger(PPointer(B)^)^:=-17;Inc(FinalCalls);end
 else if A=Pointer(3)then PAnsiString(PPointer(B)^)^:='initialized'
 else if A=Pointer(4)then PAnsiString(PPointer(B)^)^:=''
 else raise Exception.Create('Unexpected owned code marker');end;
loAllocate:begin Check(N>=0);GetMem(Result,N);if N>0 then FillChar(Result^,N,$A5);Inc(Allocations);end;
loFree:begin Check(A<>nil);FreeMem(A);Inc(Frees);end;
else raise Exception.Create('Unexpected life model');end;end;
procedure InvokeModel(Instance:TCallback;Func:C3TypedState.TNativeFunctionInfo;const Args:TCallbackArguments);
begin Inc(Invocations);LastFunction:=Func;LastArgs:=Args;if Cardinal(Args[0])>$10000 then PInteger(Args[0])^:=12345;end;
procedure PostModel(Data:Pointer;const Name:AnsiString;Owner:Pointer);
begin Inc(PostCalls);PostData:=Data;PostName:=Name;PostOwner:=Owner;end;
procedure Layouts;
var D:TDescriptor;L:TDescriptorList;F:TFunctionView;
begin D:=TDescriptor.Create;L:=TDescriptorList.Create;F:=TFunctionView.Create;
Check(Integer(@D.Name)-Integer(D)=4);Check(Integer(@D.Owner)-Integer(D)=8);Check(Integer(@D.Flags)-Integer(D)=$10);Check(SizeOf(D.Flags)=4);
Check(Integer(@D.Symbols)-Integer(D)=$18);Check(Integer(@D.Functions)-Integer(D)=$1C);Check(Integer(@D.Constants)-Integer(D)=$20);Check(Integer(@D.Types)-Integer(D)=$24);Check(Integer(@D.Kind)-Integer(D)=$2C);Check(Integer(@D.FunctionKind)-Integer(D)=$40);
Check(Integer(@L.Data)-Integer(L)=8);Check(Integer(@L.Count)-Integer(L)=$C);Check(Integer(@L.Owner)-Integer(L)=$20);Check(L.InstanceSize=36);
Check(Integer(@F.Flags)-Integer(F)=$10);Check(Integer(@F.Arguments)-Integer(F)=$38);Check(Integer(@F.ReturnType)-Integer(F)=$3C);Check(F.InstanceSize=64);
F.Free;L.Free;D.Free;end;
procedure Predicates;
var D,V:TOwnedDescriptor;Tag,Kind,I:Integer;Actual,Expected:array[0..21]of Boolean;
begin D:=TOwnedDescriptor.Create;V:=TOwnedDescriptor.Create;
Check(not TDescriptor(nil).IsClass);Check(not TDescriptor(nil).IsArray);Check(not TDescriptor(nil).IsValue);
for Tag:=0 to 8 do for Kind:=0 to 9 do begin D.Tag:=Tag;D.Kind:=Kind;V.Kind:=Kind;D.Symbols:=TDescriptorList(V);
Actual[0]:=D.IsVariable;Actual[1]:=D.IsFunction;Actual[2]:=D.IsConstant;Actual[3]:=D.IsParameter;Actual[4]:=D.IsValue;Actual[5]:=D.IsType;
Actual[6]:=D.IsClass;Actual[7]:=D.IsInteger;Actual[8]:=D.IsNumber;Actual[9]:=D.IsBoolean;Actual[10]:=D.IsString;Actual[11]:=D.IsFloat;Actual[12]:=D.IsArray;Actual[13]:=D.IsPointer;
Actual[14]:=D.HoldsArray;Actual[15]:=D.HoldsClass;Actual[16]:=D.HoldsString;Actual[17]:=D.HoldsNumber;Actual[18]:=D.HoldsBoolean;Actual[19]:=D.HoldsInteger;Actual[20]:=D.HoldsFloat;Actual[21]:=D.HoldsPointer;
FillChar(Expected,SizeOf(Expected),0);case Tag of
3:Expected[1]:=True;4:begin Expected[0]:=True;Expected[4]:=True;end;5:begin Expected[2]:=True;Expected[4]:=True;end;6:Expected[5]:=True;7:Expected[3]:=True;end;
if Tag=6 then case Kind of 7:Expected[6]:=True;2:begin Expected[7]:=True;Expected[8]:=True;end;3:begin Expected[8]:=True;Expected[11]:=True;end;5:Expected[9]:=True;4:Expected[10]:=True;6:Expected[12]:=True;1:Expected[13]:=True;end;
if(Tag=4)or(Tag=5)then case Kind of 6:Expected[14]:=True;7:Expected[15]:=True;4:Expected[16]:=True;2:begin Expected[17]:=True;Expected[19]:=True;end;3:begin Expected[17]:=True;Expected[20]:=True;end;5:Expected[18]:=True;1:Expected[21]:=True;end;
for I:=0 to High(Actual)do Check(Actual[I]=Expected[I]);
D.Symbols:=nil;Check(not D.HoldsArray);Check(not D.HoldsClass);Check(not D.HoldsString);Check(not D.HoldsNumber);Check(not D.HoldsBoolean);Check(not D.HoldsInteger);Check(not D.HoldsFloat);Check(not D.HoldsPointer);
end;V.Free;D.Free;end;
procedure ListsAndSchemas;
var Root,Child,A,B,F,G:TOwnedDescriptor;L,Symbols,Functions,Constants,Types:TOwnedDescriptorList;I:Integer;FV:TFunctionView;
begin Root:=TOwnedDescriptor.Create;Child:=TOwnedDescriptor.Create;A:=TOwnedDescriptor.Create;B:=TOwnedDescriptor.Create;F:=TOwnedDescriptor.Create;G:=TOwnedDescriptor.Create;
L:=TOwnedDescriptorList.CreateOwned;Symbols:=TOwnedDescriptorList.CreateOwned;Functions:=TOwnedDescriptorList.CreateOwned;Constants:=TOwnedDescriptorList.CreateOwned;Types:=TOwnedDescriptorList.CreateOwned;
A.Name:='slot';B.Name:='SLOT';A.Owner:=Root;B.Owner:=Child;L.Owner:=Root;L.Add(A);L.Add(B);
Check(L.NameIndex('slot')=0);Check(L.NameIndex('missing')=-1);Check(L.FindName('slot',True)=B);Check(L.FindName('slot',False)=A);Check(L.FindName('absent',True)=nil);Check(L.Item(-1)=nil);Check(L.Item(2)=nil);Check(L.Item(0)=A);L.Put(0,B);Check(L.Item(0)=B);L.Put(0,A);
Root.Tag:=6;Root.Name:='root';Root.Symbols:=Symbols;Root.Functions:=Functions;Root.Constants:=Constants;Root.Types:=Types;
F.Name:='root';F.FunctionKind:=3;G.Name:='destroy';G.FunctionKind:=4;
Root.AddSymbol(A);Root.AddFunction(F);Root.AddFunction(G);Root.AddConstant(B);Root.AddType(A);
Check(Root.FunctionAt(-1)=nil);Check(Root.FunctionAt(2)=nil);Check(Root.FunctionAt(0)=F);Check(Root.SymbolAt(0)=A);Check(Root.ConstantAt(0)=B);Check(Root.TypeAt(0)=A);Check(Root.TypeNameIndex('slot')=0);
Check(Root.FindInitializer('ROOT')=F);Check(Root.Initializer=F);Check(Root.Finalizer=G);Check(Root.FindFinalizer('DESTROY')=G);Check(Root.FindInitializer('missing')=nil);Check(Root.FindFinalizer('missing')=nil);
Symbols.Add(F);Check(Root.FindStored('slot',0,False)=A);Check(Root.FunctionNamed('root')=F);Check(Root.ConstantNamed('slot')=B);Check(FindAny(Root,'slot')=A);Check(FindLocal(Root,'slot')=A);Symbols.Remove(F);
Child.Tag:=6;Child.Name:='child';Child.Owner:=Root;Child.Symbols:=TOwnedDescriptorList.CreateOwned;Child.Functions:=TOwnedDescriptorList.CreateOwned;Child.Constants:=TOwnedDescriptorList.CreateOwned;Child.Types:=TOwnedDescriptorList.CreateOwned;
Symbols.Add(F);Check(Child.FindStored('root',3,False)=F);Symbols.Remove(F);Check(Child.FindParent('child',6,False)=Child);Check(Child.FindStored('missing',0,False)=nil);Check(Child.LocalFunction('root')=nil);
Check(not(2 in Root.Flags));Root.CompleteMembers;Check(2 in Root.Flags);Check(A.Completions=2);Check(B.Completions=1);Check(F.Completions=1);Check(G.Completions=1);Root.CompleteMembers;Check(A.Completions=2);
Root.RemoveType(A);Root.RemoveConstant(B);Root.RemoveFunction(F);Root.RemoveSymbol(A);Check(Types.Count=0);Check(Constants.Count=0);Check(Functions.Count=1);Check(Symbols.Count=0);
FV:=TFunctionView.Create;FV.Arguments:=L;FV.ReturnType:=F;Check(FV.ArgumentCount=2);FV.CompleteArguments;Check(2 in FV.Flags);Check(A.Completions=3);Check(B.Completions=2);Check(F.Completions=2);FV.CompleteArguments;Check(A.Completions=3);FV.Free;
Child.Symbols.Free;Child.Functions.Free;Child.Constants.Free;Child.Types.Free;Child.Free;Root.Free;A.Free;B.Free;F.Free;G.Free;L.Free;Symbols.Free;Functions.Free;Constants.Free;Types.Free;
end;
procedure Life;
var V,Inner,Outer,RecordType,Str:TOwnedType;A:array[0..7]of Integer;S:AnsiString;I,J,Before:Integer;P:Pointer;
begin V:=TOwnedType.CreateOwned(2,4,'integer');Inner:=TOwnedType.CreateOwned(6,8,'pair');Inner.Element:=V;Outer:=TOwnedType.CreateOwned(6,32,'nested');Outer.Element:=Inner;
InitType:=V;FinalType:=V;InitFunction.Code:=Pointer(1);FinalFunction.Code:=Pointer(2);
for J:=0 to 31 do begin FillChar(A,SizeOf(A),0);C3TypedLifecycle.TContext(C).InitializeValue(TLifeType(Outer),@A);for I:=0 to 7 do Check(A[I]=17);C3TypedLifecycle.TContext(C).FinalizeValue(TLifeType(Outer),@A);for I:=0 to 7 do Check(A[I]=-17);end;
RecordType:=TOwnedType.CreateOwned(7,12,'record');RecordType.AddMember('number',V,4);FillChar(A,SizeOf(A),$A5);C3TypedLifecycle.TContext(C).InitializeValue(TLifeType(RecordType),@A);Check(A[0]=Integer($A5A5A5A5));Check(A[1]=17);Check(A[2]=Integer($A5A5A5A5));C3TypedLifecycle.TContext(C).FinalizeValue(TLifeType(RecordType),@A);Check(A[1]=-17);
Str:=TOwnedType.CreateOwned(4,4,'string');InitType:=Str;FinalType:=Str;InitFunction.Code:=Pointer(3);FinalFunction.Code:=Pointer(4);S:='old';C3TypedLifecycle.TContext(C).InitializeValue(TLifeType(Str),@S);Check(S='initialized');C3TypedLifecycle.TContext(C).FinalizeValue(TLifeType(Str),@S);Check(S='');
InitType:=V;FinalType:=V;InitFunction.Code:=Pointer(1);FinalFunction.Code:=Pointer(2);
for I:=0 to 3 do begin P:=nil;AllocateValue(C3TypedLifecycle.TContext(C),TLifeType(V),P,(I and 1)<>0,(I and 2)<>0);Check(P<>nil);if(I and 2)<>0 then Check(PInteger(P)^=17)else if(I and 1)<>0 then Check(PInteger(P)^=0)else Check(PInteger(P)^=Integer($A5A5A5A5));C3TypedLifecycle.TContext(C).ReleaseValue(TLifeType(V),P,True);Check(P=nil);end;
Before:=Frees;P:=nil;C3TypedLifecycle.TContext(C).ReleaseValue(TLifeType(V),P,True);Check(Frees=Before);P:=Pointer(123);AllocateValue(C3TypedLifecycle.TContext(C),nil,P,True,True);Check(P=Pointer(123));
C3TypedLifecycle.TContext(C).InitializeValue(nil,@A);C3TypedLifecycle.TContext(C).InitializeValue(TLifeType(V),nil);C3TypedLifecycle.TContext(C).FinalizeValue(nil,@A);
ThrowExecute:=True;J:=0;try C3TypedLifecycle.TContext(C).InitializeValue(TLifeType(V),@A);except on E:Exception do J:=1;end;Check(J=1);ThrowExecute:=False;C3TypedLifecycle.TContext(C).InitializeValue(TLifeType(V),@A);Check(A[0]=17);
TOwnedTable(C.Types).Items.Add(V);TOwnedTable(C.Types).Items.Add(Inner);TOwnedTable(C.Types).Items.Add(Outer);V.Flags:=4;PrepareTypes(C3TypedLifecycle.TContext(C));Check(V.Completed=0);Check(Inner.Completed=1);Check(Outer.Completed=1);TOwnedTable(C.Types).Items.Clear;
Str.Free;RecordType.Free;Outer.Free;Inner.Free;V.Free;Check(Allocations=Frees);end;
procedure Callbacks;
var CB:TCallback;F:TOwnedFunction;I,Before:Integer;D,Owner,Value,DestType,SourceType,Mode:Pointer;Name:AnsiString;
begin CB:=TCallback.Create;D:=Pointer(100);Owner:=Pointer(200);Value:=Pointer(300);DestType:=Pointer(400);SourceType:=Pointer(500);Mode:=Pointer(600);Name:='state';
for I:=0 to 9 do begin F:=TOwnedFunction.CreateOwned(I,nil);F.Code:=Pointer(1);CB.WriteFunc:=F;CB.ReadFunc:=F;CB.MeasureFunc:=F;CB.SeekFunc:=F;CB.PostFunc:=nil;
Before:=Invocations;CB.WriteData(TStream(700),D,@Name,Owner,C3TypedState.TTypeView(Value));Check(Invocations=Before+Ord(I<6));if I<6 then begin Check(LastFunction=F);Check(LastArgs[0]=Pointer(700));Check(LastArgs[1]=D);Check(LastArgs[2]=@Name);Check(LastArgs[3]=Owner);Check(LastArgs[4]=Value);Check(LastArgs[5]=nil);Check(LastArgs[6]=nil);end;
Before:=Invocations;CB.ReadData(TStream(700),D,@Name,Owner,C3TypedState.TTypeView(DestType),C3TypedState.TTypeView(SourceType),Mode);Check(Invocations=Before+Ord(I<8));if I<8 then begin Check(LastArgs[1]=D);Check(LastArgs[2]=@Name);Check(LastArgs[3]=Owner);Check(LastArgs[4]=DestType);Check(LastArgs[5]=SourceType);Check(LastArgs[6]=Mode);end;
Before:=Invocations;if I<ExpectedMeasureLimit then Check(CB.Measure(D,@Name,Owner,C3TypedState.TTypeView(Value))=12345)else Check(CB.Measure(D,@Name,Owner,C3TypedState.TTypeView(Value))=0);Check(Invocations=Before+Ord(I<ExpectedMeasureLimit));
Before:=Invocations;CB.SkipData(TStream(700),@Name,Owner,C3TypedState.TTypeView(Value));Check(Invocations=Before+Ord(I<5));if I<5 then begin Check(LastArgs[1]=@Name);Check(LastArgs[2]=Owner);Check(LastArgs[3]=Value);Check(LastArgs[4]=nil);Check(LastArgs[5]=nil);Check(LastArgs[6]=nil);end;
CB.PostFunc:=F;CB.ReadFunc:=nil;Before:=PostCalls;CB.ReadData(nil,D,@Name,Owner,nil,nil,nil);Check(PostCalls=Before+Ord(I<4));if I<4 then begin Check(PostName=Name);Check(PostData=D);Check(PostOwner=Owner);end;
F.Code:=nil;CB.WriteFunc:=F;CB.ReadFunc:=F;CB.MeasureFunc:=F;CB.SeekFunc:=F;Before:=Invocations;CB.WriteData(nil,nil,nil,nil,nil);CB.ReadData(nil,nil,nil,nil,nil,nil,nil);Check(CB.Measure(nil,nil,nil,nil)=0);CB.SkipData(nil,nil,nil,nil);Check(Invocations=Before);F.Free;
end;CB.WriteFunc:=nil;CB.ReadFunc:=nil;CB.MeasureFunc:=nil;CB.SeekFunc:=nil;CB.PostFunc:=nil;Check(CB.Measure(nil,nil,nil,nil)=0);CB.Free;end;
begin
try
C3TypedStateModels.Enable;DescriptorModels:=True;DescriptorHook:=DescriptorModel;LifeModels:=True;LifeHook:=LifeModel;CallbackModels:=True;InvokeHook:=InvokeModel;PostHook:=PostModel;
C:=C3TypedStateModels.TOwnedContext.CreateOwned;InitFunction:=C3TypedState.TNativeFunctionInfo.Create;FinalFunction:=C3TypedState.TNativeFunctionInfo.Create;
Layouts;Predicates;ListsAndSchemas;Life;Callbacks;
WriteLn('model groups ',LifeModelCalls,' ',DescriptorModelCalls,' ',CallbackModelCalls,' ',C3TypedState.ModelCalls);
Check(LifeModelCalls>500);Check(DescriptorModelCalls>10);Check(CallbackModelCalls>10);Check(C3TypedState.ModelCalls>0);
FinalFunction.Free;InitFunction.Free;C.Free;C3TypedStateModels.Disable;
WriteLn('checks ',Checks,' models ',LifeModelCalls+DescriptorModelCalls+CallbackModelCalls+C3TypedState.ModelCalls);
except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
