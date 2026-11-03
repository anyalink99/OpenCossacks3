unit C3ClosureNodes;
interface
uses SysUtils,Classes,C3ValueTransfer,C3TypedState;
type TNameHandle=record Value:Integer;end;
TContextTail=class(C3ValueTransfer.TContext)
 procedure LoadNodesTail(Node:C3ValueTransfer.TNodeView;AName:TNameHandle;SkipFiltered,FindChild:Boolean);
end;
implementation
procedure TContextTail.LoadNodesTail(Node:C3ValueTransfer.TNodeView;AName:TNameHandle;SkipFiltered,FindChild:Boolean);
var I:Integer;N:C3ValueTransfer.TNodeView;M:C3TypedState.TVariableView;
 VariableSnapshot:C3TypedState.TVariableView;
begin
 if Node<>nil then begin
  if AName.Value<>0 then begin
   if FindChild then N:=Node.ChildRaw(TNameRef(AName.Value))else N:=Node;
   M:=VariableRaw(TNameRef(AName.Value));
   { Eliminated D7 register-allocation snapshot; preserves the fixed-image ABI. }
   VariableSnapshot:=M;
   if(N<>nil)and(M<>nil)and(not SkipFiltered or not FilteredRaw(TNameRef(AName.Value)))then
    LoadValueNode(TParserNode(N),M.ValueType,M.Data);
  end else for I:=0 to Pred(Node.Count) do begin
   N:=Node.Item(I);
   if not SkipFiltered or not Filtered(N.Value)then begin
    M:=VariableRaw(TNameRef(Pointer(N.Value)));
    if M<>nil then LoadValueNode(TParserNode(N),M.ValueType,M.Data);
   end;
  end;
 end;
end;
end.
