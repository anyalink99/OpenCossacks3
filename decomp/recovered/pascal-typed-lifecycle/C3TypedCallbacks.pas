unit C3TypedCallbacks;
interface
uses Classes,SysUtils,C3TypedState;
type
 TCallback=class(TSizeCallback)
  procedure Invoke(Func:TNativeFunctionInfo;Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6:Pointer);
  procedure QueuePost(Data:Pointer;const Name:AnsiString;Owner:Pointer);
  procedure WriteData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView);
  procedure ReadData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;DestType,SourceType:TTypeView;Mode:Pointer);
  function Measure(Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView):Integer;
  procedure SkipData(Stream:TStream;Name:Pointer;Owner:Pointer;Value:TTypeView);
 end;
type TCallbackArguments=array[0..6]of Pointer;
TInvokeHook=procedure(Instance:TCallback;Func:TNativeFunctionInfo;const Args:TCallbackArguments);
TPostHook=procedure(Data:Pointer;const Name:AnsiString;Owner:Pointer);
var InvokeHook:TInvokeHook;PostHook:TPostHook;CallbackModels:Boolean=False;CallbackModelCalls:Integer;
implementation
procedure Boundary;begin raise Exception.Create('Retained dynamic script invocation boundary');end;
procedure TCallback.Invoke(Func:TNativeFunctionInfo;Arg0,Arg1,Arg2,Arg3,Arg4,Arg5,Arg6:Pointer);
var Args:TCallbackArguments;begin if not CallbackModels or not Assigned(InvokeHook)then Boundary;Inc(CallbackModelCalls);
Args[0]:=Arg0;Args[1]:=Arg1;Args[2]:=Arg2;Args[3]:=Arg3;Args[4]:=Arg4;Args[5]:=Arg5;Args[6]:=Arg6;InvokeHook(Self,Func,Args);end;
procedure TCallback.QueuePost(Data:Pointer;const Name:AnsiString;Owner:Pointer);begin if not CallbackModels or not Assigned(PostHook)then Boundary;Inc(CallbackModelCalls);PostHook(Data,Name,Owner);end;
procedure TCallback.WriteData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView);
begin if(WriteFunc<>nil)and(WriteFunc.Code<>nil)and(WriteFunc.ArgumentCount<6)then Invoke(WriteFunc,Stream,Data,Name,Owner,Value,nil,nil);end;
procedure TCallback.ReadData(Stream:TStream;Data:Pointer;Name:Pointer;Owner:Pointer;DestType,SourceType:TTypeView;Mode:Pointer);
begin if(ReadFunc<>nil)and(ReadFunc.Code<>nil)and(ReadFunc.ArgumentCount<8)then Invoke(ReadFunc,Stream,Data,Name,Owner,DestType,SourceType,Mode);
if(PostFunc<>nil)and(PostFunc.Code<>nil)and(PostFunc.ArgumentCount<4)then QueuePost(Data,PAnsiString(Name)^,Owner);end;
function TCallback.Measure(Data:Pointer;Name:Pointer;Owner:Pointer;Value:TTypeView):Integer;
var Measured:Integer;begin if(MeasureFunc<>nil)and(MeasureFunc.Code<>nil)and(MeasureFunc.ArgumentCount<6)then begin Invoke(MeasureFunc,@Measured,Data,Name,Owner,Value,nil,nil);Result:=Measured;end else Result:=0;end;
procedure TCallback.SkipData(Stream:TStream;Name:Pointer;Owner:Pointer;Value:TTypeView);
begin if(SeekFunc<>nil)and(SeekFunc.Code<>nil)and(SeekFunc.ArgumentCount<5)then Invoke(SeekFunc,Stream,Name,Owner,Value,nil,nil,nil);end;
end.
