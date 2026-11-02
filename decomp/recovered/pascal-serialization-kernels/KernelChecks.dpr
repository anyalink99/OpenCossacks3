program KernelChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3TypedState,C3TypedStateModels,C3StateWire,C3ValueTransfer,C3KnownLoad;
const ExpectedArrayCallbacks=True;
type TPayload=record Number:Integer;Text:AnsiString;end;
var Checks:Integer;Owned:TList;C:TOwnedContext;IntType,StringType,SkipType,PayloadType:TOwnedType;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Kernel fixture '+IntToStr(Checks));end;
function NewType(Kind:Byte;Bytes:Integer;const Name:AnsiString):TOwnedType;
begin Result:=TOwnedType.CreateOwned(Kind,Bytes,Name);Owned.Add(Result);end;
function NewArray(Element:C3TypedState.TTypeView;Count:Integer;const Name:AnsiString):TOwnedType;
begin Result:=NewType(6,Element.Size*Count,Name);Result.Low:=0;Result.High:=Count-1;Result.Element:=Element;end;
procedure CopyData(A,B:TOwnedType;Source,Dest:Pointer;Compatible:Boolean);
begin C3ValueTransfer.CopyValue(C3ValueTransfer.TContext(C),C3ValueTransfer.TTypeView(A),C3ValueTransfer.TTypeView(B),Source,Dest,Compatible);end;
procedure ReadKnown(Stream:TStream;Value:TOwnedType;Dest:Pointer;UseCallback:Boolean);
begin C3KnownLoad.TContext(C).LoadKnown(Stream,Value,Dest,'fixture',C,UseCallback);end;
procedure Transfers;
var I,J,N:Integer;A,B:array[0..31]of Integer;SA,SB:array[0..7]of AnsiString;X,Y:TPayload;AT,BT,ST,Other,Reordered:TOwnedType;
begin
for N:=1 to 32 do begin AT:=NewArray(IntType,N,'array-'+IntToStr(N));for I:=0 to 31 do begin A[I]:=N*100+I;B[I]:=-9;end;CopyData(AT,AT,@A,@B,True);for I:=0 to 31 do if I<N then Check(B[I]=A[I])else Check(B[I]=-9);
for J:=1 to N do begin BT:=NewArray(IntType,J,'destination-'+IntToStr(J));for I:=0 to 31 do B[I]:=-7;CopyData(AT,BT,@A,@B,False);for I:=0 to 31 do if I<J then Check(B[I]=A[I])else Check(B[I]=-7);end;end;
ST:=NewArray(StringType,8,'strings');for I:=0 to 7 do begin SA[I]:='managed-'+IntToStr(I);SB[I]:='previous';end;CopyData(ST,ST,@SA,@SB,True);for I:=0 to 7 do Check(SA[I]=SB[I]);
X.Number:=71;X.Text:='managed-field';Y.Number:=-1;Y.Text:='old';CopyData(PayloadType,PayloadType,@X,@Y,True);Check(Y.Number=71);Check(Y.Text=X.Text);
Reordered:=NewType(7,SizeOf(Y),'changed-payload');Reordered.AddMember('text',StringType,4);Reordered.AddMember('number',IntType,0);Y.Number:=-2;Y.Text:='reset';CopyData(PayloadType,Reordered,@X,@Y,False);Check(Y.Number=71);Check(Y.Text=X.Text);
Other:=NewArray(StringType,2,'incompatible');B[0]:=92;CopyData(ST,NewArray(IntType,2,'integers'),@SA,@B,False);Check(B[0]=92);
CopyData(nil,IntType,@A,@B,True);CopyData(IntType,nil,@A,@B,True);CopyData(IntType,IntType,nil,@B,True);CopyData(IntType,IntType,@A,nil,True);Check(B[0]=92);Check(Other.Element=StringType);
end;
procedure Wire;
var Stream:TMemoryStream;I,N,Before:Integer;A,B:array[0..15]of Integer;AT,ST,Inner,Outer,ClassesArray,Unhandled:TOwnedType;SA,SB:array[0..3]of AnsiString;X,Y:TPayload;Table:TOwnedCallbacks;Callback:TSizeCallback;Items:array[0..1]of TPayload;Source:array[0..1]of TPayload;
begin Stream:=TMemoryStream.Create;
for N:=1 to 16 do begin AT:=NewArray(IntType,N,'wire-int-'+IntToStr(N));for I:=0 to 15 do begin A[I]:=N*37+I;B[I]:=-3;end;Stream.Clear;Stream.WriteBuffer(A,N*4);Stream.Position:=0;ReadKnown(Stream,AT,@B,False);Check(Stream.Position=N*4);for I:=0 to 15 do if I<N then Check(B[I]=A[I])else Check(B[I]=-3);end;
Stream.Clear;I:=19;Stream.WriteBuffer(I,4);Stream.Position:=0;B[0]:=81;ReadKnown(Stream,SkipType,@B,False);Check(Stream.Position=4);Check(B[0]=81);
Unhandled:=NewType(0,4,'ignored');Stream.Position:=0;ReadKnown(Stream,Unhandled,@B,False);Check(Stream.Position=0);Check(B[0]=81);
ST:=NewArray(StringType,4,'wire-strings');for I:=0 to 3 do begin SA[I]:='wire-managed-'+IntToStr(I);SB[I]:='old';end;Stream.Clear;C.WriteValue(Stream,ST,@SA,'fixture',C,False);Stream.Position:=0;ReadKnown(Stream,ST,@SB,False);for I:=0 to 3 do Check(SA[I]=SB[I]);Check(Stream.Position=Stream.Size);
Inner:=NewArray(IntType,4,'inner');Outer:=NewArray(Inner,4,'outer');Stream.Clear;Stream.WriteBuffer(A,SizeOf(A));Stream.Position:=0;FillChar(B,SizeOf(B),0);ReadKnown(Stream,Outer,@B,False);for I:=0 to 15 do Check(A[I]=B[I]);Check(Stream.Position=SizeOf(A));
X.Number:=418;X.Text:='class-fields';Y.Number:=0;Y.Text:='old';Stream.Clear;C.WriteValue(Stream,PayloadType,@X,'fixture',C,False);Stream.Position:=0;ReadKnown(Stream,PayloadType,@Y,False);Check(Y.Number=X.Number);Check(Y.Text=X.Text);Check(Stream.Position=Stream.Size);
Table:=TOwnedCallbacks.CreateOwned;Callback:=TSizeCallback.Create;Callback.TypeName:=PayloadType.Name;Callback.ValueType:=PayloadType;Table.Add(Callback);C.Callbacks:=Table;
for N:=0 to 1 do begin Callback.SkipFields:=N=1;Y.Number:=-17;Y.Text:='untouched';Stream.Clear;C.WriteValue(Stream,PayloadType,@X,'fixture',C,True);Stream.Position:=0;Before:=ReadCalls;ReadKnown(Stream,PayloadType,@Y,True);Check(ReadCalls=Before+1);Check(LastMode);Check(LastSource=nil);Check(LastDest=PayloadType);Check(LastOwner=C);Check(LastData=@Y);Check(LastName='fixture');Check(Stream.Position=Stream.Size);if N=0 then begin Check(Y.Number=X.Number);Check(Y.Text=X.Text);end else begin Check(Y.Number=-17);Check(Y.Text='untouched');end;end;
Callback.SkipFields:=False;ClassesArray:=NewArray(PayloadType,2,'class-array');for I:=0 to 1 do begin Source[I].Number:=I+9;Source[I].Text:='nested-'+IntToStr(I);Items[I].Number:=0;Items[I].Text:='old';end;
Stream.Clear;for I:=0 to 1 do C.WriteValue(Stream,PayloadType,@Source[I],'fixture',C,ExpectedArrayCallbacks);Stream.Position:=0;Before:=ReadCalls;ReadKnown(Stream,ClassesArray,@Items,False);for I:=0 to 1 do begin Check(Items[I].Number=Source[I].Number);Check(Items[I].Text=Source[I].Text);end;if ExpectedArrayCallbacks then Check(ReadCalls=Before+2)else Check(ReadCalls=Before);Check(Stream.Position=Stream.Size);
C.Callbacks:=nil;Table.Free;Stream.Free;
end;
var I:Integer;
begin Enable;Owned:=TList.Create;C:=TOwnedContext.CreateOwned;try
IntType:=NewType(2,4,'Integer');StringType:=NewType(4,4,'String');SkipType:=NewType(1,4,'Skipped');PayloadType:=NewType(7,SizeOf(TPayload),'Payload');PayloadType.AddMember('number',IntType,0);PayloadType.AddMember('text',StringType,4);
Check(Integer(@C.Callbacks)-Integer(C)=$B8);Check(Integer(@IntType.Kind)-Integer(IntType)=$2C);Check(Integer(@IntType.Low)-Integer(IntType)=$34);
Transfers;Wire;WriteLn('checks ',Checks,' model_calls ',ModelCalls);
finally C.Free;for I:=Owned.Count-1 downto 0 do TObject(Owned[I]).Free;Owned.Free;Disable;end;end.
