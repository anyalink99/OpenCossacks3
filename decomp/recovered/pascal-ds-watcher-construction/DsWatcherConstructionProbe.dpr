library DsWatcherConstructionProbe;
uses DsWatcherConstruction,WatcherConstructionLayout;
var W:TWatcherFactory; B,F:Pointer; L,C,S:Integer; K:TClass; P:PPointer;
procedure Keep;
begin W:=TWatcherFactory.CreateWatcher(B,F,L,C);K:=TWatcherFactory;
 S:=SizeCoordinates+OffsetFrame+OffsetBlock+OffsetLine+OffsetColumn;P:=TypedFrameCell;end;
exports Keep;
begin end.
