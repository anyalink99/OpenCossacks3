unit WatcherConstructionLayout;
interface
uses DsWatcherConstruction;
{$T+}
function SizeCoordinates:Integer;
function OffsetFrame:Integer;
function OffsetBlock:Integer;
function OffsetLine:Integer;
function OffsetColumn:Integer;
function TypedFrameCell:PPointer;
implementation
function SizeCoordinates:Integer;begin Result:=SizeOf(Integer);end;
function OffsetFrame:Integer;var P:TWatcherFactory;begin P:=nil;Result:=Integer(@P.Frame);end;
function OffsetBlock:Integer;var P:TWatcherFactory;begin P:=nil;Result:=Integer(@P.Block);end;
function OffsetLine:Integer;var P:TWatcherFactory;begin P:=nil;Result:=Integer(@P.Line);end;
function OffsetColumn:Integer;var P:TWatcherFactory;begin P:=nil;Result:=Integer(@P.Column);end;
function TypedFrameCell:PPointer;var P:TWatcherFactory;begin P:=nil;Result:=@P.Frame;end;
end.
