unit C3ClosureSets;
interface
uses SysUtils,Classes,C3OSWProperties;
type TNodeTail=class(C3OSWProperties.TNode)
 function EnsureTail(const Name:AnsiString):C3OSWProperties.TNode;
 procedure WriteSetTail(Name:AnsiString;Names:array of AnsiString;const Value;const Size:Integer);
end;
implementation
function TNodeTail.EnsureTail(const Name:AnsiString):C3OSWProperties.TNode;begin Result:=Ensure(Name);end;
procedure TNodeTail.WriteSetTail(Name:AnsiString;Names:array of AnsiString;const Value;const Size:Integer);
var Section:TNode;I:Integer;NodeSnapshot:TNodeTail;
begin
 { Eliminated D7 register-allocation snapshot; preserves Self in the native register. }
 NodeSnapshot:=Self;
 if(Size<=8)and(Size*8>=Length(Names))then begin
  Section:=EnsureTail(Name);
  for I:=High(Names)downto 0 do
   Section.WriteBoolean(Names[I],((1 shl(I mod 8))and PByte(Integer(@Value)+I div 8)^)<>0);
 end;
end;
end.
