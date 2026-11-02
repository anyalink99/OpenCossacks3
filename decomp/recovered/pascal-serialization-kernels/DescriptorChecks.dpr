program DescriptorChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,Types,C3DescriptorCore;
type
 TOwnedList=class(C3DescriptorCore.TList)
 procedure Clear;override;destructor Destroy;override;
 end;
 TOwnedCompile=class(TCompileType)
 procedure SetCompiled(A,B:Pointer);override;
 end;
 TOwnedVariable=class(TVariable)
 function KindTag:Byte;override;
 end;
var Checks,ListsCreated,ListsDestroyed:Integer;
procedure Check(V:Boolean);begin Inc(Checks);if not V then raise Exception.Create('Descriptor check '+IntToStr(Checks));end;
procedure TOwnedList.Clear;begin Count:=0;end;
destructor TOwnedList.Destroy;begin Inc(ListsDestroyed);Clean;ReallocMem(Data,0);inherited;end;
procedure TOwnedCompile.SetCompiled(A,B:Pointer);begin Check(B=nil);Compiled:=A;end;
function TOwnedVariable.KindTag:Byte;begin Result:=4;end;
procedure Construction;
var I,J:Integer;Owner:TValue;T:TType;F:TFunction;U:TUnitType;V:TOwnedVariable;C:TOwnedCompile;K:TConstant;S:AnsiString;
begin Owner:=TOwnedVariable.CreateValue('owner',[],nil,nil);
for I:=0 to 31 do begin T:=TType.CreateTyped('integer',[0,4],Owner,4,4,2,nil);Check(T.Name='integer');Check(T.Owner=Owner);Check(T.DeclaredSize=4);Check(T.Width=4);Check(T.Kind=2);Check(T.Data=nil);Check(T.TypeText='integer');Check(T.Symbols.Owner=T);Check(T.Functions.Owner=T);Check(T.Constants.Owner=T);Check(T.Types.Owner=T);
V:=TOwnedVariable.CreateValue('value',[],Owner,T);V.Flags:=[4];Check(V.TypeText='var value: integer');V.Flags:=[3];Check(V.TypeText='const value: integer');V.Flags:=[];Check(V.TypeText='value: integer');V.ValueType:=nil;Check(V.TypeText='value: void');V.ValueType:=T;
K:=TConstant.CreateValue('answer',[],Owner,T);K.TextValue:='42';Check(K.TypeText='const answer 42: integer');K.IntegerValue:=42;Check(PInteger(K.ValuePointer)^=42);Check(K.ValueBits=42);T.Kind:=3;K.FloatValue:=1.25;Check(K.ValuePointer=@K.FloatValue);Check(K.ValueBits=PLongWord(@K.FloatValue)^);T.Kind:=5;K.BooleanValue:=True;Check(K.ValuePointer=@K.BooleanValue);Check(K.ValueBits=1);T.Kind:=4;Check(K.ValuePointer=Pointer(K.TextValue));Check(K.ValueBits=LongWord(Pointer(K.TextValue)));K.ValueType:=nil;Check(K.TypeText='const answer 42');K.Free;T.Kind:=2;
U:=TUnitType.Create('unit',[],Owner);U.Variables.Add(V);Check(U.VariableAt(-1)=nil);Check(U.VariableAt(1)=nil);Check(U.VariableAt(0)=V);U.Notify(0,V);Check(U.Variables.Count=0);U.Free;
U:=TUnitType.CreateDefault('default',Owner);Check(U.Name='default');Check(U.Flags=[1,7,8]);Check(U.Kind=0);Check(U.Width=0);Check(U.DeclaredSize=0);U.Free;
F:=TFunction.Create('call',[],Owner);Check(3 in F.Flags);Check(F.LabelKind=0);F.Arguments.Add(V);V.Owner:=F;F.ReturnType:=T;for J:=1 to 4 do begin F.FunctionKind:=J;S:=F.TypeText;Check(Pos('call(value: integer):integer',S)>0);end;Check(F.ArgumentNamed('value')=V);F.Notify(0,T);Check(F.ReturnType=nil);F.Notify(0,V);Check(F.Arguments.Count=0);F.Free;V.Owner:=Owner;
C:=TOwnedCompile.Create('compiled',[],Owner);C.CompiledText:='compiled-'+IntToStr(I);S:=C.CompiledText;C.Flags:=[1,2,5];C.Compiled:=Pointer(44);C.NativeSize:=8;C.ResetCompilation;Check(C.Compiled=nil);Check(C.Flags=[0,5]);Check(C.NativeSize=0);C.Members.Add(V);Check(C.MemberAt(-1)=nil);Check(C.MemberAt(1)=nil);Check(C.MemberAt(0)=V);C.Notify(0,V);Check(C.Members.Count=0);C.Free;Check(S='compiled-'+IntToStr(I));
T.Flags:=[];T.Notify(0,Owner);Check(T.Owner=nil);T.Free;V.Free;
end;Owner.Free;
end;
procedure Ownership;
var Owner,Foreign:TValue;A,B:TOwnedVariable;L:TOwnedList;
begin Owner:=TOwnedVariable.CreateValue('owner',[],nil,nil);Foreign:=TValue.Create('foreign',[],nil);L:=TOwnedList.Create(Owner,True);A:=TOwnedVariable.CreateValue('owned',[],Owner,nil);B:=TOwnedVariable.CreateValue('borrowed',[],Foreign,nil);L.Add(A);L.Add(B);L.Add(nil);L.Clean;Check(L.Count=0);Check(B.Name='borrowed');B.Free;L.Free;Owner.Free;Foreign.Free;end;
begin try DescriptorModels:=True;ListClass:=TOwnedList;Check(TCompileType.InstanceSize=96);Construction;Ownership;DescriptorModels:=False;WriteLn('checks ',Checks,' model_calls ',DescriptorModelCalls);except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;end.
