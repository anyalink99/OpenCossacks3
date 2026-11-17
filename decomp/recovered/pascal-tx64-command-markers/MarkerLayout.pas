unit MarkerLayout;
interface
uses Tx64CommandMarkers, DsCodegen;
function OffsetEntryState:Integer;
function SizeEntryState:Integer;
function SizeCommand:Integer;
function OffsetCommandKind:Integer;
function OffsetCommandSymbol:Integer;
implementation
function OffsetEntryState:Integer; var P:TEntryStateView; begin P:=nil; Result:=Integer(@P.EntryClaimed); end;
function SizeEntryState:Integer; var P:TEntryStateView; begin Result:=SizeOf(P.EntryClaimed); end;
function SizeCommand:Integer; begin Result:=SizeOf(TCommand); end;
function OffsetCommandKind:Integer; var P:^TCommand; begin P:=nil; Result:=Integer(@P.Kind); end;
function OffsetCommandSymbol:Integer; var P:^TCommand; begin P:=nil; Result:=Integer(@P.Left.Symbol); end;
end.
