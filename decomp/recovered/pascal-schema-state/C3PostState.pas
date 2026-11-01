unit C3PostState;
interface
uses Classes,SysUtils,C3TypedState,C3TypedCallbacks;
type
 TPostInfo=class
  Data:Pointer;Name:AnsiString;Owner:Pointer;
 end;
 TObjects=array[0..$FFFFFF]of TObject;PObjects=^TObjects;
 TListView=class
  References:Integer;Data:PObjects;Count,Capacity,Growth:Integer;OwnsObjects:Boolean;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;procedure V44;virtual;abstract;procedure V48;virtual;abstract;procedure Clean;virtual;
  constructor Create;destructor Destroy;override;function Add(Value:TObject):Integer;
 end;
 TCallback=class
  Pending:TListView;TypeName:AnsiString;ValueType:TTypeView;
  WriteName,ReadName,MeasureName,PostName,SeekName:AnsiString;
  WriteFunc,ReadFunc,MeasureFunc,PostFunc,SeekFunc:TNativeFunctionInfo;SkipFields:Boolean;
  procedure Invoke(Func:TNativeFunctionInfo;Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6:Pointer);
  constructor Create;
  destructor Destroy;override;
  procedure QueuePost(Data:Pointer;const Name:AnsiString;Owner:Pointer);
  procedure ReleasePost(Index:Integer);procedure FinishPost;
 end;
 TCallbackList=class(TListView)
  constructor Create;function AddCallback:TCallback;
 end;
 TContext=class(C3TypedState.TContext)
  function EnsureCallbacks:TCallbackList;
  procedure ClearCallbacks;procedure ReleaseCallbacks;
 end;
 TPostClass=class of TPostInfo;TListClass=class of TListView;
 TCallbackClass=class of TCallback;TCallbackListClass=class of TCallbackList;
var PostClass:TPostClass;ListClass:TListClass;CallbackClass:TCallbackClass;CallbackListClass:TCallbackListClass;
procedure InvokePost(Callback:TCallback;Func:TNativeFunctionInfo;Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6:Pointer);
type TPostArguments=array[0..6]of Pointer;
TPostInvokeHook=procedure(Callback:TCallback;Func:TNativeFunctionInfo;const Args:TPostArguments);
var PostModels:Boolean=False;PostInvokeHook:TPostInvokeHook;PostModelCalls,ListsCreated,ListsDestroyed:Integer;
implementation
procedure Boundary;begin raise Exception.Create('Retained native post-state service');end;
procedure RequireModel;begin if not PostModels then Boundary;Inc(PostModelCalls);end;
procedure InvokePost(Callback:TCallback;Func:TNativeFunctionInfo;Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6:Pointer);
var Args:TPostArguments;begin RequireModel;if not Assigned(PostInvokeHook)then Boundary;Args[0]:=Arg0;Args[1]:=Arg1;Args[2]:=Arg2;Args[3]:=Arg3;Args[4]:=Arg4;Args[5]:=Arg5;Args[6]:=Arg6;PostInvokeHook(Callback,Func,Args);end;
constructor TListView.Create;begin RequireModel;inherited Create;Capacity:=256;Growth:=16;OwnsObjects:=True;GetMem(Data,Capacity*4);FillChar(Data^,Capacity*4,0);Inc(ListsCreated);end;
destructor TListView.Destroy;begin RequireModel;if OwnsObjects then Clean;FreeMem(Data);Inc(ListsDestroyed);inherited;end;
destructor TCallback.Destroy;begin RequireModel;Pending.Clean;Pending.Free;inherited;end;
procedure TCallback.Invoke(Func:TNativeFunctionInfo;Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6:Pointer);begin InvokePost(Self,Func,Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6);end;
function TListView.Add(Value:TObject):Integer;begin RequireModel;if Count>=Capacity then raise Exception.Create('Owned post fixture capacity');Result:=Count;Data[Count]:=Value;Inc(Count);end;
procedure TListView.Clean;var I:Integer;begin RequireModel;for I:=Count-1 downto 0 do Data[I].Free;Count:=0;end;
constructor TCallback.Create;begin Pending:=ListClass.Create;Pending.OwnsObjects:=False;end;
procedure TCallback.QueuePost(Data:Pointer;const Name:AnsiString;Owner:Pointer);
var Item:TPostInfo;begin Item:=PostClass.Create;Item.Data:=Data;Item.Name:=Name;Item.Owner:=Owner;Pending.Add(Item);end;
procedure TCallback.ReleasePost(Index:Integer);
var Item:TPostInfo;Data,Name,Owner:Pointer;
begin if(Index>=0)and(Index<Pending.Count)and(PostFunc<>nil)and(PostFunc.Code<>nil)and(PostFunc.ArgumentCount<4)then begin Item:=TPostInfo(Pending.Data[Index]);Data:=Item.Data;Name:=@Item.Name;Owner:=Item.Owner;InvokePost(Self,PostFunc,Data,Name,Owner,nil,nil,nil,nil);end;end;
procedure TCallback.FinishPost;begin Pending.Clean;end;
constructor TCallbackList.Create;begin inherited Create;OwnsObjects:=False;end;
function TCallbackList.AddCallback:TCallback;begin Result:=CallbackClass.Create;Add(Result);end;
function TContext.EnsureCallbacks:TCallbackList;
begin if Callbacks=nil then Callbacks:=TCallbackTable(CallbackListClass.Create);Result:=TCallbackList(Callbacks);end;
procedure TContext.ClearCallbacks;begin if Callbacks<>nil then TListView(Callbacks).Clean;end;
procedure TContext.ReleaseCallbacks;begin ClearCallbacks;FreeAndNil(Callbacks);end;
end.
