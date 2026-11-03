unit C3ClosureNames;
interface
uses SysUtils;
{ Borrowed OSW node prefix. Native factories and source VMTs are not replaced. }
type TNode=class
 FParent:TNode;FDocument,FChildren:Pointer;FText,FKey:AnsiString;
 property Parent:TNode read FParent write FParent;
 property Key:AnsiString read FKey write FKey;
 function FullKeyTail:AnsiString;
end;
implementation
function TNode.FullKeyTail:AnsiString;
var ParentSnapshot:TNode;
begin
 Result:='';
 { Keep the explicit parent snapshot: D7 eliminates the redundant load, but
   its register allocation is part of this fixed-address source contract. }
 ParentSnapshot:=Parent;
 if Parent<>nil then begin
  if Parent.Parent<>nil then Result:=Parent.FullKeyTail+'.'+Key else Result:=Key;
 end;
end;
end.
