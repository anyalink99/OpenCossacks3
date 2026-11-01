unit C3TypedLifecycle;
interface
uses Classes,SysUtils,C3TypedState,C3StateWire,C3TypeDescriptors;
type
 TTypeView=C3TypedState.TTypeView;
 TVariableView=C3TypedState.TVariableView;
 TNativeFunctionInfo=C3TypedState.TNativeFunctionInfo;
 TLifeType=class(TTypeView)
  function IsClass:Boolean;function IsArray:Boolean;
  function Initializer:TNativeFunctionInfo;function Finalizer:TNativeFunctionInfo;
 end;
 TContext=class(C3TypedState.TContext)
  procedure InitializeValue(Value:TLifeType;Data:Pointer);
  procedure FinalizeValue(Value:TLifeType;Data:Pointer);
  procedure ReleaseValue(Value:TLifeType;var Data:Pointer;Finalize:Boolean);
 end;
procedure ExecuteCallback(Code:Pointer;const Args:array of Pointer);
function AllocateBlock(Size:Integer):Pointer;
procedure FreeBlock(Data:Pointer);
procedure AllocateValue(Context:TContext;Value:TLifeType;var Data:Pointer;Zero,Initialize:Boolean);
procedure PrepareTypes(Context:TContext);
type TLifeOperation=(loInitializer,loFinalizer,loExecute,loAllocate,loFree);
TLifeHook=function(Operation:TLifeOperation;Instance,A,B:Pointer;N:Integer):Pointer;
var LifeHook:TLifeHook;LifeModels:Boolean=False;LifeModelCalls:Integer;
implementation
procedure Boundary;begin raise Exception.Create('Retained typed lifecycle native boundary');end;
function Model(Operation:TLifeOperation;Instance,A,B:Pointer;N:Integer):Pointer;
begin if not LifeModels or not Assigned(LifeHook)then Boundary;Inc(LifeModelCalls);Result:=LifeHook(Operation,Instance,A,B,N);end;
function TLifeType.IsClass:Boolean;begin if not LifeModels then Boundary;Result:=TDescriptor(Self).IsClass;end;
function TLifeType.IsArray:Boolean;begin if not LifeModels then Boundary;Result:=TDescriptor(Self).IsArray;end;
function TLifeType.Initializer:TNativeFunctionInfo;begin Result:=TNativeFunctionInfo(Model(loInitializer,Self,nil,nil,0));end;
function TLifeType.Finalizer:TNativeFunctionInfo;begin Result:=TNativeFunctionInfo(Model(loFinalizer,Self,nil,nil,0));end;
procedure ExecuteCallback(Code:Pointer;const Args:array of Pointer);begin if Length(Args)=0 then Model(loExecute,nil,Code,nil,-1)else Model(loExecute,nil,Code,@Args[0],High(Args));end;
function AllocateBlock(Size:Integer):Pointer;begin Result:=Model(loAllocate,nil,nil,nil,Size);end;
procedure FreeBlock(Data:Pointer);begin Model(loFree,nil,Data,nil,0);end;
procedure TContext.InitializeValue(Value:TLifeType;Data:Pointer);
var F:TNativeFunctionInfo;ItemType:TLifeType;I:Integer;M:TVariableView;Args:array of Pointer;
begin if(Data<>nil)and(Value<>nil)then begin
 F:=Value.Initializer;
 if(F<>nil)or Value.IsClass then begin
  if(F<>nil)and(F.Code<>nil)then begin SetLength(Args,1);Args[0]:=Data;ExecuteCallback(F.Code,Args);end;
  if Value.IsClass then for I:=0 to Value.MemberCount-1 do begin
   M:=Value.Member(I);ItemType:=TLifeType(M.ValueType);
   if ItemType.IsClass or ItemType.IsArray or(ItemType.Initializer<>nil)then
    InitializeValue(ItemType,Pointer(Integer(Data)+Integer(M.Data)));
  end;
 end else if Value.IsArray then begin
  ItemType:=Value;while ItemType.IsArray do ItemType:=TLifeType(ItemType.Element);
  if(ItemType.Initializer<>nil)or ItemType.IsClass then
   for I:=0 to Value.Size div ItemType.Size-1 do InitializeValue(ItemType,Pointer(Integer(Data)+I*ItemType.Size));
 end;
end;end;
procedure TContext.FinalizeValue(Value:TLifeType;Data:Pointer);
var F:TNativeFunctionInfo;ItemType:TLifeType;I:Integer;M:TVariableView;Args:array of Pointer;
begin if(Data<>nil)and(Value<>nil)then begin
 F:=Value.Finalizer;
 if(F<>nil)or Value.IsClass then begin
  if(F<>nil)and(F.Code<>nil)then begin SetLength(Args,1);Args[0]:=Data;ExecuteCallback(F.Code,Args);end;
  if Value.IsClass then for I:=0 to Value.MemberCount-1 do begin
   M:=Value.Member(I);ItemType:=TLifeType(M.ValueType);
   if ItemType.IsClass or ItemType.IsArray or(ItemType.Finalizer<>nil)then
    FinalizeValue(ItemType,Pointer(Integer(Data)+Integer(M.Data)));
  end;
 end else if Value.IsArray then begin
  ItemType:=Value;while ItemType.IsArray do ItemType:=TLifeType(ItemType.Element);
  if(ItemType.Finalizer<>nil)or ItemType.IsClass then
   for I:=0 to Value.Size div ItemType.Size-1 do FinalizeValue(ItemType,Pointer(Integer(Data)+I*ItemType.Size));
 end;
end;end;

procedure AllocateValue(Context:TContext;Value:TLifeType;var Data:Pointer;Zero,Initialize:Boolean);
begin if Value<>nil then begin Data:=AllocateBlock(Value.Size);if Zero then FillChar(Data^,Value.Size,0);if Initialize then Context.InitializeValue(Value,Data);end;end;
procedure TContext.ReleaseValue(Value:TLifeType;var Data:Pointer;Finalize:Boolean);
begin if Finalize then FinalizeValue(Value,Data);if Data<>nil then FreeBlock(Data);Data:=nil;end;
procedure PrepareTypes(Context:TContext);var I:Integer;V:TDescriptor;
begin if Context.Types<>nil then for I:=Context.Types.Count-1 downto 0 do begin V:=TDescriptor(Context.TypeAt(I));if not(2 in V.Flags)then V.CompleteType;end;end;
end.
