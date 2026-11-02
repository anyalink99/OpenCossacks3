unit C3ValueTransfer;
interface
uses SysUtils,Math,C3TypedState;
type
 TTypeView=class;TVariableView=class;
 TTypeView=class
 Name:AnsiString;Owner:Pointer;Gap00C:Integer;Flags:set of 0..31;
 Gap014:array[0..23]of Byte;Kind,Width:Byte;Gap02E:Word;NativeSize:Integer;
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;function Size:Integer;virtual;abstract;
 procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;
 function MemberCount:Integer;function Member(Index:Integer):TVariableView;function MemberNamed(const Name:AnsiString):TVariableView;
 end;
 TVariableView=class
 Name:AnsiString;Gap008:array[0..11]of Byte;Data:Pointer;ValueType:TTypeView;
 end;
 TArrayBounds=class
 Gap004:array[0..47]of Byte;Low,High:Integer;Element:TObject;
 end;PArrayBounds=^TArrayBounds;
 TSourceArray=class
 Gap004:array[0..47]of Byte;SourceLow,SourceHigh:Integer;SourceElement:TObject;
 end;PSourceArray=^TSourceArray;
 TArrayData=record Gap000:array[0..51]of Byte;Low,High:Integer;Element:TTypeView;end;PArrayData=^TArrayData;
 TSourceArrayData=record Gap000:array[0..51]of Byte;SourceLow,SourceHigh:Integer;SourceElement:TTypeView;end;PSourceArrayData=^TSourceArrayData;
 TVariableRecord=record Gap000:array[0..19]of Byte;Data:Pointer;ValueType:C3TypedState.TTypeView;end;PVariableRecord=^TVariableRecord;
 TNameRef=type Pointer;
 TNodeView=class
 Gap004:array[0..11]of Byte;FName,FValue:AnsiString;
 property Name:AnsiString read FName;property Value:AnsiString read FValue;
 function Count:Integer;function Item(Index:Integer):TNodeView;function Child(const Key:AnsiString):TNodeView;function ChildRaw(const Key:TNameRef):TNodeView;
 end;
 TContext=class(C3TypedState.TContext)
 function SameTypes(A,B:TTypeView;Compatible:Boolean):Boolean;
 function VariableRaw(const AName:TNameRef):C3TypedState.TVariableView;
 function FilteredRaw(const AName:TNameRef):Boolean;
 procedure LoadNodes(Node:TNodeView;const AName:TNameRef;SkipFiltered,FindChild:Boolean);
 end;
procedure CopyValue(Context:TContext;const SourceType,DestType:TTypeView;Source,Dest:Pointer;Compatible:Boolean);
function MinInteger(const A,B:Integer):Integer;
implementation
procedure Boundary;begin raise Exception.Create('Retained native typed transfer service');end;
function TTypeView.MemberCount:Integer;begin if not ScriptFixtureModels then Boundary;Result:=C3TypedState.TTypeView(Self).MemberCount;end;
function TTypeView.Member(Index:Integer):TVariableView;begin if not ScriptFixtureModels then Boundary;Result:=TVariableView(C3TypedState.TTypeView(Self).Member(Index));end;
function TTypeView.MemberNamed(const Name:AnsiString):TVariableView;begin if not ScriptFixtureModels then Boundary;Result:=TVariableView(C3TypedState.TTypeView(Self).MemberNamed(Name));end;
function MinInteger(const A,B:Integer):Integer;begin if A<B then Result:=A else Result:=B;end;
function TNodeView.Count:Integer;begin if not ScriptFixtureModels then Boundary;Result:=TParserNode(Self).Count;end;
function TNodeView.Item(Index:Integer):TNodeView;begin if not ScriptFixtureModels then Boundary;Result:=TNodeView(TParserNode(Self).Item(Index));end;
function TNodeView.Child(const Key:AnsiString):TNodeView;begin if not ScriptFixtureModels then Boundary;Result:=TNodeView(TParserNode(Self).Child(Key));end;
function TContext.SameTypes(A,B:TTypeView;Compatible:Boolean):Boolean;begin Result:=SameType(C3TypedState.TTypeView(A),C3TypedState.TTypeView(B),Compatible);end;
function TContext.VariableRaw(const AName:TNameRef):C3TypedState.TVariableView;begin Result:=VariableNamed(AnsiString(AName));end;
function TContext.FilteredRaw(const AName:TNameRef):Boolean;begin Result:=Filtered(AnsiString(AName));end;
function TNodeView.ChildRaw(const Key:TNameRef):TNodeView;begin Result:=Child(AnsiString(Key));end;
procedure TContext.LoadNodes(Node:TNodeView;const AName:TNameRef;SkipFiltered,FindChild:Boolean);
var I:Integer;N:TNodeView;M:C3TypedState.TVariableView;
begin if Node<>nil then begin if AName<>nil then begin
if FindChild then N:=Node.ChildRaw(AName)else N:=Node;M:=VariableRaw(AName);
with M do if(N<>nil)and(M<>nil)and(not SkipFiltered or not FilteredRaw(AName))then LoadValueNode(TParserNode(N),ValueType,Data);
end else for I:=0 to Node.Count-1 do begin N:=Node.Item(I);
if not SkipFiltered or not Filtered(N.Value)then begin M:=VariableRaw(TNameRef(Pointer(N.Value)));with M do if M<>nil then LoadValueNode(TParserNode(N),ValueType,Data);end;
end;end;end;
procedure CopyValue(Context:TContext;const SourceType,DestType:TTypeView;Source,Dest:Pointer;Compatible:Boolean);
var I,Count:Integer;M,N:TVariableView;
begin if(SourceType<>nil)and(DestType<>nil)and(Source<>nil)and(Dest<>nil)then begin
if Context.SameTypes(SourceType,DestType,Compatible)then begin
if DestType.Kind=4 then PAnsiString(Dest)^:=PAnsiString(Source)^
else if DestType.Kind=7 then for I:=0 to DestType.MemberCount-1 do begin M:=DestType.Member(I);with SourceType.Member(I)do CopyValue(Context,ValueType,M.ValueType,Pointer(Integer(Source)+Integer(Data)),Pointer(Integer(Dest)+Integer(M.Data)),True);end
else if DestType.Kind=6 then begin for I:=0 to TArrayBounds(DestType).High-TArrayBounds(DestType).Low do CopyValue(Context,TTypeView(TArrayBounds(SourceType).Element),TTypeView(TArrayBounds(DestType).Element),Pointer(Integer(Source)+I*TTypeView(TArrayBounds(SourceType).Element).Size),Pointer(Integer(Dest)+I*TTypeView(TArrayBounds(DestType).Element).Size),True);end
else Move(Source^,Dest^,DestType.Size);
end else if DestType.Kind=SourceType.Kind then begin
if DestType.Kind=7 then for I:=0 to DestType.MemberCount-1 do begin M:=DestType.Member(I);N:=SourceType.MemberNamed(M.Name);if N<>nil then CopyValue(Context,N.ValueType,M.ValueType,Pointer(Integer(Source)+Integer(N.Data)),Pointer(Integer(Dest)+Integer(M.Data)),False);end
else if DestType.Kind=6 then begin begin if PSourceArrayData(SourceType)^.SourceElement.Kind<>PArrayData(DestType)^.Element.Kind then Exit;Count:=Min(PArrayData(DestType)^.High-PArrayData(DestType)^.Low,PSourceArrayData(SourceType)^.SourceHigh-PSourceArrayData(SourceType)^.SourceLow);end;for I:=0 to Count do CopyValue(Context,TTypeView(TArrayBounds(SourceType).Element),TTypeView(TArrayBounds(DestType).Element),Pointer(Integer(Source)+I*TTypeView(TArrayBounds(SourceType).Element).Size),Pointer(Integer(Dest)+I*TTypeView(TArrayBounds(DestType).Element).Size),False);end;
end;end;end;


end.
